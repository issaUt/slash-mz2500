; Unrotated one-bit glyphs. Copy the ROM rows while the font window is
; selected, then touch at most two VRAM bytes per output scanline.
glyph02:
 ld a,(kind)
 dec a
 jp nz,raster
 ld a,(xscale)
 dec a
 jp nz,raster
 ld a,(gangle)
 or a
 jp nz,raster
 call inside
 jp c,raster
 ld hl,(right)
 ld de,(px)
 or a
 sbc hl,de
 ld de,7
 sbc hl,de
 jp c,raster
 ld a,(grows)
 ld b,a
 ld a,(yscale)
 ld e,a
 ld d,0
 ld hl,(py)
glyphbound:
 add hl,de
 djnz glyphbound
 dec hl
 ex de,hl
 ld hl,(bottom)
 or a
 sbc hl,de
 jp c,raster
 ld c,39h
 call selectpage
 ld hl,(fontptr)
 ld de,ptbits
 ld a,(grows)
 ld c,a
 ld b,0
 ldir
 ld iy,ptbits
 ld hl,(px)
 ld de,8
 add hl,de
 ld (gx),hl
 ld a,(grows)
 ld b,a
glyphrow:
 push bc
 ld c,(iy+0)
 inc iy
 rept 8
 srl c
 rla
 endm
 ld (ptrotated),a
 ld a,(yscale)
 ld b,a
glyphrepeat:
 push bc
 call address
 ld a,e
 neg
 ld (ptmask),a
 ld a,(ptrotated)
 ld d,a
 ld a,(px)
 and 7
 jr z,glyphsingle
 ld b,a
glyphshift:
 rlc d
 djnz glyphshift
 push hl
 push bc
 push de
 ld a,(ptmask)
 and d
 call glyphput
 pop de
 pop bc
 pop hl
 inc hl
 bit 5,h
 jr z,glyphsecond
 ld h,0c0h
 inc c
 call selectbank
glyphsecond:
 ld a,(ptmask)
 cpl
 and d
 jr glyphlast
glyphsingle:
 ld a,d
glyphlast:
 call glyphput
 ld hl,(py)
 inc hl
 ld (py),hl
 pop bc
 djnz glyphrepeat
 pop bc
 djnz glyphrow
 ret
glyphput:
 or a
 ret z
 ld e,a
 ld a,(xorink)
 or a
 jp nz,xormask
 ld (hl),e
 ret
