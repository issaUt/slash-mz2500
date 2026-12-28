from pathlib import Path
import subprocess,hashlib
lab=Path.home()/'work/mz2500/lab/basic-m25'
s=(lab/'alias126.asm').read_text();old=' rrca\n rrca\n rrca\n ld (ALBIAS),a';assert old in s;s=s.replace(old,' rrca\n rrca\n rrca\n and 0e0h\n ld (ALBIAS),a');(lab/'alias158.asm').write_text(s)
pasmo=str(Path.home()/'work/mz2500/ipl-compat/.tools/pasmo/pasmo');subprocess.run([pasmo,'--bin',str(lab/'alias158.asm'),str(lab/'alias158.bin')],check=True)
old=(lab/'alias126.bin').read_bytes();new=(lab/'alias158.bin').read_bytes();b=bytearray((lab/'trial19.d88').read_bytes())
for i,x in enumerate(new):
 off=0x2800+i;r=208+off//256;p=int.from_bytes(b[32+4*((r//16)^1):][:4],'little')+272*(r%16)+16+off%256
 assert b[p]^255==old.ljust(len(new),b'\0')[i];b[p]=x^255
(lab/'trial20.d88').write_bytes(b);print(hashlib.sha256(b).hexdigest())
subprocess.run(['python3',str(lab/'make85.py'),str(lab/'media158'),str(lab/'trial20.d88')],check=True)
s=(lab/'run147.py').read_text().replace('bc147-','alias158-').replace('media147','media158').replace("STOP='3600'","STOP='6500'");(lab/'run158.py').write_text(s);subprocess.run(['python3',str(lab/'run158.py')],check=True)
