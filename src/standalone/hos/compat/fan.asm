; Mode 3: two radii and arc. Angle step 1/128 radian, unit aspect.
fan:
 ld a,(ix+19)
 cp 81h
 jp nz,bad
 ld a,(ix+20)
 or (ix+21)
 or (ix+22)
 or (ix+23)
 or (ix+7)
 jp nz,bad
 ld a,(ix+6)
 cp 128
 jp nc,bad
 ld (radius),a
 push ix
 pop hl
 ld de,9
 add hl,de
 push hl
 call angle
 pop de
 jp c,bad
 ld (theta),hl
 ex de,hl
 ld de,5
 add hl,de
 call angle
 jp c,bad
 ld (lastangle),hl
 ld de,(theta)
 or a
 sbc hl,de
 jp c,bad
 call start
 ld hl,(px)
 ld (cx),hl
 ld hl,(py)
 ld (cy),hl
 ld ix,target-6
arcstep:
 ld hl,(theta)
 call sine
 ld hl,(cy)
 or a
 sbc hl,de
 ld (target+2),hl
 ld hl,(theta)
 ld de,201
 add hl,de
 call sine
 ld hl,(cx)
 add hl,de
 ld (target),hl
 call segment
 ; The horizontal span fast path leaves px at the clipped left edge.
 ld hl,(target)
 ld (px),hl
 ld hl,(target+2)
 ld (py),hl
 ld hl,(theta)
 ld de,(lastangle)
 or a
 sbc hl,de
 jr z,closefan
 ld hl,(theta)
 inc hl
 ld (theta),hl
 jr arcstep
closefan:
 ld hl,(cx)
 ld (target),hl
 ld hl,(cy)
 ld (target+2),hl
 call segment
 jp finish
angle:
 ld a,(hl)
 cp 84h
 jr nc,invalidangle
 cp 79h
 jr nc,nonzero
 ld hl,0
 or a
 ret
nonzero:
 ld b,a
 ld a,89h
 sub b
 ld b,a
 inc hl
 bit 7,(hl)
 jr nz,invalidangle
 ld a,(hl)
 or 80h
 inc hl
 ld l,(hl)
 ld h,a
angleshift:
 srl h
 rr l
 djnz angleshift
 jr nc,checkangle
 inc hl
checkangle:
 ld de,805
 or a
 sbc hl,de
 jr nc,invalidangle
 add hl,de
 or a
 ret
invalidangle:
 scf
 ret
sine:
 call foldangle
lookup:
 ld de,sines
 add hl,de
 ld e,(hl)
 ld d,0
 ld a,(radius)
 ld hl,128
 call mul8
 ld e,h
 ld d,0
signedde:
 bit 1,b
 ret z
 ld hl,0
 or a
 sbc hl,de
 ex de,hl
 ret
 if defined split7
; cx is defined in work02.inc
; cy is defined in work02.inc
; theta is defined in work02.inc
; lastangle is defined in work02.inc
; radius is defined in work02.inc
; target is defined in work02.inc
 else
cx: dw 0
cy: dw 0
theta: dw 0
lastangle: dw 0
radius: db 0
target: dw 0,0
 endif
sines:
 db 0,2,4,6,8,10,12,14,16,18,20,22,24,26,28,30
 db 32,34,36,38,40,42,44,46,48,50,52,54,56,58,59,61
 db 63,65,67,69,71,73,75,77,79,81,83,84,86,88,90,92
 db 94,96,98,99,101,103,105,107,108,110,112,114,116,117,119,121
 db 123,125,126,128,130,131,133,135,137,138,140,142,143,145,147,148
 db 150,151,153,155,156,158,159,161,163,164,166,167,169,170,172,173
 db 175,176,177,179,180,182,183,185,186,187,189,190,191,193,194,195
 db 197,198,199,200,202,203,204,205,206,208,209,210,211,212,213,214
 db 215,217,218,219,220,221,222,223,224,225,226,227,227,228,229,230
 db 231,232,233,234,234,235,236,237,237,238,239,240,240,241,242,242
 db 243,244,244,245,245,246,246,247,248,248,249,249,249,250,250,251
 db 251,252,252,252,253,253,253,253,254,254,254,254,255,255,255,255
 db 255,255,255,255,255,255,255,255,255,255

foldangle:
 ld b,0
 ld de,201
quadrant:
 or a
 sbc hl,de
 jr c,fold
 inc b
 jr quadrant
fold:
 add hl,de
 bit 0,b
 jr z,foldret
 ex de,hl
 or a
 sbc hl,de
foldret: ret
mul8:
 ld c,8
multiply:
 rrca
 jr nc,skipadd
 add hl,de
skipadd:
 sla e
 rl d
 dec c
 jr nz,multiply
 ret
