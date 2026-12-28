from pathlib import Path
import subprocess,hashlib
lab=Path.home()/'work/mz2500/lab/basic-m25'
src=Path('/mnt/d/home/Codex/ram67lab')
old=(lab/'alias102.bin').read_bytes()
s=(lab/'alias102.asm').read_text()
s=s.replace(' ld a,b\n add a,80h\n ld e,a\n ld d,5\n ld a,(de)\n ld b,a',""" ld a,b
 sub 2
 add a,a
 inc a
 ld e,a
 ld d,0
 push hl
 ld hl,(02bbh)
 add hl,de
 ld a,(hl)
 pop hl
 ld b,a""")
assert s!=(lab/'alias102.asm').read_text()
(lab/'alias114.asm').write_text(s)
pasmo=str(Path.home()/'work/mz2500/ipl-compat/.tools/pasmo/pasmo')
subprocess.run([pasmo,'--bin',str(lab/'alias114.asm'),str(lab/'alias114.bin')],check=True)
sy={x.split()[0]:int(x.split()[2][:-1],16) for x in (src/'trial04b.sym').read_text().splitlines() if 'EQU' in x}
(lab/'read114.asm').write_text(f'org 6b00h\n push hl\n push de\n push ix\n call {sy["M_READ"]}\n pop ix\n pop de\n pop hl\n ret\n')
subprocess.run([pasmo,'--bin',str(lab/'read114.asm'),str(lab/'read114.bin')],check=True)
b=bytearray((lab/'trial10.d88').read_bytes())
assert hashlib.sha256(b).hexdigest()=='1c045d0d7795dd2539fa0132bbd606051ad1a8c724266773a0b5fdcb43cc86e9'
def put(addr,code,check):
 for i,x in enumerate(code):
  off=addr-0x4000+i;r=208+off//256
  p=int.from_bytes(b[32+4*((r//16)^1):][:4],'little')+272*(r%16)+16+off%256
  assert b[p]^255==check[i]
  b[p]=x^255
new=(lab/'alias114.bin').read_bytes()
put(0x6800,new,old.ljust(len(new),b'\0'))
code=(lab/'read114.bin').read_bytes();put(0x6b00,code,b'\0'*len(code))
binary=(src/'trial04b.bin').read_bytes();entry=sy['BREADTAIL']
put(entry,bytes([195,0,0x6b]),binary[entry-0x4000:entry-0x4000+3])
(lab/'trial11.d88').write_bytes(b)
print(hashlib.sha256(b).hexdigest(),len(new),len(code))
