; Fast path for opaque 8-row PATTR (split07). Keep identical bit order,
; foreground work, end position and ALU colour. Edges use the scalar path.
pattr8:
 ld a,(grows)
 cp 8
 jp nz,raster
 ; Avoid switching out VRAM for each character when both the parameter
 ; and data are outside the C000h..DFFFh window (ALGO: 0CC0h/0B10h).
 push ix
 pop hl
 call ptwindow
 ld a,(ix+6)
 or a
 jp z,raster
 call inside
 jp c,raster
 ld hl,(right)
 ld de,(px)
 or a
 sbc hl,de
 ld de,7
 sbc hl,de
 jp c,raster
 ld hl,(bottom)
 ld de,(py)
 or a
 sbc hl,de
 ld de,7
 sbc hl,de
 jp c,raster
 ld a,(ix+2)
 ld (ptbg),a
 ld hl,(source)
 call ptwindow
 ld de,ptbits
 ld bc,8
 ldir
 ld (source),hl
 call address
 ; HL = first byte, C = logical page, E = 1 << (X mod 8)
 ld a,e
 dec a
 cpl
 ld (ptmask),a
 ld a,(stride)
 ld e,a
 ld d,0
 ld iy,ptbits
 ld b,8
 ld a,4
 out (0bch),a
ptrow:
 push bc
 ld a,(iy+0)
 inc iy
 ; Pattern MSB left -> graphics LSB left.
 ld c,a
 rept 7
 rra
 rl c
 endm
 rra
 ld a,c
 rla
 ld c,a
 ld a,(px)
 and 7
 jr nz,ptshift
 ld a,(ptbg)
 out (0bdh),a
 ld a,c
 cpl
 ld (hl),a
 ld a,(ink)
 out (0bdh),a
 ld (hl),c
 jr ptadvance
ptshift:
 ld b,a
ptrot:
 rlc c
 djnz ptrot
 ld a,(ptmask)
 call ptpart
 inc hl
 bit 5,h
 jr nz,ptcross
 ld a,(ptmask)
 cpl
 call ptpart
 dec hl
 jr ptadvance
ptcross:
 ld a,c
 ld (ptrotated),a
 pop bc
 push bc
 push hl
 call ptbank
 ; C was the rotated pattern and is now the page; recover from scratch.
 ld a,(ptrotated)
 ld c,a
 ld a,(ptmask)
 cpl
 call ptpart
 pop hl
 dec hl
 pop bc
 push bc
 call selectpage
ptadvance:
 pop bc
 djnz ptnext
 ld a,(iy-1)
 and 1
 jr nz,ptend
 ld a,(ptbg)
 out (0bdh),a
ptend:
 ld hl,(px)
 ld de,8
 add hl,de
 ld (gx),hl
 ret
ptnext:
 add hl,de
 call ptbank
 jp ptrow
ptbank:
 bit 5,h
 ret z
 ld h,0c0h
 inc c
 jp selectpage
ptwindow:
 ld a,h
 cp 0e0h
 ret nc
 cp 0c0h
 jp nc,originalpage
 cp 0bfh
 ret c
 ld a,l
 cp 0f9h
 jp nc,originalpage
 ret
ptpart:
 ld b,a
 ld a,(ptbg)
 out (0bdh),a
 ld a,c
 cpl
 and b
 ld (hl),a
 ld a,(ink)
 out (0bdh),a
 ld a,c
 and b
 ld (hl),a
 ret
 if defined split7
ptbg equ gtemp+78
ptmask equ gtemp+79
ptrotated equ gtemp+80
ptbits equ gtemp+81
 else
ptbg: db 0
ptmask: db 0
ptrotated: db 0
ptbits: defs 8,0
 endif
