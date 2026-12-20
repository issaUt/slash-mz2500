; Bank 03 extended pixel operations. All descriptor reads precede VRAM mapping.
drawclear:
 xor a
 ld (tilelen),a
 ld a,(inputa)
 ld (colour),a
 xor a
 ld (operation),a
 ld hl,(left)
 ld (ax),hl
 ld hl,(top)
 ld (ay),hl
 ld hl,(right)
 ld (bx),hl
 ld hl,(bottom)
 ld (by),hl
 call initwrite
 ld hl,(ax)
 ld de,(ay)
 ld a,h
 or l
 or d
 or e
 jp nz,fillbox
 ld hl,(bx)
 ld de,319
 or a
 sbc hl,de
 jp nz,fillbox
 ld hl,(by)
 ld de,199
 or a
 sbc hl,de
 jp nz,fillbox
 ; 320 x 200, independent 8K halves. Leave 192 padding bytes intact.
 ld c,30h
 ld a,(mode)
 cp 19h
 jr nz,wipepage
 ld c,32h
wipepage:
 call selectpage
 ld a,(colour)
 rrca
 rrca
 rrca
 rrca
 call wipehalf
 ld a,(mapped)
 inc a
 ld c,a
 call selectpage
 ld a,(colour)
 call wipehalf
 jp ok
wipehalf:
 and 15
 out (0bdh),a
 ld (wipesp+1),sp
 ld sp,8000h+8000
 ld de,0ffffh
 ld b,250
wipe32:
 rept 16
 push de
 endm
 djnz wipe32
wipesp:
 ld sp,0
 ret
drawshape:
 xor a
 ld (tilelen),a
 ld a,(ix+1)
 cp 4
 jp nc,error
 ld (operation),a
 ld a,(ix+0)
 ld (colour),a
 ld (0cfdh),a
 ld l,(ix+2)
 ld h,(ix+3)
 ld (ax),hl
 ld l,(ix+4)
 ld h,(ix+5)
 ld (ay),hl
 ld a,(svc)
 cp 48h
 jr nz,shape2
 call initwrite
 call renderpx
 jp ok
shape2:
 ld l,(ix+6)
 ld h,(ix+7)
 ld (bx),hl
 ld l,(ix+8)
 ld h,(ix+9)
 ld (by),hl
 ld hl,ax+1
 ld b,4
bound:
 ld a,(hl)
 add a,8
 cp 16
 jp nc,error
 inc hl
 inc hl
 djnz bound
 ld hl,0ffffh
 ld (pattern),hl
 ld a,(ix+10)
 ld (linetype),a
 cp 1
 jr nz,maybereuse
 ld l,(ix+11)
 ld h,(ix+12)
 ld (pattern),hl
 ld (savedstyle),hl
 jr ready
maybereuse:
 ld a,(svc)
 cp 49h
 jr nz,ready
 bit 1,(ix+10)
 jr z,ready
 ld hl,(savedstyle)
 ld (pattern),hl
ready:
 call initwrite
 ld a,(svc)
 cp 49h
 jp z,segment
 ; Order each signed pair. Limit large offscreen fills to the VIEW.
 ld hl,(ax)
 ld de,(bx)
 call order
 ld (ax),hl
 ld (xmin),hl
 ld (bx),de
 ld hl,(ay)
 ld de,(by)
 call order
 ld (ay),hl
 ld (ymin),hl
 ld (by),de
 ld a,(linetype)
 cp 3
 jp z,boxpattern
 cp 2
 jp z,fillbox
 jp nc,error
 ; Follow the perimeter once, so XOR never cancels a corner.
topedge:
 call styled
 ld hl,(ax)
 ld de,(bx)
 or a
 sbc hl,de
 jr z,topend
 ld hl,(ax)
 inc hl
 ld (ax),hl
 jr topedge
topend:
 ld hl,(ay)
 ld de,(by)
 or a
 sbc hl,de
 jp z,ok
rightedge:
 ld hl,(ay)
 inc hl
 ld (ay),hl
 call styled
 ld hl,(ay)
 ld de,(by)
 or a
 sbc hl,de
 jr nz,rightedge
 ld hl,(ax)
 ld de,(xmin)
 or a
 sbc hl,de
 jp z,ok
bottomedge:
 ld hl,(ax)
 dec hl
 ld (ax),hl
 call styled
 ld hl,(ax)
 ld de,(xmin)
 or a
 sbc hl,de
 jr nz,bottomedge
leftedge:
 ld hl,(ay)
 dec hl
 ld (ay),hl
 ld de,(ymin)
 or a
 sbc hl,de
 jp z,ok
 call styled
 jr leftedge
order:
 push hl
 or a
 sbc hl,de
 pop hl
 ret m
 ex de,hl
 ret
fillbox:
 ld hl,(ax)
 ld de,(left)
 call order
 ld (xmin),de
 ld hl,(ay)
 ld de,(top)
 call order
 ld (ay),de
 ld hl,(bx)
 ld de,(right)
 call order
 ld (bx),hl
 ld de,(xmin)
 or a
 sbc hl,de
 jp m,ok
 ld hl,(by)
 ld de,(bottom)
 call order
 ld (by),hl
 ld de,(ay)
 or a
 sbc hl,de
 jp m,ok
fillrow:
 ld a,(tilelen)
 ld hl,operation
 or (hl)
 jr nz,fillold
 ld hl,(xmin)
 ld de,(bx)
 call solidrow
 jr filladvance
fillold:
 ld a,(tilelen)
 or a
 call nz,tilerow
 ld hl,(xmin)
 ld (ax),hl
fillpixel:
 ld a,(tilelen)
 or a
 call nz,tilepixel
 call checkedpx
 ld hl,(ax)
 inc hl
 ld (ax),hl
 ld de,(bx)
 ex de,hl
 or a
 sbc hl,de
 jr nc,fillpixel
filladvance:
 ld hl,(ay)
 inc hl
 ld (ay),hl
 ld de,(by)
 ex de,hl
 or a
 sbc hl,de
 jr nc,fillrow
 jp ok
segment:
 call walk
 call styled
 jp ok
walk:
 ld hl,(bx)
 ld de,(ax)
 call delta
 ld (dx),hl
 ld (incx),bc
 ld hl,(by)
 ld de,(ay)
 call delta
 ld (dy),hl
 ld (incy),bc
 ex de,hl
 ld hl,(dx)
 or a
 sbc hl,de
 ld (err),hl
nextdot:
 ld hl,(ax)
 ld de,(bx)
 or a
 sbc hl,de
 jr nz,advance
 ld hl,(ay)
 ld de,(by)
 sbc hl,de
 ret z
advance:
 call styled
 ld hl,(err)
 add hl,hl
 push hl
 ld de,(dy)
 add hl,de
 bit 7,h
 jr nz,skipx
 ld hl,(err)
 or a
 sbc hl,de
 ld (err),hl
 ld hl,(ax)
 ld de,(incx)
 add hl,de
 ld (ax),hl
skipx:
 pop de
 ld hl,(dx)
 or a
 sbc hl,de
 bit 7,h
 jr nz,nextdot
 ld hl,(err)
 ld de,(dx)
 add hl,de
 ld (err),hl
 ld hl,(ay)
 ld de,(incy)
 add hl,de
 ld (ay),hl
 jr nextdot
delta:
 ld bc,1
 or a
 sbc hl,de
 ret p
 ld bc,-1
 ex de,hl
 ld hl,0
 or a
 sbc hl,de
 ret
styled:
 ld hl,(pattern)
 add hl,hl
 ld (pattern),hl
 ret nc
 inc hl
 ld (pattern),hl
renderpx:
 ld hl,(ax)
 ld de,(ay)
 call checkxy
 ret c
 jr checkedop
checkedpx:
 ld hl,(ax)
 ld (px),hl
 ld hl,(ay)
 ld (py),hl
checkedop:
 ld a,(operation)
 or a
 ld a,(colour)
 jp z,writepixel
 call readpixel
 ld b,a
 ld a,(operation)
 dec a
 jr z,op_or
 dec a
 jr z,op_xor
 ld a,(colour)
 and b
 jr writeback
op_or:
 ld a,(colour)
 or b
 jr writeback
op_xor:
 ld a,(colour)
 xor b
writeback:
 ; Direct transfer can share MMR4 for both nibbles.
 push af
 ld a,(svc)
 cp 58h
 jr nz,wbready
 ld a,(arraymapped)
 or a
 jr nz,wbready
 pop af
 jp writepixel
wbready:
 pop af
 res 5,h
 jp writeaddress
; colour is in work03.inc
; operation is in work03.inc
; linetype is in work03.inc
; ax is in work03.inc
; ay is in work03.inc
; bx is in work03.inc
; by is in work03.inc
; xmin is in work03.inc
; ymin is in work03.inc
pattern equ 5a7dh
savedstyle: dw 0ffffh
; dx is in work03.inc
; dy is in work03.inc
; incx is in work03.inc
; incy is in work03.inc
; err is in work03.inc