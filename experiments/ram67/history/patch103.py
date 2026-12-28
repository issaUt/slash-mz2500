from pathlib import Path
import subprocess,hashlib
lab=Path.home()/'work/mz2500/lab/basic-m25';src=Path('/mnt/d/home/Codex/ram67lab')
sy={x.split()[0]:int(x.split()[2][:-1],16) for x in (src/'trial04b.sym').read_text().splitlines() if 'EQU' in x}
s="""org 6800h
 ld a,h
 and 0e0h
 cp 40h
 jr z,translate
 cp 60h
 ret nz
translate:
 push bc
 push de
 ld a,h
 and 0e0h
 rrca
 rrca
 rrca
 rrca
 rrca
 ld b,a
 push hl
 ld hl,0
 add hl,sp
 ld a,h
 pop hl
 sub 0a0h
 cp 21h
 ld a,5
 jr nc,window
 dec a
window:
 ld (ALNUM),a
 sub b
 rrca
 rrca
 rrca
 ld (ALBIAS),a
 add a,h
 ld h,a
 ld a,b
 add a,80h
 ld e,a
 ld d,5
 ld a,(de)
 ld b,a
 in a,(0b4h)
 ld (OLDSEL),a
 ld a,(ALNUM)
 out (0b4h),a
 in a,(0b5h)
 ld (OLDWIN),a
 ld a,(ALNUM)
 out (0b4h),a
 ld a,b
 out (0b5h),a
 pop de
 pop bc
 xor a
 ret
"""
s=''.join(f'{k} equ {sy[k]}\n' for k in ['ALNUM','ALBIAS','OLDSEL','OLDWIN'])+s
(lab/'alias102.asm').write_text(s)
subprocess.run([str(Path.home()/'work/mz2500/ipl-compat/.tools/pasmo/pasmo'),'--bin',str(lab/'alias102.asm'),str(lab/'alias102.bin')],check=True)
b=bytearray((lab/'trial08.d88').read_bytes())
def put(addr,code,check=None):
 for i,x in enumerate(code):
  off=addr-0x4000+i;r=208+off//256
  p=int.from_bytes(b[32+4*((r//16)^1):][:4],'little')+272*(r%16)+16+off%256
  assert b[p]^255==(check[i] if check is not None else 0)
  b[p]=x^255
put(0x6800,(lab/'alias102.bin').read_bytes())
put(sy['ALIASIN'],bytes([195,0,0x68]),(src/'trial04b.bin').read_bytes()[sy['ALIASIN']-0x4000:sy['ALIASIN']-0x4000+3])
(lab/'trial09.d88').write_bytes(b)
print(hashlib.sha256(b).hexdigest(),len((lab/'alias102.bin').read_bytes()))
