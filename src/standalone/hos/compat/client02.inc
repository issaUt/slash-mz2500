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
 ld a,workbank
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
; Two LIFO seeds in five bytes: X0 Y0 H0|H1 X1 Y1.
; H0 uses bits 7,1,0 and H1 uses 3,5,4. Odd top points at H0.
seedodd equ seedbuf+3
pushseed:
 ld a,(seedodd)
 or a
 jr z,firstseed
 call seedread
 ld a,(seedbuf)
 and 83h
 ld c,a
 ld de,(px)
 ld a,e
 ld (seedbuf+1),a
 ld a,d
 ld de,(py)
 rrc d
 or d
 rept 4
 rlca
 endm
 or c
 ld (seedbuf),a
 ld a,e
 ld (seedbuf+2),a
 call seedwrite
 inc hl
 jr pushedseed
firstseed:
 ld de,(px)
 ld a,e
 ld (seedbuf),a
 ld a,d
 ld de,(py)
 ld (seedbuf+1),de
 rrc d
 or d
 ld (seedbuf+2),a
 call seedwrite
pushedseed:
 inc hl
 inc hl
 ld (tailptr),hl
 ld a,(seedodd)
 xor 1
 ld (seedodd),a
 ret
popseed:
 dec hl
 dec hl
 ld a,(seedodd)
 xor 1
 ld (seedodd),a
 jr z,popfirst
 dec hl
 ld (tailptr),hl
 call seedread
 ld a,(seedbuf)
 rept 4
 rlca
 endm
 ld hl,(seedbuf+1)
 ld (seedbuf),hl
 ld (seedbuf+2),a
 ret
popfirst:
 ld (tailptr),hl
 jp seedread
