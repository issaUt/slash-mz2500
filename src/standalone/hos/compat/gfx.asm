 include "iocswork.inc"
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
 ; Indexed dispatch. Unassigned services share the original error exit.
 ld a,c
 sub 45h
 cp 19h
 jr nc,invalid
 cp 0ch
 jr nc,dispatch
 ld a,(mask)
 inc a
 jr z,invalid
dispatch:
 ld b,0
 ld hl,services-2*45h
 add hl,bc
 add hl,bc
 ld e,(hl)
 inc hl
 ld d,(hl)
 pop af
 ld hl,done
 push hl
 push de
 ret
invalid:
 pop af
 call bad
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
 dw clear,bad,possv,point,line,pattr,box,paint
 dw circle,bad,bad,bad,init,view,screen,color
 dw symbl,hview,bad,gput,gget,pense,bad,bad,block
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
 ld hl,0d56h
 ld e,a
 ld a,(hl)
 and 80h
 or e
 ld (hl),a
 ld a,10
 call twrite
 xor a
 ret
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
 jr bad
setup:
 ld (0cedh),a
 inc hl
 ld de,mode
 ld bc,9
 ldir
 xor a
 ld (xorink),a
 ld (page),a
 ld (pagebase),a
 ld e,a
 ld a,18h
 call gwrite
 ld hl,(height)
 ld (regs+2),hl
 ld (regs+14),hl
 ld hl,(wrap)
 ld (regs+10),hl
 ld hl,regs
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
 call rgbdefaults
 call digital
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
; mode: persistent private state
; stride: persistent private state
; mask: persistent private state
; height: persistent private state
; maxx: persistent private state
; wrap: persistent private state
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
 xor a
 ret
; 0D56h bit 7 selects the analog palette. YM port A bit 2 is inverted.
digital:
 ld hl,0d56h
 res 7,(hl)
 ld d,4
 jr select
color:
 jr nc,change
 or a
 jr nz,rgbdefaults
defaults:
 ld hl,0d69h
 xor a
defloop:
 ld (hl),a
 inc hl
 inc a
 cp 16
 jr nz,defloop
 jr digout
change:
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
 ld d,0dh
pairs:
 ld a,(hl)
 and 15
 add a,69h
 ld e,a
 inc hl
 ld a,(hl)
 ld (de),a
 inc hl
 djnz pairs
 call digout
 jr digital
digout:
 ld hl,0d69h
 ld b,16
digloop:
 ld a,l
 add a,17h
 ld e,(hl)
 call twrite
 inc hl
 djnz digloop
 ret
rgb:
 ld d,0dh
rgbloop:
 ld a,(hl)
 and 15
 add a,a
 add a,79h
 ld e,a
 inc hl
 ld a,(hl)
 and 15
 inc e
 ld (de),a
 dec e
 inc hl
 ld a,(hl)
 rlca
 rlca
 rlca
 rlca
 and 0f0h
 inc hl
 or (hl)
 ld (de),a
 inc hl
 djnz rgbloop
 call rgbout
 ld hl,0d56h
 set 7,(hl)
 ld d,0
 jp select
rgbdefaults:
 ld hl,standard
 ld de,0d79h
 ld bc,32
 ldir
rgbout:
 ld hl,0d79h
 ld bc,00aeh
rgboutloop:
 ld a,(hl)
 out (c),a
 inc hl
 inc b
 bit 5,b
 jr z,rgboutloop
 ret
standard:
 db 0,0,7,0,70h,0,77h,0,0,7,7,7,70h,7,77h,7
 db 33h,3,0fh,0,0f0h,0,0ffh,0,0,15,0fh,15,0f0h,15,0ffh,15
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
 xor a
 ret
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
 xor a
 ret
; page: persistent private state
; pagebase: persistent private state
; Bank 02 only: transient words after the PAINT queue and before BOOT stubs.
 if defined split7
 gtemp equ 5a00h
 if gtemp+121 > 5a80h
 .error Graphics work overlaps BOOT
 endif
 endif
 include "draw.asm"
 include "fnc.asm"
 include "fan.asm"

 include "extra.asm"
extraend:

 include "work02.inc"
