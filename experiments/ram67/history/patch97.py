from pathlib import Path
import subprocess,hashlib
lab=Path.home()/'work/mz2500/lab/basic-m25'
src=Path('/mnt/d/home/Codex/ram67lab')
sy={x.split()[0]:int(x.split()[2][:-1],16) for x in (src/'trial04b.sym').read_text().splitlines() if 'EQU' in x}
source=f"""org 6600h
ffunc:
 cp 3
 jp nz,{sy['M_DENY']}
 ld a,(0842h)
 cp 088h
 jp nz,{sy['M_DENY']}
 ld a,(05e2h)
 ld c,a
 ld b,0
 xor a
 ret
init:
 push af
 push hl
 ld hl,ffunc
 ld (03c3h),hl
 ld a,6
 ld (03c5h),a
 pop hl
 pop af
 jp {sy['BOOTONLY']}
"""
(lab/'ffunc97.asm').write_text(source)
subprocess.run([str(Path.home()/'work/mz2500/ipl-compat/.tools/pasmo/pasmo'),'--bin',str(lab/'ffunc97.asm'),str(lab/'ffunc97.bin'),str(lab/'ffunc97.sym')],check=True)
symbols={x.split()[0]:int(x.split()[2][:-1],16) for x in (lab/'ffunc97.sym').read_text().splitlines() if 'EQU' in x}
b=bytearray((lab/'trial07.d88').read_bytes())
def put(addr,code,check=None):
 for i,x in enumerate(code):
  off=addr-0x4000+i;r=208+off//256
  p=int.from_bytes(b[32+4*((r//16)^1):][:4],'little')+272*(r%16)+16+off%256
  assert b[p]^255==(check[i] if check is not None else 0)
  b[p]=x^255
put(0x6600,(lab/'ffunc97.bin').read_bytes())
put(0x401c,bytes([195,symbols['init']&255,symbols['init']>>8]),bytes([195,sy['BOOTONLY']&255,sy['BOOTONLY']>>8]))
(lab/'trial08.d88').write_bytes(b)
print(hashlib.sha256(b).hexdigest(),len((lab/'ffunc97.bin').read_bytes()))
