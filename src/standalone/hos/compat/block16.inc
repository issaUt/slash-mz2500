 include "fast8.inc"
f8go:
 ex de,hl
 ld a,6
 out (0bch),a
 ld a,255
 out (0bdh),a
f16row:
 push de
 call address
 pop de
 ld a,(groups8)
 ld b,a
 ld a,(trwrite)
 or a
 jr nz,f16put
f16get:
 ld a,(hl)
 ld (de),a
 inc de
 in a,(0bdh)
 ld (de),a
 inc de
 in a,(0beh)
 ld (de),a
 inc de
 in a,(0bfh)
 ld (de),a
 inc de
 inc hl
 djnz f16get
 jr f16next
f16put:
 ex de,hl
 ld a,80h
 out (0bch),a
 rept 4
 ld a,(hl)
 out (0bdh),a
 inc hl
 endm
 ex de,hl
 ld (hl),255
 inc hl
 djnz f16put
f16next:
 ld hl,(py)
 inc hl
 ld (py),hl
 ld hl,(trheight)
 dec hl
 ld (trheight),hl
 ld a,h
 or l
 jr nz,f16row
 ld a,5
 ld e,4fh
 call gwrite
 jp trend
