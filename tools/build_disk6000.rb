# frozen_string_literal: true
# slash用：BASICの起動領域を含まないFD1用2DDを新規作成する。
require 'json'
require 'digest'
require 'tmpdir'
require 'fileutils'
root = File.expand_path('..', __dir__)
Dir.chdir(root)
tool = File.expand_path(ENV.fetch('SLASH_D88_TOOL','../slash-local/mz2500-tools/mzd88.rb'))
abort 'Set SLASH_D88_TOOL to the path of mzd88.rb' unless File.file?(tool)
require tool
build = File.expand_path(ENV.fetch('BUILD_DIR','.build/modern'))
out = File.expand_path(ENV.fetch('DISK6000_OUT','dist/slash6000'))
version = File.read('src/slash/VERSION').strip
manifest = JSON.parse(File.read(build+'/BUILD_MANIFEST.json'))
inputs = {}
add = lambda do |name,file,mode,load,exec,sha|
  raise "duplicate: #{name}" if inputs.key?(name)
  raise "input changed: #{name}" unless Digest::SHA256.file(file).hexdigest == sha
  inputs[name] = [file,{name:name,mode:mode,load:load,exec:exec,bytes:File.size(file),sha256:sha}]
end
# slashinputはローダが配置する補助データ。単独では起動しない。
[['slash6000','PROG.obj',1,0x6000,0x6000],['StartSlash.bas','StartSlash.bas',3,0,0],
 ['SLASH.CFG','SLASH.CFG',3,0,0],['slashinput','slashinput.obj',1,0xa000,0]].each do |name,src,mode,load,entry|
  path='shell6000/'+src
  item=manifest.fetch('components').find{|i|i['path']==path}
  add.call(name,build+'/'+path,mode,load,entry,item.fetch('sha256'))
end
manifest.fetch('artifacts').each do |item|
  name=item.fetch('path')
  case name
  when 'slashkrn'
    src='kernel/SLASHKRN.obj'
  when 'bin/ERRORS.MSG'
    add.call(name,build+'/'+name,4,0,0,item.fetch('sha256'))
    next
  else
    next if name=='bin/sys' || item['format']!='slashCMD'
    raise name unless name.match?(%r{\A(bin|smusic)/[a-z0-9_]+\z}) && [6,7].include?(item['abi']) && item['load']==0x6000
    src=name+'.obj'
  end
  add.call(name,build+'/'+src,1,0x6000,0x6000,item.fetch('sha256'))
end
%w[slashkrn bin/ERRORS.MSG bin/ls smusic/drvsnd].each{|name|inputs.fetch(name)}
JSON.parse(File.read('samples/smusic/tracks.json')).each do |t|
  f=t.fetch('file')
  raise f unless f.match?(/\A[\w-]+\.(MIQ|MSQ|SMI|ZMS)\z/)
  add.call('smusic/testdata/'+f,'samples/smusic/'+f,t.fetch('mode'),t.fetch('load'),t.fetch('exec'),t.fetch('sha256'))
end
require_relative 'disk6000_writer'
require_relative 'media_notice'
FileUtils.mkdir_p(out)
Dir.mktmpdir('slash-notice-', out) do |tmp|
  notice = File.join(tmp,'NOTICE.TXT')
  File.binwrite(notice,MediaNotice.data)
  add.call('NOTICE.TXT',notice,3,0,0,Digest::SHA256.file(notice).hexdigest)
  write_disk6000(inputs, out, version)
end
