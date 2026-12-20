; Fast path for byte-aligned whole groups. The last header byte already
; selected and validated the array page. Reject a page change or VRAM wrap.
 if not defined native03
groups8: db 0
 endif
fast8:
 if defined native03
 ld a,(mask)
 cp 255
 jp nz,f8slow
 ld a,(trwrite)
 or a
 jr z,f8mode
 ld a,(ix+13)
 or a
 jp nz,f8slow
 ld a,(trsrcbit)
 or a
 jp nz,f8slow
f8mode:
 else
 ld a,(trhalf)
 or a
 jp nz,f8slow
 endif
 if defined native03
 ld a,(arraymapped)
 else
 ld hl,(trbase)
 ld a,h
 or l
 endif
 or a
 jp z,f8slow
 ld hl,(trwidth)
 ld a,(px)
 or l
 and 7
 jp nz,f8slow
 rept 3
 srl h
 rr l
 endm
 ld a,l
 ld (groups8),a
 ld e,l
 ld d,0
 if defined native03
 sla e
 rl d
 endif
 sla e
 rl d
 sla e
 rl d
 ld hl,(trptr)
 ld a,h
 and 31
 ld h,a
 or l
 jp z,f8slow
 ld bc,(trheight)
f8size:
 add hl,de
 dec bc
 ld a,b
 or c
 jr nz,f8size
 ld de,2001h
 sbc hl,de
 jp nc,f8slow
 call address
 ld a,h
 and 31
 ld h,a
 ld a,(groups8)
 ld e,a
 ld d,0
 add hl,de
 ld a,(stride)
 ld e,a
 ld bc,(trheight)
f8range:
 dec bc
 ld a,b
 or c
 jr z,f8rangeend
 add hl,de
 jr f8range
f8rangeend:
 ld de,2001h
 or a
 sbc hl,de
 jp nc,f8slow
 ld hl,(trptr)
 ld a,h
 and 31
 if defined native03
 or 0c0h
 else
 or 0a0h
 endif
 ld h,a
