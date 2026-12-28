from pathlib import Path
import shutil,subprocess,hashlib
lab=Path.home()/'work/mz2500/lab/basic-m25';d=lab/'sio132';shutil.copytree(lab/'sio130',d)
p=d/'b_legacy.inc';s=p.read_text().replace(' push hl\n ld hl,(02bbh)\n inc hl',' ld hl,17\n add hl,sp').replace('b_route_done:\n pop hl','b_route_done:');p.write_text(s)
pasmo=str(Path.home()/'work/mz2500/ipl-compat/.tools/pasmo/pasmo');subprocess.run([pasmo,'--bin','layout.asm','layout.bin','layout.sym'],cwd=d,check=True)
code=(d/'layout.bin').read_bytes();old=(lab/'sio130/layout.bin').read_bytes();b=bytearray((lab/'trial14.d88').read_bytes())
assert len(code)==8192 and not any(code[0x800:0x16cb])
for i in range(8192):
 r=176+i//256;p=int.from_bytes(b[32+4*((r//16)^1):][:4],'little')+272*(r%16)+16+i%256
 assert b[p]^255==old[i];b[p]=code[i]^255
(lab/'trial15.d88').write_bytes(b);print(hashlib.sha256(b).hexdigest())
subprocess.run(['python3',str(lab/'make85.py'),str(lab/'media132'),str(lab/'trial15.d88')],check=True)
s=(lab/'run130.py').read_text().replace('b130-','b132-').replace('media130','media132');(lab/'run132.py').write_text(s);subprocess.run(['python3',str(lab/'run132.py')],check=True)
