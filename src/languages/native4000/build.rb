require 'fileutils'
out=File.expand_path(ARGV.fetch(0))
FileUtils.mkdir_p(out)
{'z80as'=>'z80as/port/Z80AS.ASM','zbasic'=>'bbc/ZBASIC.ASM'}.each do |name,source|
  obj=File.join(out,name+'.obj')
  args=name=='z80as' ? ['-gap','0'] : []
  abort name unless system(ENV.fetch('AILZ80ASM','AILZ80ASM'),File.join(__dir__,source),'-f',*args,'-o',obj,'-bin')
  File.open(obj,'ab'){|f|f.write('slashAPP'+[1,0,0x4000,0,0].pack('CCvvv'))} if name=='z80as'
end
