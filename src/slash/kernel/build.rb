#!/usr/bin/env ruby
# Permanent ABI3 kernel; no media deployment.
require 'optparse'
require 'fileutils'
require 'json'
require 'digest'
require_relative 'bootstrap_image'
export=nil
standalone=false
OptionParser.new do |p|
 p.on('--export-manager PATH'){|v|export=File.expand_path(v)}
 p.on('--transaction-lease'){}
 p.on('--standalone'){standalone=true}
end.parse!
raise 'Unexpected arguments' unless ARGV.empty?
k=File.realpath(__dir__);r=File.expand_path('../../..',k)
w=ENV.fetch('SLASH_KERNEL_OUTPUT',r+'/.build/kernel');m=w+'/manager';f=w+'/file'
[['manager',m],['file',f]].each do |folder,dest|
 FileUtils.mkdir_p(dest)
 Dir.children(k+'/'+folder).each do |leaf|
  src=k+'/'+folder+'/'+leaf
  FileUtils.cp(src,dest+'/'+leaf) if File.file?(src)&&%w[.asm .inc].include?(File.extname(src).downcase)
 end
 FileUtils.cp(r+'/src/sdk/native/SLASH_DRIVER_CALLS.INC',dest+'/SLASH_DRIVER_CALLS.INC')
end
asm=ENV['AILZ80ASM'] || File.join(ENV.fetch('SLASH_COMPILER'),'tools/AILZ80ASM')
build=lambda do |path|
 raise 'Assembler failed: '+File.basename(path) unless system(asm,path,'-nsa','-f','-o',path.sub(/\.ASM$/,'.bin'),'-bin','-sym',chdir:File.dirname(path),out:File::NULL)
end
sy=lambda{|path|File.read(path).scan(/^([0-9A-F]+) (\w+)$/).to_h{|v,n|[n,v.to_i(16)]}}
eq=lambda{|items|items.map{|n,v|'%s EQU $%04X'%[n,v]}.join("\n")+"\n"}
check=lambda{|ok|raise 'Kernel layout check failed' unless ok}
build.call(m+'/LOW_GATE.ASM');low=sy.call(m+'/LOW_GATE.SYM')
layout=eq.call(low.slice(*%w[DM_IRQ DM_IRQ_OLD DM_OLD_PAGE DM_BC DM_DE DM_HL DM_AF DM_INDEX]))
[m,f].each{|dest|File.write(dest+'/LOW_LAYOUT.INC',layout)}
host=%w[FHP_INFO FHP_STAGE FHP_PREFIX FHP_OWNER FHP_NATIVE FIO_COUNT]
delete=%w[FIO_CONTEXT FIO_WIDE FIO_OWNER RW_OWNER FR_NORMALIZE FH_BACKEND FIO_BAD FIO_STATE FIO_UNAVAILABLE FR_GET_INFO FIO_TRY FI_SELECT FI_CURRENT FR_STAGE_PATH]
File.write(m+'/FILE_LAYOUT.INC',eq.call({'FD_STAGED_PATH'=>0xb800}.merge((delete+host).to_h{|n|[n,0xa000]})))
build.call(m+'/MANAGER.ASM');ms=sy.call(m+'/MANAGER.SYM')
File.write(f+'/MANAGER_LAYOUT.INC',eq.call(ms.slice(*%w[M_FIND M_CALL FP_PATH FS_PAGE FS_CALLER_PAGE KFS_DELETE KFS_HOST_DIRECTORY KFS_SMALL_WRITE_RETRY])))
File.write(f+'/ENUM_MANAGER.INC',eq.call(ms.slice(*%w[FP_BAD_ARGUMENT FP_BAD_RANGE FP_BAD_PATH KFM_MATCH])))
hexports=%w[FHP_MARK_READER FHP_POLICY FDV_CAPTURE FDV_REMEMBER FDV_SELECT FDV_CHECK FDV_HOS_DEVICE FSP_SNAPSHOT FH_ENUM_COMMAND FH_ENTRY_NEXT]
File.write(f+'/HOST_LAYOUT.INC',eq.call(hexports.to_h{|n|[n,0xbbb1]}))
File.write(f+'/MEDIA.INC',eq.call({'RW_STANDALONE'=>standalone ? 1 : 0}))
build.call(f+'/FILE.ASM');fs=sy.call(f+'/FILE.SYM')
File.write(m+'/FILE_LAYOUT.INC',eq.call({'FD_STAGED_PATH'=>fs.fetch('FD_STAGED_PATH')}.merge(fs.slice(*delete)).merge(host.to_h{|n|[n,0xa000]})))
build.call(m+'/MANAGER.ASM');final=sy.call(m+'/MANAGER.SYM')
check.call(%w[M_FIND M_CALL FP_PATH FP_BAD_ARGUMENT FP_BAD_RANGE FP_BAD_PATH KFM_MATCH KFS_DELETE KFS_HOST_DIRECTORY].all?{|n|ms.fetch(n)==final.fetch(n)})
{'TX_VIEW_SLOT_END'=>0x47e8,'TX_REPLY_SLOT_END'=>0x5add,'FM_LEAVE_END'=>0x49a8,'KFS_CRC_FINAL_END'=>0x4a00,'FS_STATE_END'=>0x47e8,'KFS_ADD_COUNT_END'=>0x4800,'MS_END'=>0x4fa9,'KFS_CRC_INIT_END'=>0x4fc0,'KFS_SMALL_WRITE_RETRY_END'=>0x4fc0,'UM_BASE_END'=>0x5add,'KFS_HOST_WRITE_BUFFER_END'=>0x5b00,'KFS_CRC_UPDATE_END'=>0x5800}.each{|n,limit|check.call(final.fetch(n)<=limit)}
check.call(final.fetch('KFS_CRC_TABLE')==0x4fc0&&final.fetch('KFS_CRC_TABLE_END')==0x5000)
check.call(final.fetch('KFS_CRC_UPDATE')==final.fetch('KFS_END'))
check.call(%w[KFS_CRC_UPDATE KFS_CRC_INIT KFS_CRC_FINAL KFS_ADD_COUNT KFS_HOST_WRITE_BUFFER].map{|n|final.fetch(n+'_VECTOR')}==[0x49a8,0x49ab,0x49ae,0x49b1,0x49b4])
build.call(f+'/ENUM.ASM');es=sy.call(f+'/ENUM.SYM');raw=File.binread(f+'/FILE.bin')
check.call(fs.fetch('FD_END')<=0xb800&&raw.bytesize<=0x1800)
raw=raw.ljust(0x1800,"\0")+File.binread(f+'/ENUM.bin')
File.write(f+'/HOST_CORE_LAYOUT.INC',eq.call(fs.reject{|n,_|n.start_with?('FHP_')||hexports.include?(n)}.merge('HOST_ORIGIN'=>0xa000+raw.bytesize)))
build.call(f+'/HOST_EXTENSION.ASM');hs=sy.call(f+'/HOST_EXTENSION.SYM')
File.write(f+'/HOST_LAYOUT.INC',eq.call(hs.slice(*hexports)));build.call(f+'/FILE.ASM')
check.call(sy.call(f+'/FILE.SYM').fetch('FD_END')==fs.fetch('FD_END'))
File.write(m+'/FILE_LAYOUT.INC',eq.call({'FD_STAGED_PATH'=>fs.fetch('FD_STAGED_PATH')}.merge(fs.slice(*delete)).merge(hs.slice(*host))))
build.call(m+'/MANAGER.ASM');last=sy.call(m+'/MANAGER.SYM')
check.call(%w[KFS_DELETE KFS_HOST_DIRECTORY KERNEL_END FS_PAGE UM_ATTACH UMX_RECORD_GATE].all?{|n|last.fetch(n)==final.fetch(n)})
final=last
raw=File.binread(f+'/FILE.bin').ljust(0x1800,"\0")+File.binread(f+'/ENUM.bin')+File.binread(f+'/HOST_EXTENSION.bin')
check.call(raw.bytesize<=8192);File.binwrite(f+'/FILE.bin',raw)
check.call(final.fetch('KERNEL_END')<=0x6000&&final.fetch('FS_STATE_END')<=0x4800&&final.fetch('FS_GATE_END')<=0x5800)
check.call(final.fetch('UM_ATTACH')==0x5800&&final.fetch('UMX_RECORD_GATE')==0x5b00)
check.call(File.size(m+'/LOW_GATE.bin')==256)
parts=[];embedded={}
[['DML_GATE',m+'/LOW_GATE.bin'],['DML_IMAGE',m+'/MANAGER.bin'],['DML_FILE_IMAGE',f+'/FILE.bin']].each do |label,path|
 image=File.binread(path);payload=label=='DML_GATE' ? image : BootstrapImage.pack(image)
 check.call(BootstrapImage.unpack(payload)==image.ljust(8192,"\0")) unless label=='DML_GATE'
 embedded[label]={'raw_bytes'=>image.bytesize,'payload_bytes'=>payload.bytesize}
 parts += [label+':',payload.bytes.each_slice(16).map{|a|' DB '+a.map{|x|'$%02X'%x}.join(',')}.join("\n"),label+'_END:']
end
json=lambda{|path,obj|File.write(path,JSON.pretty_generate(obj)+"\n")}
json.call(w+'/BOOTSTRAP_IMAGES.json',embedded)
File.write(m+'/IMAGES_TWO.INC',parts.join("\n")+"\n")
prefix="ORG $6000\n"+eq.call({'FS_PAGE'=>final.fetch('FS_PAGE')})
File.write(m+'/LOADER.ASM',prefix+" JP DML_INSTALL\n JP DML_REJECT_REMOVE\nINCLUDE \"BOOTSTRAP.INC\"\nINCLUDE \"IMAGES_TWO.INC\"\n");build.call(m+'/LOADER.ASM')
wrapper=File.read(k+'/manager/KBOOT_WRAPPER.INC')
File.write(m+'/SLASHKRN.ASM',prefix+" JP KBOOT_START\n JP DML_REJECT_REMOVE\n"+wrapper+"INCLUDE \"BOOTSTRAP.INC\"\nINCLUDE \"IMAGES_TWO.INC\"\nINCLUDE \"COMMAND_FOOTER.INC\"\n");build.call(m+'/SLASHKRN.ASM')
raw=File.binread(m+'/SLASHKRN.bin');check.call(raw.bytesize<=16384)
File.binwrite(w+'/SLASHKRN.obj',raw)
report={transaction_lease_helpers:true,abi:3,command_versions:[6,7],manager_blocks:2,manager_bytes:File.size(m+'/MANAGER.bin'),file_bytes:File.size(f+'/FILE.bin'),file_io_end:fs.fetch('FD_END'),enum_physical_offset:0x1800,enum_execution_window:[0x9800,es.fetch('KE_END')],manager_end:final.fetch('KERNEL_END'),common_file_end:0xa000+File.size(f+'/FILE.bin'),bootstrap_bytes:raw.bytesize,normal_media_changed:false}
json.call(w+'/LAYOUT.json',report)
File.write(w+'/FS_PAGE_OFFSET.txt',(final.fetch('FS_PAGE')-0x4000).to_s+"\n")
json.call(w+'/IDENTITIES.json',[m+'/MANAGER.bin',m+'/LOW_GATE.bin',f+'/FILE.bin',w+'/SLASHKRN.obj'].to_h{|path|[path.delete_prefix(w+'/'),Digest::SHA256.file(path).hexdigest]})
if export
 FileUtils.mkdir_p(export)
 Dir.children(m).each do |leaf|
  src=m+'/'+leaf;dest=export+'/'+leaf
  FileUtils.cp(src,dest) if File.file?(src)&&%w[.asm .inc .bin .sym].include?(File.extname(src).downcase)&&File.expand_path(src)!=File.expand_path(dest)
 end
 FileUtils.cp(m+'/IMAGES_TWO.INC',export+'/IMAGES.INC')
end
puts JSON.generate(report)
