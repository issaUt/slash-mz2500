from pathlib import Path
import subprocess,hashlib
lab=Path.home()/'work/mz2500/lab/basic-m25';src=Path('/mnt/d/home/Codex/ram67lab')
pasmo=str(Path.home()/'work/mz2500/ipl-compat/.tools/pasmo/pasmo')
sy={x.split()[0]:int(x.split()[2][:-1],16) for x in (src/'trial04b.sym').read_text().splitlines() if 'EQU' in x}
s=(lab/'alias114.asm').read_text()
s=s.replace(' ld a,h\n and 0e0h\n cp 40h', ' ld a,(6bf0h)\n or a\n jr nz,translate\n ld a,h\n and 0e0h\n cp 40h',1)
s=s.replace(' ld a,b\n sub 2', ' ld a,(6bf0h)\n or a\n jr nz,objmap\n ld a,b\n sub 2',1)
s=s.replace(' ld b,a\n in a,(0b4h)', ' jr selected\nobjmap:\n ld e,b\n ld d,0\n push hl\n ld hl,6bf1h\n add hl,de\n ld a,(hl)\n pop hl\nselected:\n ld b,a\n in a,(0b4h)',1)
(lab/'alias126.asm').write_text(s)
(lab/'obj126.asm').write_text(f'''org 6b60h
 dec a
 jp nz,{sy['M_DENY']}
 ld a,d
 cp 40h
 jp nc,{sy['M_DENY']}
 push hl
 ex de,hl
 ld de,6bf1h
 ld bc,8
 ldir
 pop hl
 ld a,1
 ld (6bf0h),a
 call {sy['BREAD']}
 push af
 xor a
 ld (6bf0h),a
 pop af
 ret
''')
for n in ['alias126','obj126']:subprocess.run([pasmo,'--bin',str(lab/(n+'.asm')),str(lab/(n+'.bin'))],check=True)
b=bytearray((lab/'trial12.d88').read_bytes())
def put(addr,code,old):
 for i,x in enumerate(code):
  off=addr-0x4000+i;r=208+off//256;p=int.from_bytes(b[32+4*((r//16)^1):][:4],'little')+272*(r%16)+16+off%256
  assert b[p]^255==old[i],(hex(addr+i),b[p]^255,old[i]);b[p]=x^255
new=(lab/'alias126.bin').read_bytes();put(0x6800,new,(lab/'alias114.bin').read_bytes().ljust(len(new),b'\0'))
new=(lab/'obj126.bin').read_bytes();assert 0x6b60+len(new)<=0x6bf0
put(0x6b60,new,b'\0'*len(new));put(sy['OBJLOAD'],bytes([195,0x60,0x6b]),bytes([61,194,0x30]))
(lab/'trial13.d88').write_bytes(b);print(hashlib.sha256(b).hexdigest(),len(new))
subprocess.run(['python3',str(lab/'make85.py'),'media126',str(lab/'trial13.d88')],check=True)
s=(lab/'run123.py').read_text().replace('stack123-','obj126-').replace('media122','media126').replace('probe96/o123','probe96/o119')
(lab/'run126.py').write_text(s);subprocess.run(['python3',str(lab/'run126.py')],check=True)
