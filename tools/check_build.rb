require 'json'
require 'digest'
root=File.expand_path('..',__dir__);out=File.expand_path(ENV.fetch('BUILD_DIR',root+'/.build/modern'))
inventory=JSON.parse(File.read(root+'/src/slash/commands/COMMAND_INVENTORY.json'))
commands=JSON.parse(File.read(root+'/build-config/commands.json')).fetch('commands')
expected=inventory.fetch('commands').flat_map{|dir,names|names.map{|n|dir+'/'+n}}.sort
raise 'Incomplete/duplicate standard command selection' unless commands.map{|c|c.fetch('path')}.sort==expected
records=[]
commands.each do |c|
 path=out+'/'+c.fetch('path')+'.obj';raw=File.binread(path)
 app=%w[app mmlc].include?(c['kind']);magic=app ? 'slashAPP' : 'slashCMD'
 limit=app ? 49152 : (c.fetch('abi')==6 ? 8192 : 16384)
 raise 'Invalid executable '+c.fetch('name') unless raw.bytesize<=limit && raw[-16,8]==magic && raw.getbyte(-8)==c.fetch('abi') && raw.getbyte(-7)==c.fetch('flags',2)
 unless app
  work,size,stack=raw[-6,6].unpack('v3')
  raise 'Invalid WORK/stack '+c.fetch('name') unless work==0xe000 && size.between?(1,4096) && stack==992
 end
 records<<{path:c.fetch('path'),source:c.fetch('source'),abi:c.fetch('abi'),format:magic,load:app ? 0x4000 : 0x6000,bytes:raw.bytesize,sha256:Digest::SHA256.hexdigest(raw)}
end
%w[SLASHKRN.obj].each do |name|
 path=out+'/kernel/'+name;raw=File.binread(path)
 raise 'Invalid kernel command' unless raw.bytesize<=16384 && raw[-16,8]=='slashCMD' && raw.getbyte(-8)==7
 records<<{path:'slashkrn',bytes:raw.bytesize,sha256:Digest::SHA256.hexdigest(raw)}
end
# slash用：メッセージ表も正本から再生成した内容と照合し、配布一覧へ含める。
require 'pathname'
require_relative 'messages/catalog'
catalog=File.binread(out+'/bin/ERRORS.MSG')
expected_catalog=SlashMessages.compile(JSON.parse(File.read(root+'/data/messages/catalog.json')),root:Pathname.new(root))
raise 'Stale message catalog' unless catalog==expected_catalog
records<<{path:'bin/ERRORS.MSG',mode:4,load:0,bytes:catalog.bytesize,sha256:Digest::SHA256.hexdigest(catalog)}
components=%w[shell4000/SLASH.obj shell4000/SLASHBOOT40.obj shell6000/PROG.obj shell6000/slashinput.obj shell6000/StartSlash.bas shell6000/SLASH.CFG]
components+=Dir.glob(out+'/engines/*.drv').map{|p|p.delete_prefix(out+'/')}.sort
components=components.map{|path|{path:path,bytes:File.size(out+'/'+path),sha256:Digest::SHA256.file(out+'/'+path).hexdigest}}
File.write(out+'/BUILD_MANIFEST.json',JSON.pretty_generate({schema:1,standard_commands:commands.length,normal_media_changed:false,artifacts:records,components:components,ruby:RUBY_VERSION})+"\n")
puts "PASS complete build: #{commands.length} commands + kernel; ABI/size/layout checks passed"
