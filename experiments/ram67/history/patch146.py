from pathlib import Path
import shutil,subprocess,hashlib
lab=Path.home()/'work/mz2500/lab/basic-m25';d=lab/'sio146';shutil.copytree(lab/'sio142',d)
p=d/'layout.asm';s=p.read_text();old=' defs 5700h-$,0\n include "cursor.asm"\n include "mouseirq.asm"\n if $>5e00h';assert old in s;s=s.replace(old,' defs 5a00h-$,0\n include "mouseirq.asm"\n include "cursor.asm"\n if $>5e20h');p.write_text(s)
p=d/'mouseirq.asm';s=p.read_text().replace(' ld sp,5e00h',' ld sp,5e80h').replace(' ld sp,5a00h',' ld sp,5800h');p.write_text(s)
p=d/'irqalias.asm';p.write_text(p.read_text().replace(' ld sp,5e00h',' ld sp,5e80h'))
pasmo=str(Path.home()/'work/mz2500/ipl-compat/.tools/pasmo/pasmo');subprocess.run([pasmo,'--bin','irqalias.asm','irqalias.bin'],cwd=d,check=True);subprocess.run([pasmo,'--bin','layout.asm','layout.bin','layout.sym'],cwd=d,check=True)
code=(d/'layout.bin').read_bytes();old=(lab/'sio142/layout.bin').read_bytes();assert len(code)==8192 and not any(code[0x800:0x16cb]) and not any(code[0x1800:0x1a00])
b=bytearray((lab/'trial17.d88').read_bytes())
for i in range(8192):
 r=176+i//256;p=int.from_bytes(b[32+4*((r//16)^1):][:4],'little')+272*(r%16)+16+i%256
 assert b[p]^255==old[i];b[p]=code[i]^255
(lab/'trial18.d88').write_bytes(b);print(hashlib.sha256(b).hexdigest())
subprocess.run(['python3',str(lab/'make85.py'),str(lab/'media146'),str(lab/'trial18.d88')],check=True)
s=(lab/'run142.py').read_text().replace('pair142-','pair146-').replace('media142','media146');(lab/'run146.py').write_text(s);subprocess.run(['python3',str(lab/'run146.py')],check=True)
