; Clip once and reuse the masks and span width. The existing byte walker
; handles a page change inside a row. Advance from the saved row start.
boxfill:
 ld l,(ix+2)
 ld h,(ix+3)
 ld e,(ix+6)
 ld d,(ix+7)
 call clipends
 jp c,finish
 call spanhead
 ld (firstop+1),a
 ld a,b
 ld (lastop+1),a
 ld a,d
 ld (countop+1),a
 push hl
 ld hl,(boxstop)
 ld de,(py)
 or a
 sbc hl,de
 inc hl
 ex de,hl
 pop hl
boxrow:
 push de
 push hl
firstop: ld a,0
lastop: ld b,0
countop: ld d,0
 call nextbyte
 pop hl
 pop de
 dec de
 ld a,d
 or e
 jp z,finish
 ld a,(stride)
 add a,l
 ld l,a
 jr nc,boxrow
 inc h
 bit 5,h
 jr z,boxrow
 ; Crossing can occur in nextbyte itself. Recompute the logical page.
 push de
 ld hl,(boxstop)
 or a
 sbc hl,de
 inc hl
 ld (py),hl
 call address
 pop de
 jr boxrow
