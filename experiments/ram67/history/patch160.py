from pathlib import Path
import subprocess,hashlib
lab=Path.home()/'work/mz2500/lab/basic-m25';src=Path('/mnt/d/home/Codex/ram67lab');sy={x.split()[0]:int(x.split()[2][:-1],16) for x in (src/'trial04b.sym').read_text().splitlines() if 'EQU' in x}
b=bytearray((lab/'trial20.d88').read_bytes());oldb=(lab/'trial07.d88').read_bytes()
for i in range(8):
 off=sy['OBJLOAD']-0x4000+i;r=208+off//256;p=int.from_bytes(b[32+4*((r//16)^1):][:4],'little')+272*(r%16)+16+off%256
 if i<3:assert b[p]^255==bytes([195,0x60,0x6b])[i]
 b[p]=oldb[p]
(lab/'trial21.d88').write_bytes(b);print(hashlib.sha256(b).hexdigest())
subprocess.run(['python3',str(lab/'make85.py'),str(lab/'media160'),str(lab/'trial21.d88')],check=True)
s=(lab/'run158.py').read_text().replace('alias158-','current160-').replace('media158','media160');(lab/'run160.py').write_text(s);subprocess.run(['python3',str(lab/'run160.py')],check=True)
