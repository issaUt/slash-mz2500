require_relative 'pack_shell'
require 'digest'
pasmo=ARGV.fetch(0)
run=->(*a){system(pasmo,'--equ','IOCS_WORK_BLOCKS=2','-I',ARGV.fetch(1),*a) or abort}
File.binwrite('arrayaux.bin',0.chr*240) unless File.exist?('arrayaux.bin')
run.call('--bin',File.join(ARGV.fetch(1),'gfx02.asm'),'gfx02.bin','gfx02.sym')
sy=File.readlines('gfx02.sym').filter_map{|l|m=l.match(/^(\w+)\s+EQU\s+0?([0-9A-F]+)H/);[m[1],m[2].to_i(16)] if m}.to_h
skip=%w[trread trstore traccess baseop cachepage restoretr trincdone trcopy4 trcopydir]
File.write('aux-main.inc',sy.reject{|k,v|skip.include?(k)}.map{|k,v|"#{k} equ 0#{v.to_s(16)}h\n"}.join)
run.call('--bin',File.join(ARGV.fetch(1),'arrayaux.asm'),'aux-code.bin','aux-code.sym')
auxsy=File.readlines('aux-code.sym').filter_map{|l|m=l.match(/^(\w+)\s+EQU\s+0?([0-9A-F]+)H/);[m[1],m[2].to_i(16)] if m}.to_h
{'trready'=>0x5e97,'trcopy4'=>0x5ebe,'trquicktail'=>0x5ed7}.each{|n,v|abort("aux entry moved: "+n) unless auxsy[n]==v}
b=File.binread('aux-code.bin');
abort 'aux size' if b.size>240;File.binwrite('arrayaux.bin',b.ljust(240,0.chr))
run.call('--bin',File.join(ARGV.fetch(1),'gfx02.asm'),'gfx02.bin','gfx02.sym')
names=%w[modes regs axis validateheight copyrect screenwork hwork validateview px py inside sharednibble mode stride mask height maxx wrap page drawpage pagebase left top right bottom userread usercopy userio sines angle signedde mul8 foldangle groups8 baseend pool02end]
subst={'svc'=>'joinsvc','inputcy'=>'joincy','inputa'=>'joina','inputbc'=>'joinbc','inputde'=>'joinde'}
File.write('joined.inc',(names.map{|n|[n,n]}+subst.to_a).map{|k,n|"#{k} equ 0#{sy.fetch(n).to_s(16)}h\n"}.join)
File.write('joinaddr.inc',%w[jointail joinentry joinsvc normaldispatch init].map{|n|"#{n} equ 0#{sy.fetch(n).to_s(16)}h\n"}.join)
run.call('--bin',File.join(ARGV.fetch(1),'bridge.asm'),'bridge.bin','bridge.sym')
bridge=File.binread('bridge.bin')
File.open('joined.inc','a'){|io|
 io.puts "bridgeend equ 0#{(0x5c00+bridge.size).to_s(16)}h"
 io.puts "auxend equ 0#{(0x5e00+b.size).to_s(16)}h"
}
run.call('--bin',File.join(ARGV.fetch(1),'gx03.asm'),'joined.bin','gx03.sym')
# Pasmo emits one range from the lowest 02 fragment through the end of 03.
# Preserve the 02 descriptor, ABI stubs, graphics entry and array helpers.
rom=File.binread('gfx02.bin')
base=sy.fetch('baseend')
joined=File.binread('joined.bin')
raise 'bad bank size' unless rom.size==8192 && joined.size.between?(0x6001-base,0x7c00-base)
rom[0x1c00,bridge.size]=bridge
[[base,0x53f0],[sy.fetch('pool02end'),0x5900],[0x5b20,0x5c00],
 [0x5c00+bridge.size,0x5e00],[0x5e00+b.size,0x6000]].each do |a,z|
 raise 'overlapping 02 fragments' unless a<=z && rom[a-0x4000,z-a]==0.chr*(z-a)
 rom[a-0x4000,z-a]=joined[a-base,z-a]
end
File.binwrite('gfx02.bin',rom)
File.binwrite('gx03.bin',joined[0x6000-base..])
File.binwrite('upper.bin',rom[0x1b20,0x4e0])
%w[gfx02.bin gx03.bin].each{|n|puts "#{Digest::SHA256.file(n).hexdigest}  #{n}"}
File.write('gfx.sha256',%w[gfx02.bin gx03.bin].map{|n|"#{Digest::SHA256.file(n).hexdigest}  #{n}\n"}.join)
image=File.binread('gfx02.bin')
raise unless image.size==8192 && sy.fetch('pool02end')<=0x5900 && image[0x13fb,2]=="W\x02"
File.binwrite('pool.bin',image[0x1400,0x500])
run.call('--bin',File.join(ARGV.fetch(1),'start03.asm'),'start.bin')
File.binwrite('gx03.lz',slash_pack(File.binread('gx03.bin')))
run.call('--bin',File.join(ARGV.fetch(1),'stage02.asm'),'stage.bin')
