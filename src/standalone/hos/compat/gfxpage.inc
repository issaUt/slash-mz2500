; i53 display-page selectors. The low three bits are independent:
; bit0 changes graphics priority, bits1/2 enable the two 320x200 fields.
; This routine runs with 02 at 4000 and 03 at 6000 through joinentry.
pagecontrol:
 cp 255
 jr z,pagereset
 or a
 jr z,pagedraw
 cp 1
 jp nz,pagebad
pagevisible:
 ld a,ixl
 ld (0d5bh),a
 ld b,a
 ld a,(mode)
 and 7fh
 ld c,a
 and 0fh
 cp 3
 jr z,pageok
 ld a,c
 bit 0,b
 jr z,pagepriority
 or 80h
pagepriority:
 ld (mode),a
 ld (0ceeh),a
 ld e,a
 ld a,14
 call pageout
 ld a,c
 and 0feh
 cp 14h
 jr nz,pageok
 xor a
 bit 1,b
 jr z,pagelow
 ld a,(0d5dh)
 and 15
pagelow:
 ld d,a
 xor a
 bit 2,b
 jr z,pagehigh
 ld a,(0d5eh)
 and 15
 rlca
 rlca
 rlca
 rlca
pagehigh:
 or d
 ld e,a
 ld a,18h
 jp pageout
pageok:
 or a
 ret
pagedraw:
 ; Keep the existing supported drawing-page geometry unchanged.
 call drawpage
 ret c
 ld a,ixl
 ld (0d5ah),a
 ret
pagereset:
 xor a
 ld (page),a
 ld (pagebase),a
 ld (0d5ah),a
 ld (0d5bh),a
 ld a,(mask)
 ld (0d5ch),a
 ld (0d5dh),a
 ld (0d5eh),a
 ld a,(0cedh)
 cp 10h
 ld ix,0
 jr nz,pageresetshow
 ld ix,2
pageresetshow:
 call pagevisible
 ld a,(mask)
 or a
 ret
pageout:
 out (0bch),a
 ld a,e
 out (0bdh),a
 or a
 ret

pagebad:
 ld a,0f2h
 scf
 ret
