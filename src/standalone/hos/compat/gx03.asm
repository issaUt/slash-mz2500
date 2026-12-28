native03 equ 1
 include "iocswork.inc"
 include "work03.inc"
 include "joined.inc"
 include "pack02.inc"
 org 6000h
 jp gxstart
 jp getmodes
 jp setsplit
 jp checkdisplay
 jp copydisplay
 include "trbounds.inc"
; 60h displays both 200-line fields. The logical canvas is the lower one.
getmodes:
 ld hl,modes
 cp 60h
 ret nz
 ld hl,tallmode
 ret
tallmode:
 db 60h,19h,40,255
 dw 200,319,3fffh
setsplit:
 ld a,(mode)
 cp 19h
 ld a,0
 jr nz,storeline
 ld hl,400
 ld (regs+2),hl
 ld hl,200
 ld a,20h
 ld (0cedh),a
 ld a,40h
storeline:
 ld (regs+13),a
 ld (regs+14),hl
 ret
; HVIEW is in physical scanlines, unlike VIEW.
checkdisplay:
 ld a,(mode)
 cp 19h
 jp nz,validateview
 ld hl,(maxx)
 call axis
 ret c
 inc ix
 inc ix
 ld hl,400
 jp validateheight
copydisplay:
 ld a,(mode)
 cp 19h
 jp nz,copyrect
 ld de,screenwork
 or a
 sbc hl,de
 add hl,de
 ld de,hwork
 jp nz,copyrect
 call copyrect
 ld hl,399
 ld (hwork+6),hl
 ret
gxstart:
 ld a,4
 out (0b4h),a
 in a,(0b5h)
 ld (oldbank),a
 ld (mapped),a
 xor a
 ld (paired),a
 ld (arraymapped),a
 ld a,(svc)
 cp 4ah
 jp z,pattern03
 cp 58h
 jp z,transfer03
 cp 59h
 jp z,transfer03
 cp 4ch
 jp z,flood
 cp 4dh
 jp z,arc
 cp 45h
 jp z,drawclear
 cp 48h
 jp z,drawshape
 cp 49h
 jp z,drawshape
 cp 4bh
 jp z,drawshape
 cp 60h
 jp z,scroll
 cp 5fh
 jp z,convert
 cp 5ch
 jp z,priority
 cp 57h
 jp z,replace
 cp 5bh
 jp z,movearea
 ld l,(ix+0)
 ld h,(ix+1)
 ld e,(ix+2)
 ld d,(ix+3)
 call checkxy
 jp c,error
 ld a,(svc)
 cp 46h
 jp z,ok
 call initread
 call readpixel
 or a
 jr finish
error:
 ld a,0f2h
 scf
 jr finish
ok:
 xor a
finish:
 push af


 ld a,(arraymapped)
 or a
 jr z,skip6
 ld a,6
 out (0b4h),a
 ld a,(old6)
 out (0b5h),a
skip6:
 ld a,(paired)
 or a
 jr z,onepage
 ld a,5
 out (0b4h),a
 ld a,(old5)
 out (0b5h),a
onepage:
 ld a,(oldbank)
 call bank
 pop af
 ld sp,59feh
 ret
bank:
 push af
 ld a,4
 out (0b4h),a
 pop af
 ld (mapped),a
 out (0b5h),a
 ret
; Service inputs and mode state are shared with 02 via joined.inc.
; HL=X DE=Y. Save the logical coordinates for address calculation.
checkxy:
 ld (px),hl
 ld (py),de
 jp inside
initwrite:
 call initread
 ld a,80h
 out (0bch),a
 ld a,255
 rept 4
 out (0bdh),a
 endm
 ld a,5
 out (0bch),a
 ld a,4fh
 out (0bdh),a
 ld a,4
 out (0bch),a
 ret
rowoffset:
 ld d,h
 ld e,l
 add hl,hl
 add hl,hl
 add hl,de
 add hl,hl
 add hl,hl
 add hl,hl
 ld a,(stride)
 cp 40
 jr z,narrowrow
 add hl,hl
 ret
narrowrow:
 ld a,(mode)
 cp 19h
 ret nz
 set 6,h
 ret
writepixel:
 push af
 call address
 jr addressed
writeaddress:
 push af
addressed:
 ld a,(mask)
 cp 255
 jr nz,lowcolour
 pop af
 push af
 rrca
 rrca
 rrca
 rrca
 and 15
 out (0bdh),a
 ld (hl),e
 call lowerhalf
lowcolour:
 pop af
 and 15
 out (0bdh),a
 ld (hl),e
 ret

; Access the second nibble through MMR5. Switch only after the source
; has been staged. GGET/GPUT may use A000h as a live data buffer.
; paired is in work03.inc
; old5 is in work03.inc
; CREP pairs, first match wins.
replace:
 ld l,(ix+0)
 ld h,(ix+1)
 ld e,(ix+2)
 ld d,(ix+3)
 call checkxy
 jp c,error
 ld hl,(px)
 ld (x0),hl
 ld hl,(py)
 ld (y0),hl
 ld l,(ix+4)
 ld h,(ix+5)
 ld e,(ix+6)
 ld d,(ix+7)
 call checkxy
 jp c,error
 ld hl,(px)
 ld de,(x0)
 or a
 sbc hl,de
 jp c,error
 inc hl
 ld (width),hl
 ld hl,(py)
 ld de,(y0)
 or a
 sbc hl,de
 jp c,error
 inc hl
 ld (lines),hl
 ld a,(ix+10)
 or a
 jp z,ok
 ld hl,workbase
 ld a,h
 ld (reppage+1),a
 xor a
identity:
 ld (hl),a
 inc hl
 inc a
 jr nz,identity
 ld b,(ix+10)
 ld l,(ix+8)
 ld h,(ix+9)
 ld e,b
 ld d,0
 add hl,de
 add hl,de
pairs:
 dec hl
 call userread
 push af
 dec hl
 call userread
 ld e,a
 pop af
 push hl
 ld hl,workbase
 add hl,de
 ld (hl),a
 pop hl
 djnz pairs
 call initwrite
reprow:
 ld hl,(x0)
 ld (px),hl
 ld hl,(y0)
 ld (py),hl
 ld bc,(width)
repcol:
 push bc
 call readpixel
 push hl
 ld l,a
reppage: ld h,0
 cp (hl)
 ld a,(hl)
 pop hl
 call nz,writeback
 ld hl,(px)
 inc hl
 ld (px),hl
 pop bc
 dec bc
 ld a,b
 or c
 jr nz,repcol
 ld hl,(y0)
 inc hl
 ld (y0),hl
 ld hl,(lines)
 dec hl
 ld (lines),hl
 ld a,h
 or l
 jr nz,reprow
 jp ok
; x0 is in work03.inc
; y0 is in work03.inc
; width is in work03.inc
; lines is in work03.inc


; MOVE uses sizes, not inclusive end coordinates. Reverse iteration for overlap.
movearea:
 ld a,(ix+1)
 or a
 jp nz,error
 ld a,(ix+14)
 cp 2
 jp nc,error
 ld (keep),a
 ld a,(ix+15)
 ld (back),a
 push ix
 pop hl
 inc hl
 inc hl
 ld de,srcx
 ld bc,12
 ldir
 ld hl,(mw)
 ld a,h
 or l
 jp z,ok
 ld hl,(mh)
 ld a,h
 or l
 jp z,ok
 ld iy,srcx
 call validate
 ld iy,dstx
 call validate
 ld hl,1
 ld (stepxy),hl
 ld hl,(dsty)
 ld de,(srcy)
 or a
 sbc hl,de
 jr c,forward
 jr nz,reverse
 ld hl,(dstx)
 ld de,(srcx)
 or a
 sbc hl,de
 jr c,forward
reverse:
 ld hl,-1
 ld (stepxy),hl
 ld iy,srcx
 call lastxy
 ld iy,dstx
 call lastxy
forward:
 call initwrite
 ld hl,(stepxy)
 ld (mxstep+1),hl
 ld hl,moveonepixel
 ld (mtransfer+1),hl
 call movebytes
mrow:
 ld hl,(srcx)
 ld (sx),hl
 ld hl,(dstx)
 ld (tx),hl
 ld bc,(mw)
mcol:
 push bc
 ld hl,(sx)
 ld (px),hl
 ld hl,(srcy)
 ld (py),hl
mtransfer: call moveonepixel
mxstep: ld de,0
 ld hl,(sx)
 add hl,de
 ld (sx),hl
 ld hl,(tx)
 add hl,de
 ld (tx),hl
 pop bc
 dec bc
 ld a,b
 or c
 jr nz,mcol
 ld de,(stepxy)
 ld hl,(srcy)
 add hl,de
 ld (srcy),hl
 ld hl,(dsty)
 add hl,de
 ld (dsty),hl
 ld hl,(mh)
 dec hl
 ld (mh),hl
 ld a,h
 or l
 jr nz,mrow
 call initwrite
 jp ok
moveonepixel:
 call readpixel
 push af
 ld a,(keep)
 or a
 ld a,(back)
 call z,writeback
 ld hl,(tx)
 ld (px),hl
 ld hl,(dsty)
 ld (py),hl
 pop af
 call writepixel
 ret
validate:
 call firstxy
 call checkxy
 jp c,invalid
 call lastxy
 call checkxy
 jp c,invalid
 ld hl,(origx)
 ld (iy+0),l
 ld (iy+1),h
 ld hl,(origy)
 ld (iy+2),l
 ld (iy+3),h
 ret
invalid:
 jp error
firstxy:
 ld l,(iy+0)
 ld h,(iy+1)
 ld e,(iy+2)
 ld d,(iy+3)
 ld (origx),hl
 ld (origy),de
 ret
lastxy:
 call firstxy
 ld bc,(mw)
 dec bc
 add hl,bc
 jp c,invalid
 ld (iy+0),l
 ld (iy+1),h
 ex de,hl
 ld bc,(mh)
 dec bc
 add hl,bc
 jp c,invalid
 ld (iy+2),l
 ld (iy+3),h
 ex de,hl
 ret
; srcx is in work03.inc
; srcy is in work03.inc
; mw is in work03.inc
; mh is in work03.inc
; dstx is in work03.inc
; dsty is in work03.inc
; sx is in work03.inc
; tx is in work03.inc
; origx is in work03.inc
; origy is in work03.inc
; stepxy is in work03.inc
; keep is in work03.inc
; back is in work03.inc
 include "display03.asm"
 include "draw03.asm"

 include "more.asm"

; Stable page-control extension in 03. 02 stays byte-for-byte aligned.
 if $ > 7b00h
 .error Page control overlaps extended graphics
 endif
 defs 7b00h-$,0
 include "gfxpage.inc"
 if $ > 7c00h
 .error Page control overlaps graphics work
 endif
