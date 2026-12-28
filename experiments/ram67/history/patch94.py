from pathlib import Path
import hashlib,subprocess
lab=Path.home()/'work/mz2500/lab/basic-m25'
src=Path('/mnt/d/home/Codex/ram67lab')
b=bytearray((src/'trial06.d88').read_bytes())
assert hashlib.sha256(b).hexdigest()=='5f14a45b8d482ee8efe824313d9670a42051dc77d69e3218f0430e1ee973d98f'
sy={x.split()[0]:int(x.split()[2][:-1],16) for x in (src/'trial04b.sym').read_text().splitlines() if 'EQU' in x}
obj=sy['OBJLOAD'];deny=sy['M_DENY'];read=sy['BREAD']
code=bytes([0x3d,0xc2,deny&255,deny>>8,0xc3,read&255,read>>8])
binary=(src/'trial04b.bin').read_bytes()
for i,x in enumerate(code):
 off=obj-0x4000+i
 r=208+off//256
 p=int.from_bytes(b[32+4*((r//16)^1):][:4],'little')+272*(r%16)+16+off%256
 assert b[p]^255==binary[off]
 b[p]=x^255
(lab/'trial07.d88').write_bytes(b)
(lab/'trial07-load.asm').write_text('ORG '+str(obj)+'\nDEC A\nJP NZ,'+str(deny)+'\nJP '+str(read)+'\n')
(lab/'trial07.sha256').write_text(hashlib.sha256(b).hexdigest()+' trial07.d88\n')
print(hashlib.sha256(b).hexdigest())
