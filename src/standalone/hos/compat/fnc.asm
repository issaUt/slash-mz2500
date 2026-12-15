; 4003h: A=inline FNC, BC=0505h, HL=destination, DE=integer or divisor.
; Five byte format: exponent, sign and 31 fraction bits, big endian.
fncentry:
 push ix
 push iy
 push hl
 push de
 push bc
 push hl
 pop ix
 push de
 pop iy
 ld h,a
 ld a,b
 cp 5
 jr nz,fnerror
 cp c
 jr nz,fnerror
 ld a,h
 cp 2ch
 jr z,flt
 cp 23h
 jr z,divide
fnerror:
 call bad
 jr fnreturn
fnzero:
 xor a
 ld (ix+0),a
 ld (ix+1),a
 ld (ix+2),a
 ld (ix+3),a
 ld (ix+4),a
fnsuccess:
 xor a
fnreturn:
 pop bc
 pop de
 pop hl
 pop iy
 pop ix
 ret
flt:
 ld a,d
 or e
 jr z,fnzero
 ld a,d
 and 80h
 ld c,a
 ex de,hl
 jr z,positive
 ex de,hl
 ld hl,0
 or a
 sbc hl,de
positive:
 ld b,90h
normalize:
 bit 7,h
 jr nz,normalized
 add hl,hl
 dec b
 jr normalize
normalized:
 ld (ix+0),b
 ld a,h
 and 7fh
 or c
 ld (ix+1),a
 ld (ix+2),l
 xor a
 ld (ix+3),a
 ld (ix+4),a
 jr fnsuccess
; Exact inputs with <=16 significant bits, including all FLT0 results.
divide:
 ld a,(iy+0)
 or a
 jr z,fnerror
 ld a,(ix+0)
 or a
 jr z,fnzero
 ld a,(ix+3)
 or (ix+4)
 or (iy+3)
 or (iy+4)
 jp nz,fnerror
 ld a,(ix+1)
 xor (iy+1)
 and 80h
 ld c,a
 ld h,(ix+1)
 set 7,h
 ld l,(ix+2)
 ld d,(iy+1)
 set 7,d
 ld e,(iy+2)
 ld a,(ix+0)
 sub (iy+0)
 add a,81h
 push af
 or a
 sbc hl,de
 jr nc,quotient
 add hl,de
 pop af
 dec a
 push af
 add hl,hl
 or a
 sbc hl,de
quotient:
 pop af
 ld (ix+0),a
 xor a
 ld (ix+1),a
 ld (ix+2),a
 ld (ix+3),a
 ld (ix+4),a
 ld b,31
divloop:
 add hl,hl
 jr c,overflowbit
 sbc hl,de
 jr nc,onebit
 add hl,de
 or a
 jr shiftbit
overflowbit:
 or a
 sbc hl,de
onebit:
 scf
shiftbit:
 rl (ix+4)
 rl (ix+3)
 rl (ix+2)
 rl (ix+1)
 djnz divloop
 add hl,hl
 jr c,roundup
 sbc hl,de
 jr c,signedresult
roundup:
 inc (ix+4)
 jr nz,signedresult
 inc (ix+3)
 jr nz,signedresult
 inc (ix+2)
 jr nz,signedresult
 inc (ix+1)
signedresult:
 ld a,(ix+1)
 or c
 ld (ix+1),a
 jp fnsuccess
