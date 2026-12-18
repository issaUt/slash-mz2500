; 03 routines assembled at physical 02 addresses. The linker uses these
; five holes directly. If their sizes change, repack before rebuilding.

 org baseend
; HROLL uses the byte address of line DE. CF resets to zero.
scroll:
 ld hl,0
 ld a,(inputcy)
 or a
 jr nz,scrollset
 ld hl,(height)
 ld de,(inputde)
 or a
 sbc hl,de
 jp c,error
 jp z,error
 ex de,hl
 call rowoffset
scrollset:
 ld a,90h
 out (0bch),a
 ld a,l
 out (0bdh),a
 ld a,h
 out (0bdh),a
 jp ok

; Tiled BOX
boxpattern:
 ld l,(ix+11)
 ld h,(ix+12)
 ld a,(ix+13)
 call loadtile
 jp fillbox
 if $ != 53f0h
 .error Incorrect packed section size
 endif

 org pool02end
 include "move03.inc"
tilepixel:
 ld hl,(rowptr)
 ld a,(ax)
 and 7
 inc a
 ld b,a
 ld a,1
tileshift:
 rrca
 djnz tileshift
 ld e,a
 call fourbits
 ld c,a
 ld a,(planes)
 cp 8
 ld a,c
 jr nz,tiledone
 rlca
 rlca
 rlca
 rlca
 ld c,a
 call fourbits
 or c
tiledone:
 ld (colour),a
 ret
initread:
 ld a,7
 out (0bch),a
 xor a
 out (0bdh),a
 ret

 if $ != 5900h
 .error Incorrect packed section size
 endif

 org 5b20h
; COCNV. C=0 searches for an exact or nearest match.
convert:
 ld a,(inputbc)
 or a
 jr z,encode
 cp 1
 jp nz,error
 ld a,(inputa)
 call decode
 ld (inputde),hl
 ld a,(inputa)
 or a
 jp finish
encode:
 ld de,(inputde)
 ld a,d
 cp 2
 jp nc,error
 ld a,4
 ld (best),a
 xor a
candidate:
 push af
 call decode
 ld de,(inputde)
 ld a,l
 xor e
 ld e,a
 and 0b6h
 jr nz,reject
 ld a,h
 xor d
 jr nz,reject
 ld b,0
 ld a,e
 bit 0,a
 jr z,redbit
 inc b
redbit:
 bit 3,a
 jr z,greenbit
 inc b
greenbit:
 bit 6,a
 jr z,score
 inc b
score:
 ld a,(best)
 cp b
 jr c,reject
 jr z,reject
 ld a,b
 ld (best),a
 pop af
 ld (code),a
 push af
 ld a,b
 or a
 jr z,exact
reject:
 pop af
 inc a
 jr nz,candidate
 ld a,(code)
 or a
 jp finish
exact:
 pop af
 or a
 jp finish
; best is in work03.inc
; code is in work03.inc
address:
 ld hl,(py)
 call rowoffset
 ld de,(px)
 ld a,e
 and 7
 ld b,a
 inc b
 ld a,80h
rotate:
 rlca
 djnz rotate
 ld c,a
 rept 2
 srl d
 rr e
 endm
 srl e
 add hl,de
 ld a,(pagebase)
 add a,h
 ld h,a
 and 60h
 rlca
 rlca
 rlca
 or 30h
 ld e,c
 ld c,a
 ld a,h
 and 1fh
 or 80h
 ld h,a
selectpage:
 ld a,(mapped)
 cp c
 ret z
 ld a,c
 jp bank
readpixel:
 call address
 call sharednibble
 ld b,a
 ld a,(mask)
 cp 255
 ld a,b
 ret nz
 rlca
 rlca
 rlca
 rlca
 ld b,a
 call lowerhalf
 call sharednibble
 or b
 ret
fourbits:
 ld d,0
 ld b,4
plane:
 ld a,(hl)
 and e
 neg
 rr d
 inc hl
 djnz plane
 ld a,d
 rrca
 rrca
 rrca
 rrca
 ret

 if $ != 5c00h
 .error Incorrect packed section size
 endif

 org bridgeend
ptpart03:
 ld b,a
 ld a,(ptmode)
 or a
 jr nz,ptforeground
 ld a,d
 cpl
 and b
 ld e,a
 ld a,(ptbg)
 call maskwrite
ptforeground:
 ld a,d
 and b
 ld e,a
 ld a,(ptfg)
 jp maskwrite
tilerow:
 ld hl,(ay)
 ld a,(planes)
 cp 8
 jr nz,four
 add hl,hl
four:
 add hl,hl
 add hl,hl
 ld a,(tilelen)
 ld e,a
 ld d,0
rowmod:
 or a
 sbc hl,de
 jr nc,rowmod
 add hl,de
 ld a,workbase/256
 ld h,a
 ld (rowptr),hl
 ret
 if $ != 5e00h
 .error Incorrect packed section size
 endif

 org auxend
lowerhalf:
 ld a,(paired)
 or a
 jr nz,lowready
 ld a,(svc)
 and 0feh
 cp 58h
 jr nz,newpair
 ld a,(arraymapped)
 or a
 jr z,lowshared
newpair:
 ld a,5
 out (0b4h),a
 in a,(0b5h)
 ld (old5),a
 ld a,5
 out (0b4h),a
 ld a,c
 inc a
 out (0b5h),a
 ld (paired),a
lowready:
 set 5,h
 ret
lowshared:
 inc c
 jp selectpage
 include "rows03.inc"
 if $ != 6000h
 .error Incorrect packed section size
 endif
