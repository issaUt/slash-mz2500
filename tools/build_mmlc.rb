# MMLC owns its build/layout; keep SLASH integration free of a second bank list.
require 'fileutils'
root=File.expand_path('..',__dir__)
music=File.expand_path(ENV.fetch('SLASH_MUSIC_ROOT',File.expand_path('projects/mml-mz2500',root)))
music=File.expand_path("projects/mml-mz2500",root) if ENV["SLASH_MUSIC_ROOT"].to_s.empty?
raise 'MML companion checkout required' unless File.file?(music+'/Makefile')
build=File.expand_path(ENV.fetch('BUILD_DIR',root+'/.build/modern'));out=build+'/mmlc'
args=['make','-C',music,"SLASH_ROOT=#{root}","MML_BUILD_DIR=#{out}"]
{'SLANGBUILD'=>'slangbuild','SLANGC'=>'slangc','AILZ80ASM'=>'AILZ80ASM'}.each{|name,value|args<<"#{name}=#{ENV.fetch(name,value)}"}
raise 'MMLC companion build failed' unless system(*args)
FileUtils.mkdir_p(build+'/smusic')
FileUtils.cp(out+'/MMLC.obj',build+'/smusic/mmlc.obj')
# Seven backing DATA files; execution is in main-RAM caches, two blocks are fixed in APP.
files=Dir.glob(out+'/MMLC.B[0-6]').sort
raise 'Incomplete MMLC block set' unless files.length==7
files.each{|file|FileUtils.cp(file,build+'/smusic/'+File.basename(file))}
puts 'PASS mmlc: companion Make build; native APP and seven backing-data blocks'
