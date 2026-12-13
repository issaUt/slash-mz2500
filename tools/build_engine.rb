require 'fileutils'
require 'json'
root=File.expand_path('..',__dir__);out=File.expand_path(ENV.fetch('BUILD_DIR',root+'/.build/modern'))+'/engines'
name=ARGV.fetch(0);asm=ENV.fetch('AILZ80ASM','AILZ80ASM');FileUtils.mkdir_p(out)
configs={
 'sound'=>['ym2203/module/RESIDENT_DRIVER.ASM','ym2203.drv'],
 'midi'=>['midi-sound/module/MIDI_SOUND.ASM','midi.drv'],
 'midi-transport'=>['pico/MIDI.ASM','midi-transport.drv'],
 'file'=>['file/module/FILE_BANK.ASM','file.drv']
}
source,output=configs.fetch(name);dest=out+'/'+output
includes=[root+'/src/sdk/native',root+'/src/sdk/cross',out]
includes << ENV['SLASH_COMPILER']+'/include' if ENV['SLASH_COMPILER']
if name=='file'
 build=File.expand_path(ENV.fetch('BUILD_DIR',root+'/.build/modern'))
 sy=File.read(build+'/kernel/manager/MANAGER.SYM').scan(/^([0-9A-F]+) (\w+)$/).to_h{|v,n|[n,v.to_i(16)]}
 File.write(out+'/FILE_KERNEL_LINK.INC',%w[KFS_TX_VIEW KFS_TX_REPLY KFS_TX_COPY].map{|n|format('%s EQU $%04X',n,sy.fetch(n))}.join("\n")+"\n")
end
args=[asm,root+'/src/slash/drivers/'+source,'-f','-bin',dest,'-sym',out+'/'+name+'.sym','-lst',out+'/'+name+'.lst','-ips',*includes]
raise 'Engine assembly failed' unless system(*args,chdir:root)
raw=File.binread(dest);raise 'Driver image exceeds one block' if raw.bytesize>8192
if name=='midi'
 sy=File.read(out+'/midi.sym').scan(/^([0-9A-F]+) (\w+)$/).to_h{|v,n|[n,v.to_i(16)]}
 size=sy.fetch('MD_CODE_END')-0x2000
 raise 'Invalid MIDI executable extent' unless size.between?(16,raw.bytesize)
 File.binwrite(out+'/midi-code.drv',raw.byteslice(0,size))
end
puts "PASS engine #{name}: #{raw.bytesize} bytes"
