# 起動キットとWeb生成器の共通入力を、現在のビルドだけから作る。
require 'json'
require 'fileutils'
require 'digest'
Dir.chdir(File.expand_path('..', __dir__))
build = ENV.fetch('BUILD_DIR', '.build/modern')
target = File.join(build, 'stage')
items = {'SLASH'=>['shell4000/SLASH.obj',1,0x4000],
         'SLASHBOOT'=>['shell4000/SLASHBOOT40.obj',1,0x2000],
         'slashkrn'=>['kernel/SLASHKRN.obj',1,0x6000]}
%w[SLASH.CFG SLASH.RC].each { |n| items[n] = [nil,3,0] }
%w[cp rm ls sys error].each { |n| items["bin/#{n}"]=["bin/#{n}.obj",1,0x6000] }
items['bin/ERRORS.MSG']=['bin/ERRORS.MSG',4,0]
entries = items.map do |name,(file,mode,origin)|
  source = name + '.payload'
  bytes = File.binread(file ? File.join(build,file) : File.join('data/boot',source))
  dest = File.join(target,source)
  FileUtils.mkdir_p(File.dirname(dest))
  File.binwrite(dest,bytes)
  {path:name,source:source,mode:mode,load:origin,exec:origin,bytes:bytes.size,sha256:Digest::SHA256.hexdigest(bytes)}
end
manifest = {schema:1,version:File.read('src/slash/VERSION').strip,kernel_abi:3,entries:entries}
File.write(File.join(target,'STAGE_MANIFEST.json'),JSON.pretty_generate(manifest)+"\n")
