from pathlib import Path
import subprocess,shutil,hashlib
lab=Path.home()/'work/mz2500/lab/basic-m25'
src=lab/'sio108';d=lab/'sio109';shutil.copytree(src,d,dirs_exist_ok=True)
p=d/'mouseirq.asm'
s=p.read_text();old=' ld a,7\n out (0b5h),a\n ld sp,5e00h'
assert s.count(old)==1
p.write_text(s.replace(old,' ld a,5\n out (0b5h),a\n ld sp,5e00h'))
p=d/'layout.asm';s=p.read_text().replace(' defs 5700h-$,0',' defs 47f0h-$,0\n db "SIO5",1\n defs 5700h-$,0');p.write_text(s)
pasmo=str(Path.home()/'work/mz2500/ipl-compat/.tools/pasmo/pasmo')
subprocess.run([pasmo,'--bin','layout.asm','layout.bin','layout.sym'],cwd=d,check=True)
sy={x.split()[0]:int(x.split()[2][:-1],16) for x in (d/'layout.sym').read_text().splitlines() if 'EQU' in x}
base=Path('/mnt/d/home/Codex/ram67lab')
fs={x.split()[0]:int(x.split()[2][:-1],16) for x in (base/'trial04b.sym').read_text().splitlines() if 'EQU' in x}
asm=f'org 6a00h\n call {fs["BOOTONLY"]}\n push af\n push hl\n'
for n,addr,bank in [(0x41,0x6600,6),(0x09,sy['terminal'],5),(0x78,sy['serialbase'],5),(0x7a,sy['mouse_entry'],5)]:
 asm+=f' ld hl,{addr}\n ld ({0x300+3*n}),hl\n ld a,{bank}\n ld ({0x302+3*n}),a\n'
asm+=' ld a,0d0h\n ld (0545h),a\n pop hl\n pop af\n ret\n'
(lab/'init109.asm').write_text(asm)
subprocess.run([pasmo,'--bin',str(lab/'init109.asm'),str(lab/'init109.bin')],check=True)
b=bytearray((lab/'trial09.d88').read_bytes())
assert hashlib.sha256(b).hexdigest()=='7751822bb6ce44117a8a53023bad1190c7113336b3e9c51cb6f0c9e568bbfbf6'
def position(r):return int.from_bytes(b[32+4*((r//16)^1):][:4],'little')+272*(r%16)+16
code=(d/'layout.bin').read_bytes()
assert len(code)==8192 and not any(code[0x800:0x16cb])
for i in range(32):
 p=position(176+i);assert b[p:p+256]==b'\xff'*256
 b[p:p+256]=bytes(x^255 for x in code[i*256:i*256+256])
def put(addr,code,check=None):
 for i,x in enumerate(code):
  off=addr-0x4000+i;p=position(208+off//256)+off%256
  assert b[p]^255==(check[i] if check is not None else 0)
  b[p]=x^255
put(0x6a00,(lab/'init109.bin').read_bytes())
put(0x401c,bytes([195,0,0x6a]),bytes([195,0x15,0x66]))
(lab/'trial10.d88').write_bytes(b)
(lab/'trial10.sha256').write_text(hashlib.sha256(b).hexdigest()+' trial10.d88\n')
print(hashlib.sha256(b).hexdigest(),{n:hex(sy[n]) for n in ['terminal','serialbase','mouse_entry','mi_template','si_vector']})
