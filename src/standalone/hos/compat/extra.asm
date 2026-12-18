; Independent additions. 47h carry reads through saved HL/DE in graphentry.
; ALGO writes the current position directly to the IOCS work area.
gx equ 0d03h
gy equ 0d05h
 ; Service addresses are supplied by the entry table.
possv:
 jr c,posread
 push ix
 pop hl
 ld de,gx
 ld bc,4
 ldir
 xor a
 ret
posread:
 ld hl,6
 add hl,sp
 ld de,(gy)
 ld (hl),e
 inc hl
 ld (hl),d
 inc hl
 ld de,(gx)
 ld (hl),e
 inc hl
 ld (hl),d
 xor a
 ret

; 56h uses the same inclusive format without the four-byte VIEW prefix.
hview:
 ld hl,screenwork
 jr c,hwset
 call validateview
 jp c,bad
hwset:
 ld de,hwork
 call copyrect
 ld hl,(hwork+2)
 ld a,8
 call hw16
 ld hl,(hwork+6)
 inc hl
 ld a,10
 call hw16
 ld hl,(hwork)
 call hwunit
 ld a,12
 call gwrite
 ld hl,(hwork+4)
 call hwunit
 inc e
 ld a,13
 call gwrite
 xor a
 ret
hw16:
 push af
 ld e,l
 call gwrite
 pop af
 ld e,h
 inc a
 jp gwrite
hwunit:
 ld a,(stride)
 cp 40
 jr z,hwhalf
 srl h
 rr l
hwhalf:
 srl h
 rr l
 srl h
 rr l
 ld e,l
 ret

penon: db 0
 if defined split7
; penbits is defined in work02.inc
 else
penbits: defs 8,0
 endif
pense:
 ld (penon),a
 or a
 jp z,ok
 push ix
 pop hl
 ld de,penbits
 ld bc,8
 ldir
 xor a
 ret
penpoint:
 ld a,(xorink)
 or a
 jp nz,plot
 ld a,(penon)
 or a
 jp z,plot
 ld hl,(py)
 push hl
 ld hl,penbits
 ld (source),hl
 ld a,8
 ld (grows),a
 ld a,2
 call gsetup
 call raster
 pop hl
 ld (py),hl
 ret

 if defined split7
; source is defined in work02.inc
; grows is defined in work02.inc
; remain is defined in work02.inc
; kind is defined in work02.inc
; yscale is defined in work02.inc
; xscale is defined in work02.inc
; gangle is defined in work02.inc
 else
source: dw 0
grows: db 0
remain: db 0
kind: db 0
yscale: db 1
xscale: db 1
gangle: db 0
 endif
gsetup:
 ld (kind),a
 xor a
 ld (gangle),a
 inc a
 ld (yscale),a
 ld (xscale),a
 ret
pattr:
 xor a
 call gsetup
 ld a,(ix+7)
 or a
 jp z,bad
 ld (grows),a
 ld l,(ix+4)
 ld h,(ix+5)
 ld (source),hl
 ld a,(ix+3)
 ld b,0
ptcount:
 or a
 jr z,ptready
 sub (ix+7)
 jp c,bad
 inc b
 jr ptcount
ptready:
 ld a,b
 jr textstart
symbl:
 ld a,1
 call gsetup
 ld a,(ix+7)
 and 3
 ld (gangle),a
 ld a,(ix+5)
 or a
 jp z,bad
 ld (yscale),a
 ld a,(ix+6)
 or a
 jp z,bad
 ld (xscale),a
 ld a,(ix+8)
 and 1
 inc a
 add a,a
 add a,a
 add a,a
 ld (grows),a
 ld l,(ix+3)
 ld h,(ix+4)
 ld (source),hl
 ld a,(ix+2)
textstart:
 or a
 jp z,ok
 ld (remain),a
 ld a,(mask)
 cp 255
 jp z,bad
 ld a,(ix+0)
 ld (0cfdh),a ; IOCS foreground work byte
 ld (ink),a
 ld a,(kind)
 dec a
 jr nz,textmap
 ld a,(ix+1)
 cp 2
 jr nz,textmap
 ld a,(ink)
 ld (xorink),a
textmap:
 call map
nextglyph:
 ld hl,(gx)
 ld (px),hl
 ld hl,(gy)
 ld (py),hl
 ld a,(kind)
 or a
 if defined split7
 jr nz,ptfont
 call pattr8
 jr ptcomplete
ptfont:
 call fontaddr
 call glyph02
ptcomplete:
 else
 call nz,fontaddr
 call raster
 endif
 ld a,(remain)
 dec a
 ld (remain),a
 jr nz,nextglyph
 ld a,(kind)
 or a
 jr z,textdone
 xor a
 out (0cfh),a
textdone:
 jp finish

; 39h ROM window, ANK base C000h, slot 32 bytes.
fontaddr:
 call originalpage
 ld hl,(source)
 ld a,(hl)
 inc hl
 ld (source),hl
 ld l,a
 ld h,0
 ld b,5
fontshift:
 add hl,hl
 djnz fontshift
 ld a,h
 rrca
 rrca
 rrca
 and 3
 or 8ch
 out (0cfh),a
 ld a,h
 and 7
 or 0c0h
 ld h,a
 ld a,(grows)
 cp 8
 jr nz,fontlong
 set 4,l
fontlong:
 ld (fontptr),hl
 ret
 if defined split7
; fontptr is defined in work02.inc
 else
fontptr: dw 0
 endif
originalpage:
 ld a,(oldbank)
 ld c,a
 jp selectpage
rowbits:
 ld a,(kind)
 cp 1
 jr z,fontrow
 call originalpage
 ld hl,(source)
 ld a,(hl)
 inc hl
 ld (source),hl
 ret
fontrow:
 ld c,39h
 call selectpage
 ld hl,(fontptr)
 ld a,(hl)
 inc hl
 ld (fontptr),hl
 ret
raster:
 ld a,1
 ld (firstscan),a
 ld a,(grows)
 ld b,a
rowloop:
 push bc
 call rowbits
 ld c,a
 ld a,(yscale)
 ld b,a
repeatrow:
 push bc
 ld hl,(px)
 push hl
 ld hl,(py)
 push hl
 ld b,8
bitloop:
 rlc c
 ld e,(ix+0)
 jr c,visiblebit
 ld a,(kind)
 or a
 jr nz,blankbit
 ld e,(ix+2)
visiblebit:
 ld a,4
 call gwrite
 scf
 jr drawbit
blankbit:
 or a
drawbit:
 push bc
 ld a,(xscale)
 ld b,a
repeatbit:
 push af
 push bc
 call c,plot
 ld a,(gangle)
 call moveone
 pop bc
 pop af
 djnz repeatbit
 pop bc
 djnz bitloop
 ld a,(kind)
 cp 2
 jr z,noadvance
 ; save end of first scanline only
 ld hl,firstscan
 bit 0,(hl)
 jr z,noadvance
 res 0,(hl)
 ld hl,(px)
 ld (gx),hl
 ld hl,(py)
 ld (gy),hl
noadvance:
 pop hl
 ld (py),hl
 pop hl
 ld (px),hl
 ld a,(kind)
 or a
 jr nz,downrow
 ld a,(ix+6)
 or a
 jr nz,downrow
 ld a,3
 jr stepdown
downrow:
 ld a,(gangle)
 inc a
stepdown:
 call moveone
 pop bc
 djnz repeatrow
 pop bc
 dec b
 jp nz,rowloop
 ret
moveone:
 ld hl,px
 bit 0,a
 jr z,movex
 ld hl,py
movex:
 ld e,(hl)
 inc hl
 ld d,(hl)
 inc de
 bit 1,a
 jr z,moveok
 dec de
 dec de
moveok:
 ld (hl),d
 dec hl
 ld (hl),e
 ret
 if defined split7
; firstscan is defined in work02.inc
 else
firstscan: db 0
 endif
 include "transfer.asm"
 if defined split7
 include "pattr8.asm"
 endif
