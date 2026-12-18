; Inclusive, already clipped solid row, HL=left DE=right. Both PAINT
; and BOX have checked the coordinates before entering this loop.
solidrow:
 ld (px),hl
 ld hl,(ay)
 ld (py),hl
 ld a,e
 and 7
 ld b,a
 inc b
 ld a,255
rowendbits:
 add a,a
 djnz rowendbits
 cpl
 ld (lastmask),a
 ld hl,(px)
 ld a,l
 and 0f8h
 ld l,a
 ex de,hl
 or a
 sbc hl,de
 rept 5
 add hl,hl
 endm
 ld a,h
 ld (rowbytes),a
 call address
 ld a,e
 neg
 ld e,a
 ld a,(rowbytes)
 ld b,a
 or a
 jr z,solidend
solidmiddle:
 ld a,(colour)
 call maskwrite
 inc hl
 bit 5,h
 jr z,solidmore
 ld h,80h
 inc c
 call selectpage
solidmore:
 ld e,255
 djnz solidmiddle
solidend:
 ld a,(lastmask)
 and e
 ld e,a
 ld a,(colour)
 jp maskwrite
lastmask equ trhalf
rowbytes equ trbyte

; Preserve the upper VRAM address while writing both nibbles.
maskwrite:
 push hl
 call writeaddress
 pop hl
 ret

; Return C if this pattern row needs scalar clipping or logical operations.
ptfast:
 ld a,(ptmode)
 or a
 jr z,ptopaque
 cp 4
 scf
 ret nz
ptopaque:
 push bc
 ld hl,(ax)
 ld de,(ay)
 call checkxy
 jr c,ptslow
 ld hl,(right)
 ld de,(ax)
 or a
 sbc hl,de
 ld de,7
 or a
 sbc hl,de
 jr c,ptslow
 call address
 ld a,e
 neg
 ld (lastmask),a
 pop de
 ; E = source byte. Reverse while shifting the MSB into bit zero.
 rept 8
 srl e
 rla
 endm
 ld d,a
 ld a,(ax)
 and 7
 jr z,ptaligned
 ld b,a
ptrotate:
 rlc d
 djnz ptrotate
 ld a,(lastmask)
 call ptpart03
 inc hl
 bit 5,h
 jr z,ptsecond
 ld h,80h
 inc c
 call selectpage
ptsecond:
 ld a,(lastmask)
 cpl
 jr ptlast
ptaligned:
 ld a,255
ptlast:
 call ptpart03
 ld hl,(ax)
 ld de,8
 add hl,de
 ld (ax),hl
 or a
 ret
ptslow:
 pop bc
 scf
 ret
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
