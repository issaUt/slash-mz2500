 include "fast8.inc"
; Aligned mapped transfers, one array page. Each group is four
; upper plane bytes followed by four lower plane bytes.
f8go:
 push hl
 call address
 call lowerhalf
 ld a,(trwrite)
 or a
 call nz,patternalu
 pop de
f256row:
 push de
 call address
 pop de
 ld a,(trbyte)
 ld b,a
f256loop:
 ld a,(trwrite)
 or a
 jr nz,f256put
 call getfour
 set 5,h
 call getfour
 jr f256step
f256put:
 call putfour
 set 5,h
 call putfour
f256step:
 res 5,h
 inc hl
 djnz f256loop
 ld hl,(py)
 inc hl
 ld (py),hl
 ld hl,(trheight)
 dec hl
 ld (trheight),hl
 ld a,h
 or l
 jr nz,f256row
 call initwrite
 jp ok
getfour:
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
 ret
putfour:
 ld a,80h
 out (0bch),a
 rept 4
 ld a,(de)
 out (0bdh),a
 inc de
 endm
 ld (hl),255
 ret
; General GET. Read both nibbles before accessing caller memory
; because direct destinations can temporarily remap MMR4.
rawput:
 call patternalu
rawrow:
 ld l,(ix+9)
 ld h,(ix+10)
 ld (px),hl
 ld a,(trbyte)
 ld b,a
rawgroup:
 push bc
 ld a,(trwrite)
 or a
 jr z,rawget
 call trloadraw
 call address
 push iy
 pop de
 call putfour
 call lowerhalf
 call putfour
 jr rawnext
rawget:
 call address
 push iy
 pop de
 call getfour
 call lowerhalf
 call getfour
 push iy
 pop hl
 ld b,8
rawsave:
 ld a,(hl)
 call trstore
 inc hl
 djnz rawsave
rawnext:
 ld hl,(px)
 ld de,8
 add hl,de
 ld (px),hl
 pop bc
 djnz rawgroup
 ld hl,(py)
 inc hl
 ld (py),hl
 ld hl,(trheight)
 dec hl
 ld (trheight),hl
 ld a,h
 or l
 jr nz,rawrow
 call initwrite
 jp ok
