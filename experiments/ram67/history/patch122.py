from pathlib import Path
import subprocess,hashlib
lab=Path.home()/'work/mz2500/lab/basic-m25';src=Path('/mnt/d/home/Codex/ram67lab')
sy={x.split()[0]:int(x.split()[2][:-1],16) for x in (src/'trial04b.sym').read_text().splitlines() if 'EQU' in x}
(lab/'gvec122.asm').write_text(f'org 6b40h\n ld hl,{sy["GVEC"]}\n ld c,0ffh\n ret\n')
subprocess.run([str(Path.home()/'work/mz2500/ipl-compat/.tools/pasmo/pasmo'),'--bin',str(lab/'gvec122.asm'),str(lab/'gvec122.bin')],check=True)
b=bytearray((lab/'trial11.d88').read_bytes())
assert hashlib.sha256(b).hexdigest()=='a993a0d60ec3424e194d3c6fdde2324d4efdd37bc595bd3f464115b6509802e5'
def put(addr,code,check):
 for i,x in enumerate(code):
  off=addr-0x4000+i;r=208+off//256
  p=int.from_bytes(b[32+4*((r//16)^1):][:4],'little')+272*(r%16)+16+off%256
  assert b[p]^255==check[i];b[p]=x^255
code=(lab/'gvec122.bin').read_bytes();put(0x6b40,code,b'\0'*len(code))
addr=sy['GLOOP']-5
old=bytes([0x21,sy['GVEC']&255,sy['GVEC']>>8])
put(addr,bytes([0xcd,0x40,0x6b]),old)
(lab/'trial12.d88').write_bytes(b)
print(hashlib.sha256(b).hexdigest(),hex(addr))
s=(lab/'run119.py').read_text().replace('err119-','vec122-').replace('media114','media122').replace("['compat','trial']","['trial']")
(lab/'run122.py').write_text(s)
