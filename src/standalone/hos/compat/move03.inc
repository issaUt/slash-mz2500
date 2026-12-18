; Byte-aligned copy. IX is no longer needed after validation. Reverse
; traversal starts on the final pixel, still in the correct source byte.
movebytes:
 ld a,(keep)
 or a
 ret z
 ld a,(mw)
 and 7
 ret nz
 ld hl,(srcx)
 ld a,(dstx)
 xor l
 and 7
 ret nz
 ld a,(stepxy)
 and 80h
 jr z,mforward
 inc l
mforward:
 ld a,l
 and 7
 ret nz
 ld hl,workbase
 ld hl,(mw)
 rept 3
 srl h
 rr l
 endm
 ld (mw),hl
 ld hl,(stepxy)
 add hl,hl
 add hl,hl
 add hl,hl
 ld (mxstep+1),hl
 ld hl,movegroup
 ld (mtransfer+1),hl
patternalu:
 ld a,4
 out (0bch),a
 ld a,15
 out (0bdh),a
 ld a,5
 out (0bch),a
 ld a,15
 out (0bdh),a
 ld a,6
 out (0bch),a
 ld a,255
 out (0bdh),a
 ret
movegroup:
 call address
 ld de,workbase
 call movelatch
 ld a,(mask)
 cp 255
 jr nz,moveout
 call lowerhalf
 call movelatch
moveout:
 ld hl,(tx)
 ld (px),hl
 ld hl,(dsty)
 ld (py),hl
 call address
 ld de,workbase
 call moveplanes
 ld a,(mask)
 cp 255
 ret nz
 call lowerhalf
moveplanes:
 push bc
 ex de,hl
 ld a,80h
 out (0bch),a
 ld bc,04bdh
 otir
 ex de,hl
 pop bc
 ld (hl),255
 ret
movelatch:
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
