#!/usr/bin/env ruby
require 'json'
require 'fileutils'
require 'optparse'
root=File.expand_path('..',__dir__);out=root+'/.build/shells/slash6000'
OptionParser.new{|p|p.on('--output-dir PATH'){|v|out=File.expand_path(v)}}.parse!
raise 'Unexpected arguments' unless ARGV.empty?
c=File.expand_path(ENV.fetch('SLASH_COMPILER'));asm=ENV['AILZ80ASM']||c+'/tools/AILZ80ASM'
version=File.read(root+'/src/slash/VERSION').strip
raise 'Invalid version' unless version.match?(/\A\d+(?:\.\d+)+[a-z]?\z/)
FileUtils.mkdir_p(out);names=[]
JSON.parse(File.read(root+'/src/slash/shell6000/SOURCES.json')).fetch('files').each do |i|
 name=i.fetch('name');source=File.realpath(root+'/'+i.fetch('source'))
 raise 'Invalid source input' unless source.start_with?(File.realpath(root)+'/')&&File.basename(name)==name&&!names.include?(name)
 names<<name;text=File.binread(source).gsub("\r\n","\n")
 if name=='SLASH.SL'
  raise 'Version marker mismatch' unless text.scan('@SLASH_VERSION@').length==1
  text=text.sub('@SLASH_VERSION@',version)
 end
 File.binwrite(out+'/'+name,text)
end
run=lambda{|args|raise 'BASIC shell build failed' unless system(*args,chdir:c)}
compile=lambda{|name|run.call([ENV.fetch('SLANGC','slangc'),'-E','mz25iocs','-I',c+'/include','-I',out,'-o',out+'/'+name+'.ASM',out+'/'+name+'.SL'])}
assemble=lambda{|name,output|run.call([asm,out+'/'+name+'.ASM','-f','-o',out+'/'+output,'-bin','-sym','-lst'])}
symbols=lambda{|name|File.read(out+'/'+name+'.SYM').scan(/^([0-9A-F]+) (\w+)$/).to_h{|v,n|[n,v.to_i(16)]}}
# slash用：BASICでは本体と入力拡張を順に読み込む。BSDの行末はCR。
%w[StartSlash.bas SLASH.CFG].each do |name|
 data=File.binread(root+'/src/slash/shell6000/'+name).gsub(/\r?\n/,"\r")
 File.binwrite(out+'/'+name,data)
end
assemble.call('INPUT','slashinput.obj')
input=symbols.call('INPUT')
raise 'Input extension layout mismatch' unless input.fetch('IN_END')<=input.fetch('HR_BASE') && input.fetch('HR_BASE')+0x900<=input.fetch('CT_ENTRIES') && input.fetch('CT_TRY_MAPS')+24<=0xc000 && File.size(out+'/slashinput.obj')==input.fetch('IN_END')-0xa000
assemble.call('RESIDENT','RESIDENT.bin')
res=symbols.call('RESIDENT');raw=File.binread(out+'/RESIDENT.bin')
raise 'Resident code overlap' unless res.fetch('BR_RESIDENT_CODE_END')<=0xfd90&&res.fetch('BR_COPY')==0xfd90
{'BR_ENTER'=>0xfc00,'BR_IOCS_ERROR_ENTRY'=>0xfdf0,'BR_RAW_ERROR_ENTRY'=>0xfdf3,'BR_PAGE'=>0xfe02,'BR_CPU'=>0xfe10,'BR_SOFT'=>0xfe18}.each{|n,v|raise 'Resident fixed address mismatch' unless res.fetch(n)==v}
raise 'Resident binary/guard layout mismatch' unless raw.bytesize==1024&&raw.byteslice(768,256)=="\xa5".b*256
compile.call('SLASH');assemble.call('SLASH','PROG.obj')
s=symbols.call('SLASH');image=File.binread(out+'/PROG.obj')
raise 'BASIC shell code overflow' unless 0x6000+image.bytesize<=0xa000
raise 'BASIC shell WORK overlap' unless s.fetch('__WORK__')==0xf000&&s.fetch('__WORKEND__')<=0xf800&&s.fetch('_V_ENV_TABLE')>=0xf000&&s.fetch('_V_ENV_TABLE')+320<=0xf800
raise 'Argument packet size mismatch' unless s.fetch('BP_ERROR_REPORT')-s.fetch('BP_ARGS')==128&&s.fetch('BP_ARG_META')-s.fetch('BP_ERROR_REPORT')==8&&s.fetch('BP_ARG_LEN')-s.fetch('BP_ARG_META')==32
raise 'Embedded resident mismatch' unless image.byteslice(s.fetch('BP_RESIDENT_IMAGE')-0x6000,512)==raw.byteslice(0,512)
File.write(out+'/BUILD_REPORT.json',JSON.pretty_generate({version:version,code_bytes:image.bytesize,code_end:0x6000+image.bytesize,work_start:s.fetch('__WORK__'),work_end:s.fetch('__WORKEND__'),app_work:[0xe000,0xf000],stack:[0xf810,0xfbf0],args_bytes:128,command_versions:[6,7],actual_basic_boot_tested:false,python_required:false})+"\n")
puts 'PASS direct BASIC shell build: '+image.bytesize.to_s+' bytes'
