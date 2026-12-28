from pathlib import Path
import shutil,subprocess,hashlib
lab=Path.home()/'work/mz2500/lab/basic-m25';d=lab/'sio140';shutil.copytree(lab/'sio132',d)
pasmo=str(Path.home()/'work/mz2500/ipl-compat/.tools/pasmo/pasmo')
(d/'irqalias.asm').write_text('''org 2680h
 ld a,2
 out (0b4h),a
 in a,(0b5h)
 push af
 ld a,2
 out (0b4h),a
 ld a,5
 out (0b5h),a
 call 4006h
 ld a,2
 out (0b4h),a
 pop af
 out (0b5h),a
 ret
''')
subprocess.run([pasmo,'--bin','irqalias.asm','irqalias.bin'],cwd=d,check=True)
(d/'pairirq.inc').write_text('''; R5 capability in low common RAM, paired ROM/RAM only.
pair_attach:
 xor a
 ld (pair_mode),a
 ld hl,(02f0h)
 ld a,h
 cp 35h
 jr nz,pair_absent
 ld a,l
 cp 52h
 jr nz,pair_absent
 ld a,1
 ld (pair_mode),a
 ld a,i
 cp 2
 jr nz,pair_absent
 ld hl,(02f2h)
 ld a,h
 or l
 jr z,pair_install
 ld a,h
 cp 26h
 jr nz,pair_absent
 ld a,l
 cp 80h
 jr nz,pair_absent
 ld a,(si_users)
 or a
 jr z,pair_absent
 inc a
 ld (si_users),a
 xor a
 ret
pair_install:
 ld (mi_prior),hl
 ld hl,2680h
 ld (02f2h),hl
 ld a,1
 ld (si_users),a
 xor a
 ret
pair_absent:
 scf
 ret
pair_detach:
 ld hl,si_users
 dec (hl)
 ret nz
 ld hl,(02f2h)
 ld a,h
 cp 26h
 ret nz
 ld a,l
 cp 80h
 ret nz
 ld hl,(mi_prior)
 ld (02f2h),hl
 xor a
 ld (pair_mode),a
 ret
pair_mode: db 0
''')
p=d/'mouseirq.asm';s=p.read_text();s=s.replace('si_attach:\n ld a,i','si_attach:\n call pair_attach\n ret nc\n ld a,(pair_mode)\n or a\n jr nz,si_busy\n ld a,i',1)
s=s.replace('si_detach:\n ld hl,si_users','si_detach:\n ld a,(pair_mode)\n or a\n jp nz,pair_detach\n ld hl,si_users',1);p.write_text(s)
p=d/'layout.asm';s=p.read_text();s=s.replace(' defs 47f0h-$,0',' defs 4680h-$,0\n incbin "irqalias.bin"\n defs 46c0h-$,0\n include "pairirq.inc"\n defs 47f0h-$,0');p.write_text(s)
subprocess.run([pasmo,'--bin','layout.asm','layout.bin','layout.sym'],cwd=d,check=True)
code=(d/'layout.bin').read_bytes();old=(lab/'sio132/layout.bin').read_bytes();assert len(code)==8192 and not any(code[0x800:0x16cb])
b=bytearray((lab/'trial15.d88').read_bytes())
for i in range(8192):
 r=176+i//256;p=int.from_bytes(b[32+4*((r//16)^1):][:4],'little')+272*(r%16)+16+i%256
 assert b[p]^255==old[i];b[p]=code[i]^255
(lab/'trial16.d88').write_bytes(b);print(hashlib.sha256(b).hexdigest())
subprocess.run(['python3',str(lab/'make85.py'),str(lab/'media140'),str(lab/'trial16.d88')],check=True)
s=(lab/'run129.py').read_text().replace('mouse129-','pair140-').replace('media126','media140').replace("['11','15','orig']","['11','15']")
s=s.replace("Path('/mnt/d/home/Codex/ram67lab/ipl83.rom')","lab/'rom139/.build/IPL_COMPAT.ROM'")
(lab/'run140.py').write_text(s);subprocess.run(['python3',str(lab/'run140.py')],check=True)
