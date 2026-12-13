#!/usr/bin/env ruby
# Build current shell sources directly. No historical source patch pipeline.
require 'optparse'
require 'fileutils'
require 'json'
require 'rbconfig'
require 'pathname'
root=File.expand_path('..',__dir__)
out=root+'/.build/shells/slash4000'
OptionParser.new{|p|p.on('--output-dir PATH'){|v|out=File.expand_path(v)}}.parse!
raise 'Unexpected arguments' unless ARGV.empty?
compiler=File.expand_path(ENV.fetch('SLASH_COMPILER'))
assembler=ENV['AILZ80ASM']||compiler+'/tools/AILZ80ASM'
version=File.read(root+'/src/slash/VERSION').strip
raise 'Invalid version' unless version.match?(/\A\d+(?:\.\d+)+[a-z]?\z/)
records=JSON.parse(File.read(root+'/src/slash/shell4000/SOURCES.json')).fetch('files')
FileUtils.mkdir_p(out)
names=[]
records.each do |record|
 name=record.fetch('name');source=File.realpath(root+'/'+record.fetch('source'))
 raise 'Source escaped repository' unless source.start_with?(File.realpath(root)+'/')
 raise 'Invalid or duplicate input name' unless File.basename(name)==name&&!names.include?(name)
 names<<name
 text=File.binread(source).gsub("\r\n","\n")
 if name=='SLASH.SL'
  raise 'Version marker mismatch' unless text.scan('@SLASH_VERSION@').length==1
  text=text.sub('@SLASH_VERSION@',version)
 end
 File.binwrite(out+'/'+name,text)
end
run=lambda{|args|raise 'Shell build step failed: '+File.basename(args.first) unless system(*args,chdir:compiler)}
run.call([assembler,out+'/NATIVE_LOW.ASM','-f','-o',out+'/NATIVE_LOW.bin','-bin','-sym'])
low=File.binread(out+'/NATIVE_LOW.bin');raise 'Low image overflow' if low.bytesize>1024
ls=File.read(out+'/NATIVE_LOW.SYM').scan(/^([0-9A-F]+) (\w+)$/).to_h{|v,n|[n,v.to_i(16)]}
{0x30b0=>'HX_PROBE',0x30b3=>'HX_COPY',0x30b6=>'HX_CLOSE',0x30b9=>'SLEX_NATIVE_ORIGIN',0x30bc=>'HX_FAIL_CLOSE',0x30bf=>'HX_IS_HOST'}.each do |at,label|
 raise 'Low HOST entry mismatch: '+label unless low.getbyte(at-0x3000)==0xc3 && low.byteslice(at-0x3000+1,2).unpack1('v')==ls.fetch(label)
end
{'HX_CONTEXT'=>0xe000,'HX_BUFFER'=>0xe200,'HX_PATH'=>0x3500,'HX_TAIL'=>0x3580}.each{|label,at|raise 'Low HOST scratch mismatch: '+label unless ls.fetch(label)==at}
raise 'Low HOST code overlaps CWD' unless ls.fetch('HX_CODE_END')<=0x3400

run.call([assembler,out+'/SLASHBOOT40.ASM','-f','-o',out+'/SLASHBOOT40.obj','-bin','-sym'])
run.call([ENV.fetch('SLANGC','slangc'),'-E','slashshell4000','-L',root+'/src/slash/runtime','-I',compiler+'/include','-I',out,'-o',out+'/SLASH.ASM',out+'/SLASH.SL'])
generated=File.read(out+'/SLASH.ASM')
raise 'Shell runtime initialization changed; review startup source' unless generated.match?(/^RUNTIME_INIT:\s*\n\s*RET\s*\n/)
run.call([assembler,out+'/SLASH.ASM','-f','-o',out+'/SLASH.obj','-bin','-sym','-lst'])
symbols=File.read(out+'/SLASH.SYM').scan(/^([0-9A-F]+) (\w+)$/).to_h{|v,n|[n,v.to_i(16)]}
raise 'Shell overlaps damage detector' unless 0x4000+File.size(out+'/SLASH.obj')<=0x9500
raise 'Shell overlaps history' unless symbols.fetch('SLASH_PRE_HISTORY_END')<=symbols.fetch('HR_LINE')
raise 'Shell WORK overflow' unless symbols.fetch('__WORKEND__')<=0x2eff
# Bridge/low-page limits used by the existing native loader.
raise 'Boot bridge overlaps shell WORK' unless File.size(out+'/SLASHBOOT40.obj')<=0x800
File.write(out+'/BUILD.json',JSON.pretty_generate({version:version,bytes:File.size(out+'/SLASH.obj'),work_end:symbols.fetch('__WORKEND__'),history_start:symbols.fetch('HR_LINE'),source_preparation:'direct maintained sources; version and low image generation only',python_required:false})+"\n")
puts 'PASS direct shell build: '+File.size(out+'/SLASH.obj').to_s+' bytes'
