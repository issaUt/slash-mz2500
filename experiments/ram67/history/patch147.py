from pathlib import Path
import subprocess,hashlib
lab=Path.home()/'work/mz2500/lab/basic-m25';p=lab/'read147.asm'
p.write_text((lab/'read114.asm').read_text().replace(' push ix\n',' push ix\n push bc\n').replace(' pop ix\n',' pop bc\n pop ix\n'))
pasmo=str(Path.home()/'work/mz2500/ipl-compat/.tools/pasmo/pasmo');subprocess.run([pasmo,'--bin',str(p),str(lab/'read147.bin')],check=True)
old=(lab/'read114.bin').read_bytes();new=(lab/'read147.bin').read_bytes();b=bytearray((lab/'trial18.d88').read_bytes())
for i,x in enumerate(new):
 off=0x2b00+i;r=208+off//256;p=int.from_bytes(b[32+4*((r//16)^1):][:4],'little')+272*(r%16)+16+off%256
 assert b[p]^255==old.ljust(len(new),b'\0')[i];b[p]=x^255
(lab/'trial19.d88').write_bytes(b);print(hashlib.sha256(b).hexdigest())
subprocess.run(['python3',str(lab/'make85.py'),str(lab/'media147'),str(lab/'trial19.d88')],check=True)
s=(lab/'run146.py').read_text().replace('pair146-','bc147-').replace('media146','media147');(lab/'run147.py').write_text(s);subprocess.run(['python3',str(lab/'run147.py')],check=True)
