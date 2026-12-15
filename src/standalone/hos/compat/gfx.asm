org 4000h
; C=service, AF/HL as supplied. Private RAM, low stack.
entry:
 jp graphentry
 jp fncentry
graphentry:
 push bc
 push de
 push hl
 push ix
 push iy
 push af
 ld a,i
 di
 jp po,off
 ld a,0fbh
 jr saveiff
off: xor a
saveiff:
 ld (restore),a
 push hl
 pop ix
 ld a,c
 ld hl,services
search:
 cp (hl)
 jr z,found
 inc hl
 inc hl
 inc hl
 ld b,a
 ld a,(hl)
 or a
 ld a,b
 jr nz,search
 pop af
 call bad
 jr done
found:
 cp 51h
 jr nc,dispatch
 ld a,(mask)
 cp 255
 jr nz,dispatch
 pop af
 call bad
 jr done
dispatch:
 inc hl
 ld e,(hl)
 inc hl
 ld d,(hl)
 pop af
 ld hl,done
 push hl
 push de
 ret
done:
 pop iy
 pop ix
 pop hl
 pop de
 pop bc
restore: nop
 ret
bad: ld a,0f2h
 scf
 ret
ok: xor a
 ret
services:
 db 47h
 dw possv
 db 4ah
 dw pattr
 db 55h
 dw symbl
 db 56h
 dw hview
 db 58h
 dw gput
 db 59h
 dw gget
 db 5ah
 dw pense
 db 51h
 dw init
 db 54h
 dw color
 db 5dh
 dw block
 db 45h
 dw clear
 db 52h
 dw view
 db 53h
 dw screen
 db 48h
 dw point
 db 49h
 dw line
 db 4bh
 dw box
 db 4dh
 dw circle
 db 4ch
 dw paint
 db 0
; A=index E=data
twrite:
 out (0f4h),a
 ld a,e
 out (0f5h),a
 ret
gwrite:
 out (0bch),a
 ld a,e
 out (0bdh),a
 ret
block:
 if defined split7
 ld (53feh),a
 endif
 ld e,a
 ld a,10
 call twrite
 jp ok
init:
 ld hl,modes
findmode:
 cp (hl)
 jr z,setup
 ld de,10
 add hl,de
 ld b,a
 ld a,(hl)
 or a
 ld a,b
 jr nz,findmode
 jp bad
setup:
 ld (0cedh),a
 inc hl
 ld de,mode
 ld bc,9
 ldir
 xor a
 ld (page),a
 ld (pagebase),a
 ld e,a
 ld a,18h
 call gwrite
 ld hl,regs
 ld de,(height)
 ld (regs+2),de
 ld (regs+14),de
 ld de,(wrap)
 ld (regs+10),de
 ld a,(mode)
 ld (regs+6),a
 ld b,16
 ld c,8
regloop:
 ld e,(hl)
 ld a,c
 call gwrite
 inc hl
 inc c
 djnz regloop
 ld a,(05f8h)
 and 0feh
 ld e,a
 ld a,(mode)
 bit 3,a
 jr nz,widecolor
 inc e
widecolor:
 ld a,e
 ld (05f8h),a
 xor a
 call twrite
 ld a,7
 call block
 call defaults
 call initviews
 xor a
 ld (penon),a
 ld hl,0
 ld (gx),hl
 ld (gy),hl
 ld a,(mask)
 inc a
 ld (0d02h),a
 dec a
 jp show
modes:
 db 10h,15h,40,15
 dw 200,319,7999
 db 20h,1dh,40,255
 dw 200,319,7999
 db 90h,17h,80,15
 dw 200,639,15999
 db 0d0h,93h,80,15
 dw 400,639,31999
 if defined split7
 db 0c0h,03h,80,3
 dw 400,639,31999
 endif
 db 0
mode: db 15h
stride: db 40
mask: db 15
height: dw 200
maxx: dw 319
wrap: dw 7999
regs: db 0,0,200,0,0,80,0,0,0,0,0,0,0,0,200,0
; OPN port A bit 2
waitopn:
 in a,(0c8h)
 rlca
 jr c,waitopn
 ret
select:
 call waitopn
 ld a,14
 out (0c8h),a
 call waitopn
 in a,(0c9h)
 and 0fbh
 or d
 out (0c9h),a
 jp ok
; Mirror digital palette registers in the IOCS work area.
palettewrite:
 push hl
 push bc
 ld c,a
 ld b,0
 ld hl,0d69h-80h
 add hl,bc
 ld (hl),e
 pop bc
 pop hl
 jp twrite
defaults:
 ld b,16
defloop:
 ld a,b
 dec a
 ld e,a
 or 80h
 call palettewrite
 djnz defloop
digital:
 ld d,4
 jr select
color:
 jr c,defaults
 cp 2
 jp nc,bad
 ld d,a
 ld b,(ix+0)
 ld a,b
 dec a
 cp 16
 jp nc,bad
 push ix
 pop hl
 inc hl
 ld a,d
 or a
 jr nz,rgb
pairs:
 ld a,(hl)
 and 15
 or 80h
 inc hl
 ld e,(hl)
 inc hl
 call palettewrite
 djnz pairs
 jr digital
rgb:
 push bc
 ld a,(hl)
 and 15
 add a,a
 ld b,a
 ld c,0aeh
 inc hl
 ld a,(hl)
 rlca
 rlca
 rlca
 rlca
 inc hl
 or (hl)
 out (c),a
 inc b
 inc hl
 ld a,(hl)
 out (c),a
 inc hl
 pop bc
 djnz rgb
 ld d,0
 jr select
screen:
 cp 255
 jr z,first
 or a
 jr z,drawpage
 cp 1
 jp nz,bad
 ld a,ixl
 cp 2
 jr z,first
 cp 5
 jp nz,bad
 ld a,(mask)
 cp 255
 jr z,show
 ld a,(stride)
 cp 40
 jp nz,bad
 ld a,0f0h
 jr show
first:
 ld a,(mask)
 jr show
show:
 ld (0d5ch),a
 ld e,a
 ld a,18h
 call gwrite
 jp ok
drawpage:
 ld a,ixl
 cp 2
 jp nc,bad
 or a
 jr z,setpage
 ld a,(stride)
 cp 40
 jp nz,bad
 ld a,(mask)
 cp 15
 jp nz,bad
 ld a,1
setpage:
 ld (page),a
 rrca
 rrca
 rrca
 ld (pagebase),a
 jp ok
page: db 0
pagebase: db 0
 include "draw.asm"
 include "fnc.asm"
 include "fan.asm"

 include "extra.asm"
extraend:
