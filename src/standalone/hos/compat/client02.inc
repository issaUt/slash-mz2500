 include "lease.inc"
poolold3: db 0
poolsel: db 0
seedroom:
 ld hl,(tailptr)
 ld de,workbase+workbytes
 inc hl
 inc hl
 or a
 sbc hl,de
 jr c,seedfits
 scf
 ret
seedfits:
 or a
 ld hl,(tailptr)
 ret
paintfail:
 ld sp,59feh
 call finish
 jp bad
paintdone:
 jp finish
trbegin:
 push ix
 pop hl
 ld de,workbase
 ld ix,workbase
 ld bc,17
 ldir
 push de
 pop iy
 ld (trsp),sp
 call map
 jp trmappedstart
trend:
 jp finish
trerror:
 call finish
 jp bad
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
; 02 stays visible throughout. A nested caller pointer may refer to
; the hidden page. Only the individual byte access remaps slot 3.
usercopy:
 ld a,h
 and 0e0h
 cp 60h
 jr z,userbyte
 ldir
 ret
userbyte:
 call userread
 ld (de),a
 inc de
 inc hl
 dec bc
 ld a,b
 or c
 jr nz,userbyte
 ret
userread:
 push bc
 call leasetable
 pop bc
 ret
; Single entry and exit. FNC at 4003h is not a graphics service.
joinsvc equ gtemp+96
joincy equ gtemp+97
joinflags equ gtemp+98
joina equ joinflags+1
joinbc equ gtemp+100
joinde equ gtemp+102
joinhl equ gtemp+104
joinentry:
 ld (joinsvc),a
 ld a,i
 di
 jp po,joindi
 ld a,0fbh
 jr joiniff
joindi:
 xor a
joiniff:
 ld (joinret),a
 ld (joinbc),bc
 ld (joinde),de
 ld (joinhl),hl
 pop bc
 ld (joinflags),bc
 ld a,c
 and 1
 ld (joincy),a
 push ix
 push iy
 ld (joinsp+1),sp
 ld sp,5a00h
 ; Copy a hidden descriptor into the bottom of the private stack page.
 ; 54h has the largest list (count + 16 x 4). Others fit in 24 bytes.
 ld a,h
 and 0e0h
 cp 60h
 jr nz,visible
 ld de,5900h
 ld bc,65
 ldir
 ld hl,5900h
visible:
 push hl
 pop ix
 in a,(0b4h)
 ld (poolsel),a
 ld a,3
 out (0b4h),a
 in a,(0b5h)
 ld (poolold3),a
 ld a,3
 out (0b4h),a
 out (0b5h),a
 ld hl,joinleave
 push hl
 ld hl,(joinflags)
 push hl
 push ix
 pop hl
 ld bc,(joinbc)
 ld de,(joinde)
 ld a,(joinsvc)
 or a
 jp z,normaldispatch
 jp jointail
joinleave:
 push af
 ld a,3
 out (0b4h),a
 ld a,(poolold3)
 out (0b5h),a
 ld a,(poolsel)
 out (0b4h),a
 pop af
joinsp: ld sp,0
 pop iy
 pop ix
 ld bc,(joinbc)
 ld de,(joinde)
 ld hl,(joinhl)
joinret: nop
 ret
