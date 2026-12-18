box:
 call start
 if defined split7
 ; Order the endpoints once. Clamp the loop, not the two outline edges.
 ld l,(ix+4)
 ld h,(ix+5)
 ld e,(ix+8)
 ld d,(ix+9)
 or a
 sbc hl,de
 add hl,de
 jr c,boxordered
 ex de,hl
boxordered:
 ld (boxfirst),hl
 ld (boxlast),de
 ld bc,(top)
 or a
 sbc hl,bc
 jr nc,boxstart
 ld hl,0
boxstart:
 add hl,bc
 ld (py),hl
 ld hl,(bottom)
 or a
 sbc hl,de
 jr nc,boxend
 ld de,(bottom)
boxend:
 ld (boxstop),de
 ex de,hl
 ld de,(py)
 or a
 sbc hl,de
 jp c,finish
byloop:
 ld hl,(py)
 ld de,(boxfirst)
 or a
 sbc hl,de
 jr z,bedge
 add hl,de
 ld de,(boxlast)
 or a
 sbc hl,de
 else
 ld hl,(top)
 ld (py),hl
byloop:
 ld hl,(py)
 ld e,(ix+4)
 ld d,(ix+5)
 ld c,(ix+8)
 ld b,(ix+9)
 call within
 jr c,bskip
 endif
 jr z,bedge
 ld a,(ix+10)
 and 3
 jr nz,bedge
 ld l,(ix+2)
 ld h,(ix+3)
 ld (px),hl
 call plot
 ld l,(ix+6)
 ld h,(ix+7)
 ld (px),hl
 call plot
 jr bskip
bedge:
 ld l,(ix+2)
 ld h,(ix+3)
 ld e,(ix+6)
 ld d,(ix+7)
 call clipspan
bskip:
 ld hl,(py)
 inc hl
 ld (py),hl
 if defined split7
 ld de,(boxstop)
 else
 ld de,(bottom)
 endif
 ex de,hl
 or a
 sbc hl,de
 jr nc,byloop
 jp finish
 if defined split7
 if defined split7
; boxfirst is defined in work02.inc
; boxlast is defined in work02.inc
; boxstop is defined in work02.inc
 else
boxfirst: dw 0
boxlast: dw 0
boxstop: dw 0
 endif
 else
within:
 push hl
 ld h,b
 ld l,c
 or a
 sbc hl,de
 jr nc,ordered
 ld h,b
 ld l,c
 ld b,d
 ld c,e
 ex de,hl
ordered:
 pop hl
 push hl
 or a
 sbc hl,de
 pop de
 ret c
 ret z
 ld h,b
 ld l,c
 sbc hl,de
 ret
 endif
; Midpoint, full circle with unit aspect
circle:
 ld a,(ix+8)
 cp 3
 jp z,fan
 or a
 jp nz,bad
 ld a,(ix+9)
 or (ix+10)
 or (ix+11)
 or (ix+12)
 or (ix+13)
 jp nz,bad
 ld a,(ix+14)
 cp 83h
 jp nz,bad
 ld a,(ix+15)
 cp 49h
 jp nz,bad
 ld a,(ix+16)
 cp 0fh
 jp nz,bad
 ld a,(ix+17)
 cp 0dah
 jp nz,bad
 ld a,(ix+19)
 cp 81h
 jp nz,bad
 ld a,(ix+20)
 or (ix+21)
 or (ix+22)
 or (ix+23)
 jp nz,bad
 ld a,(ix+7)
 cp 8
 jp nc,bad
 call start
 ld l,(ix+6)
 ld h,(ix+7)
 ld (rx),hl
 ex de,hl
 ld hl,0
 ld (ry),hl
 inc hl
 or a
 sbc hl,de
 ld (err),hl
oct:
 ld hl,(rx)
 ld de,(ry)
 or a
 sbc hl,de
 jp c,finish
 ld b,8
reflect:
 push bc
 ld hl,(rx)
 ld de,(ry)
 bit 2,b
 jr z,noswap
 ex de,hl
noswap:
 push de
 ld e,(ix+2)
 ld d,(ix+3)
 bit 0,b
 call offsetxy
 ld (px),hl
 pop hl
 ld e,(ix+4)
 ld d,(ix+5)
 bit 1,b
 call offsetxy
 ld (py),hl
 call plot
 pop bc
 djnz reflect
 ld hl,(ry)
 inc hl
 ld (ry),hl
 add hl,hl
 inc hl
 ld de,(err)
 bit 7,d
 jr nz,keepx
 push hl
 ld hl,(rx)
 dec hl
 ld (rx),hl
 add hl,hl
 pop bc
 ex de,hl
 or a
 sbc hl,de
 add hl,bc
 jr nexterr
keepx:
 add hl,de
nexterr:
 ld (err),hl
 jr oct
offsetxy:
 jr nz,minusxy
 add hl,de
 ret
minusxy:
 ex de,hl
 or a
 sbc hl,de
 ret
 if defined split7
; rx is defined in work02.inc
; ry is defined in work02.inc
 else
rx: dw 0
ry: dw 0
 endif
; Iterative boundary fill. Stack stores one seed per adjacent run.
paint:
 ld a,(ix+6)
 dec a
 cp 16
 jp nc,bad
 ld a,(ix+9)
 and 15
 ld (ink),a
 call map
 ld e,0
 ld a,7
 call gwrite
 ld l,(ix+0)
 ld h,(ix+1)
 ld (px),hl
 ld l,(ix+2)
 ld h,(ix+3)
 ld (py),hl
 call seedlease
 jp c,trpaintfail
 ld (tailptr),hl
 call eligible
 jp nz,paintdone
fillrow:
 ld hl,(px)
 dec hl
 ld (px),hl
 call eligible
 jr z,fillrow
 ld hl,(px)
 inc hl
 ld (px),hl
 xor a
 ld (runs),a
 ld (runs+1),a
fillnext:
 call put
 ld hl,(py)
 push hl
 dec hl
 ld (py),hl
 ld iy,runs
 call neighbor
 pop hl
 push hl
 inc hl
 ld (py),hl
 inc iy
 call neighbor
 pop hl
 ld (py),hl
 ld hl,(px)
 inc hl
 ld (px),hl
 call eligible
 jr z,fillnext
getseed:
 ld hl,(tailptr)
 ld de,(leasebase)
 or a
 sbc hl,de
 jp z,paintdone
 add hl,de
 ld de,3
 or a
 sbc hl,de
 ld (tailptr),hl
 call seedread
 ld a,(seedbuf+2)
 rlca
 ld d,0
 rl d
 ld a,(seedbuf+1)
 ld e,a
 ld (py),de
 ld a,(seedbuf+2)
 ; X high bits already occupy bits 0 and 1
 and 3
 ld d,a
 ld a,(seedbuf)
 ld e,a
 ld (px),de
 call eligible
 jr nz,getseed
 jp fillrow
neighbor:
 call eligible
 jr z,openrun
 ld (iy+0),0
 ret
openrun:
 ld a,(iy+0)
 or a
 ret nz
 inc (iy+0)
 call seedroom
 jr nc,spaceleft
 pop hl
 pop hl
 call seedrelease
trpaintfail:
 call finish
 jp bad
spaceleft:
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
 ld hl,(tailptr)
 inc hl
 inc hl
 inc hl
 ld (tailptr),hl
 ret
; seedbuf is defined in work02.inc
eligible:
 call inside
 jr nc,readcolor
 ld a,1
 or a
 ret
readcolor:
 call samplepixel
 jr compareink
samplepixel:
 call address
 ; Direct read latches all planes. Memory returns blue (reg 07h=0).
 ld d,0
 ld a,(hl)
 and e
 neg
 rr d
 in a,(0bdh)
 and e
 neg
 rr d
 in a,(0beh)
 and e
 neg
 rr d
 in a,(0bfh)
 and e
 neg
 rr d
 ld a,d
 rrca
 rrca
 rrca
 rrca
 ld d,a
 ret
compareink:
 ld a,(ink)
 cp d
 jr z,blocked
 ld l,(ix+4)
 ld h,(ix+5)
 ld b,(ix+6)
boundloop:
 ld a,(hl)
 cp d
 jr z,blocked
 inc hl
 djnz boundloop
 xor a
 ret
blocked:
 ld a,1
 or a
 ret
 if defined split7
; runs is defined in work02.inc
; tailptr is defined in work02.inc
 else
runs: dw 0
tailptr: dw 0
 endif

