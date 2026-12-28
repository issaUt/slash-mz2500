from pathlib import Path
import shutil,subprocess,hashlib
lab=Path.home()/'work/mz2500/lab/basic-m25';d=lab/'sio130';shutil.copytree(lab/'sio109',d)
s=(d/'ext78.inc').read_text();assert s.count(' jp nz,rs')>=1;s=s.replace(' jp nz,rs',' jp nz,b_legacy',1);(d/'ext78.inc').write_text(s)
s=(d/'serial.asm').read_text();old=' sla e\n call route\n ld (iy+7),a';assert old in s;s=s.replace(old,' sla e\n call b_route\n ld (iy+7),a',1);(d/'serial.asm').write_text(s)
(d/'b_legacy.inc').write_text('''; Standard B-channel functions used by external PDD.
b_legacy:
 cp 8
 jr z,b_dtr
 cp 0dh
 jp nz,rs
 call drain
 ld a,(iy+2)
 sub (iy+1)
 ld b,a
 ld e,0
 ld a,(iy+3)
 or a
 ret z
 scf
 ret
b_dtr:
 ld a,(iy+0)
 dec a
 jp nz,error
 ld a,5
 out (0a3h),a
 ld a,68h
 bit 0,b
 jr z,b_write
 or 80h
b_write:
 out (0a3h),a
 or a
 ret
; Preserve the pointing-device route when PDD opens B as serial.
; PDD lives in this dedicated bank and calls i78 from the same bank.
b_route:
 ld a,e
 or a
 jr nz,b_route_go
 push hl
 ld hl,(02bbh)
 inc hl
 ld a,(hl)
 cp 5
 jr nz,b_route_done
 ld a,(0470h)
 cp 5
 jr nz,b_route_done
 ld e,8
b_route_done:
 pop hl
b_route_go:
 jp route
''')
s=(d/'layout.asm').read_text();s=s.replace(' defs 47f0h-$,0',' defs 4600h-$,0\n include "b_legacy.inc"\n defs 47f0h-$,0');(d/'layout.asm').write_text(s)
pasmo=str(Path.home()/'work/mz2500/ipl-compat/.tools/pasmo/pasmo');subprocess.run([pasmo,'--bin','layout.asm','layout.bin','layout.sym'],cwd=d,check=True)
code=(d/'layout.bin').read_bytes();assert len(code)==8192 and not any(code[0x800:0x16cb])
b=bytearray((lab/'trial13.d88').read_bytes());old=(lab/'sio109/layout.bin').read_bytes()
for i in range(8192):
 r=176+i//256;p=int.from_bytes(b[32+4*((r//16)^1):][:4],'little')+272*(r%16)+16+i%256
 assert b[p]^255==old[i];b[p]=code[i]^255
(lab/'trial14.d88').write_bytes(b);print(hashlib.sha256(b).hexdigest())
subprocess.run(['python3',str(lab/'make85.py'),str(lab/'media130'),str(lab/'trial14.d88')],check=True)
s=(lab/'run129.py').read_text().replace('mouse129-','b130-').replace('media126','media130').replace("['11','15','orig']","['11','15']")
(lab/'run130.py').write_text(s);subprocess.run(['python3',str(lab/'run130.py')],check=True)
