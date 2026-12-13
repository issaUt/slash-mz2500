# Git の作業ツリーに個人設定や媒体を追加しないで、公開原稿とビルド結果の対応を点検する。
require 'json'
require 'digest'
Dir.chdir(File.expand_path('..',__dir__))
root=ENV.fetch('BUILD_DIR','.build/modern')
commands=JSON.parse(File.read(root+'/BUILD_MANIFEST.json')).fetch('artifacts').select{|e| e['source']}
commands.each do |e|
  name=File.basename(e.fetch('path'))
  raise name unless Dir["docs/commands/*/#{name}.md"].size==1
  raise name unless Digest::SHA256.file(root+'/'+e['path']+'.obj').hexdigest==e['sha256']
end
stage=root+'/stage'
entries=JSON.parse(File.read(stage+'/STAGE_MANIFEST.json')).fetch('entries')
raise 'boot files' unless entries.map{|e| e['path']}.sort==%w[SLASH SLASHBOOT slashkrn SLASH.CFG SLASH.RC bin/cp bin/ls bin/rm bin/sys bin/error bin/ERRORS.MSG].sort
entries.each{|e| raise e['path'] unless Digest::SHA256.file(stage+'/'+e['source']).hexdigest==e['sha256']}
puts "PASS #{commands.size} command pages and binaries, #{entries.size} boot files"

# 起動後のRC実行で音楽コマンドの探索先が消えないことも検査する。
%W[#{stage}/SLASH.CFG.payload #{stage}/SLASH.RC.payload #{root}/shell6000/SLASH.CFG].each do |file|
  settings = File.binread(file).split(/[\r\n]+/).grep(/\Aset PATH=/i)
  raise "Unexpected PATH in #{file}" unless settings.last == 'set PATH=FD1:bin/;FD1:smusic/'
end
puts 'PASS startup PATH (4000h CFG/RC, 6000h CFG)'
