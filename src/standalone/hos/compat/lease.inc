; Slot 3 always holds 03. Access the caller's former page via slot 7.
leasetable:
 ld a,h
 and 0e0h
 cp 60h
 jr z,hiddenbyte
 ld a,(hl)
 ret
hiddenbyte:
 scf
userio:
 push hl
 push af
 ld a,7
 out (0b4h),a
 in a,(0b5h)
 ld (restore7+1),a
 ld a,7
 out (0b4h),a
 ld a,(poolold3)
 out (0b5h),a
 set 7,h
 pop af
 jr c,userget
 ld (hl),a
userget:
 ld c,(hl)
 ld a,7
 out (0b4h),a
restore7: ld a,0
 out (0b5h),a
 ld a,c
 pop hl
 ret
