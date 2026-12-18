 include "lease.inc"
poolold3: db 0
poolsel: db 0
; Save stack before hiding caller memory. Private stack grows down from 5A00.
poolenter:
 in a,(0b4h)
 ld (poolsel),a
 ld a,3
 out (0b4h),a
 in a,(0b5h)
 ld (poolold3),a
 ld a,3
 out (0b4h),a
 ld a,7
 out (0b5h),a
 ret
poolleave:
 ld a,3
 out (0b4h),a
 ld a,(poolold3)
 out (0b5h),a
 ld a,(poolsel)
 out (0b4h),a
 ret
seedlease:
 ld hl,lease
 jr seedop
seedrelease:
 ld hl,releaselease
 jr seedop
seedgrow:
 ld hl,growlease
seedop:
 ld (seedfn+1),hl
 ld (seedsp+1),sp
 ld sp,5a00h
 call poolenter
seedfn: call lease
 call poolleave
seedsp: ld sp,0
 ret
seedroom:
 ld hl,(tailptr)
 ld de,(leaseend)
 inc hl
 inc hl
 or a
 sbc hl,de
 jr c,seedfits
 call seedgrow
 jr c,seedfull
seedfits:
 or a
 ld hl,(tailptr)
 ret
seedfull:
 scf
 ret
paintdone:
 call seedrelease
 jp finish
; Transfer: stage arguments while original slot 3 is visible.
trbegin:
 ld (callertr+1),sp
 ld sp,5a00h
 push ix
 pop hl
 ld de,gtemp+25
 ld bc,17
 ldir
 call poolenter
 call lease
 jr c,trbusy
 push hl
 pop ix
 ex de,hl
 ld hl,gtemp+25
 ld bc,17
 ldir
 push de
 pop iy
 ld (trsp),sp
 call map
 jp trmappedstart
trend:
 call finish
 call releaselease
 or a
 jr trleave
trerror:
 call finish
 call releaselease
trbusy:
 scf
trleave:
 call poolleave
callertr: ld sp,0
 jp c,bad
 jp ok
trreadyaux equ 5e97h
trdirect:
 cp 60h
 jr nz,trnot3
 ld a,h
 xor 0c0h
 ld h,a
 ld a,(poolold3)
 jr trset5
trnot3:
 cp 0a0h
 jr nz,trnot5
 ld a,(restore5+1)
trset5:
 ld c,a
 ld a,5
 out (0b4h),a
 ld a,c
 out (0b5h),a
 jp trreadyaux
trnot5:
 cp 0c0h
 call z,originalpage
 jp trreadyaux
