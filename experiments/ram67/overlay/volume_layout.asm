org 6b60h
 ld a,(16489)
 cp 72
 jp z,23819
 ; The minimum reservation covers sectors 0..23, independent of prior media.
 ld a,(1001h)
 ld e,a
 ld d,0
 ld hl,23
 ld a,(17818)
 ld b,a
 or a
 jr z,minready
minloop:
 srl h
 rr l
 djnz minloop
minready:
 inc hl
 or a
 sbc hl,de
 jr c,spanok
 jr nz,bad
spanok:
 ld a,e
 ld (17819),a
 ld hl,(1002h)
 or a
 sbc hl,de
 jr c,bad
 xor a
 ret
bad:
 scf
 ret
