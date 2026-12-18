; HROLL uses the byte address of line DE; CF resets to zero.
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

; Priority 0=text first, 1=graphics first. Second byte orders 320 pages.
priority:
 ld a,(inputcy)
 or a
 ld bc,0
 jr nz,applypri
 ld a,(ix+0)
 cp 2
 jp nc,error
 rlca
 rlca
 rlca
 rlca
 ld b,a
 ld a,(ix+1)
 cp 2
 jp nc,error
 ld c,a
applypri:
 ld hl,0d69h
 ld d,80h
priloop:
 ld a,d
 out (0f4h),a
 ld a,(hl)
 and 15
 or b
 ld (hl),a
 out (0f5h),a
 inc hl
 inc d
 ld a,d
 cp 90h
 jr nz,priloop
 ld a,(mode)
 cp 15h
 jp nz,ok
 ld a,0eh
 out (0bch),a
 ld a,15h
 xor c
 out (0bdh),a
 jp ok

; 512 code interpreted as GGG RRR BBB. Use CBLOCK I switches for LSBs.
; C=0 inverse: exact matches first, otherwise minimum differing LSB count.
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
decode:
 ld e,a
 ld a,(53feh)
 ld d,a
 ld hl,0
 ld b,3
channel:
 ld a,d
 and 30h
 jr z,highi
 cp 10h
 jr z,lowi
 cp 20h
 jr z,one
 xor a
 jr gotlow
one:
 ld a,1
 jr gotlow
highi:
 ld a,e
 rlca
 jr isbit
lowi:
 ld a,e
 rrca
 rrca
 rrca
isbit:
 and 1
gotlow:
 ld c,a
 ld a,e
 and 44h
 bit 2,a
 jr z,notmid
 set 1,c
notmid:
 bit 6,a
 jr z,nothigh
 set 2,c
nothigh:
 add hl,hl
 add hl,hl
 add hl,hl
 ld a,l
 or c
 ld l,a
 sla d
 sla d
 ; Advance RGB bits without shifting the original intensity bits.
 ld a,e
 and 88h
 ld c,a
 ld a,e
 add a,a
 and 66h
 or c
 ld e,a
 djnz channel
 ret
