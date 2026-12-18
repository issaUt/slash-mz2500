; Native 16-colour GGET/GPUT layout: width16,height16,source X bit, then
; B/R/G/I bytes per covered VRAM byte, including partial edge bytes.
; trwrite is defined in work02.inc
; trptr is defined in work02.inc
; trhigh is defined in work02.inc
trbase equ baseop+1
; trwidth is defined in work02.inc
; trheight is defined in work02.inc
; trhalf is defined in work02.inc
; trbyte is defined in work02.inc
; trfour is defined in work02.inc
; IY points to the leased plane scratch.
; trleft is defined in work02.inc
; trright is defined in work02.inc
; trrot is defined in work02.inc
gput:
 ld a,(ix+13)
 or a
 jp nz,bad
 inc a
 jr transfer
gget:
 xor a
transfer:
 ld (trwrite),a
 xor a
 ld (trfour),a
 ld a,(mask)
 cp 15
 jp nz,bad
 ld e,(ix+7)
 ld d,(ix+8)
 ld l,(ix+0)
 ld h,(ix+1)
 ld (trbase),hl
 ld a,h
 or l
 jp nz,trmappedsize
 ld l,(ix+5)
 ld h,(ix+6)
 or a
 sbc hl,de
 jp c,bad
 ld bc,5
 sbc hl,bc
 jp c,bad
 ld (trsize),hl
trmappedsize:
 ld l,(ix+2)
 ld h,(ix+3)
 add hl,de
 ld (trptr),hl
 ld a,(ix+4)
 adc a,0
 jp c,bad
 ld (trhigh),a
 jp trbegin
trmappedstart:
 ld e,0
 ld a,7
 call gwrite
 ld a,(trwrite)
 or a
 jr z,makeheader
 ld hl,trwidth
 ld b,5
loadheader:
 call trread
 ld (hl),a
 inc hl
 djnz loadheader
 jr checkrect
makeheader:
 ld l,(ix+13)
 ld h,(ix+14)
 ld e,(ix+9)
 ld d,(ix+10)
 or a
 sbc hl,de
 inc hl
 ld (trwidth),hl
 ld l,(ix+15)
 ld h,(ix+16)
 ld e,(ix+11)
 ld d,(ix+12)
 or a
 sbc hl,de
 inc hl
 ld (trheight),hl
 ld a,(ix+9)
 and 7
 ld (trhalf),a
checkrect:
 ld a,(trhalf)
 cp 8
 jp nc,trbad
 ld l,(ix+9)
 ld h,(ix+10)
 ld (px),hl
 ld l,(ix+11)
 ld h,(ix+12)
 ld (py),hl
 call inside
 jp c,trbad
 ld hl,(trwidth)
 ld a,h
 or l
 jp z,trbad
 dec hl
 ld de,(px)
 add hl,de
 jp c,trbad
 ex de,hl
 ld hl,(right)
 or a
 sbc hl,de
 jp c,trbad
 ld hl,(trheight)
 ld a,h
 or l
 jp z,trbad
 dec hl
 ld de,(py)
 add hl,de
 jp c,trbad
 ex de,hl
 ld hl,(bottom)
 or a
 sbc hl,de
 jp c,trbad
 ld a,(trhalf)
 ld e,a
 ld d,0
 ld hl,(trwidth)
 add hl,de
 ld de,7
 add hl,de
 rept 3
 srl h
 rr l
 endm
 ld a,l
 ld (trbyte),a
 add hl,hl
 add hl,hl
 ex de,hl
sizeop: ld hl,0
 ld bc,(trheight)
 call 6003h ; shared array check in 03, five-byte header
 jp c,trbad
 ld a,(trwrite)
 or a
 jr nz,trstart
 ld hl,trwidth
 ld b,5
saveheader:
 ld a,(hl)
 call trstore
 inc hl
 djnz saveheader
trstart:
 ld a,(trhalf)
 ld e,a
 ld a,(ix+9)
 and 7
 cp e
 ld a,0
 jr z,trmode
 inc a
trmode:
 ld (trscalar+1),a
 ; REPLACE patterns, bit mask 6, all four planes.
 ld a,5
 ld e,0fh
 call gwrite
 ld a,4
 call gwrite
 jp fast8
f8slow:
trrow:
 call trprepare
 ld l,(ix+9)
 ld h,(ix+10)
 ld (px),hl
 ld a,(trwrite)
 or a
 jr z,trraw
trscalar: ld a,0
 or a
 jp nz,trpixels
trraw:
 ld a,(trhalf)
 or a
 ld b,a
 ld a,255
 jr z,trleftready
trleftloop:
 add a,a
 djnz trleftloop
trleftready:
 ld (trleft),a
 ld a,(trhalf)
 ld hl,trwidth
 add a,(hl)
 dec a
 and 7
 call endmask
 ld (trright),a
 call address
 ld a,(trbyte)
 ld b,a
trgroup:
 push bc
 push hl
 ld a,(trwrite)
 or a
 jr nz,trput8
 ld b,(hl)
 in a,(0bdh)
 ld c,a
 in a,(0beh)
 ld d,a
 in a,(0bfh)
 ld e,a
 call trquick
 jr nc,trgot4
 push iy
 pop hl
 ld (hl),b
 inc l
 ld (hl),c
 inc l
 ld (hl),d
 inc l
 ld (hl),e
 call trstore4
trgot4:
 pop hl
 pop bc
 jr trstep
trput8:
 call trread4
 push iy
 pop hl
 ld a,80h
 out (0bch),a
 ld bc,04bdh
 otir
 pop hl
 pop bc
 ld a,(trleft)
 ld e,a
 ld a,b
 dec a
 ld a,e
 jr nz,trmask
 ld a,(trright)
 and e
trmask:
 ld e,a
 ld a,6
 call gwrite
 ld (hl),255
 ld a,255
 ld (trleft),a
trstep:
 inc hl
 bit 5,h
 jr z,trnext
 ld h,0c0h
 inc c
 call selectpage
trnext:
 djnz trgroup
 jr trnewline
trpixels:
 ld a,(trhalf)
 or a
 ld b,a
 ld a,1
 jr z,trpixstart
trpixshift:
 rlca
 djnz trpixshift
trpixstart:
 ld (trrot),a
 call trread4
 ld bc,(trwidth)
trpixel:
 push bc
 push iy
 pop hl
 inc l
 inc l
 inc l
 ld a,(trrot)
 ld e,a
 ld d,0
 ld b,4
trdecode:
 ld a,(hl)
 and e
 jr z,trzero
 scf
 jr trcombine
trzero:
 or a
trcombine:
 rl d
 dec hl
 djnz trdecode
 ld a,5
 ld e,4fh
 call gwrite
 ld e,d
 ld a,4
 call gwrite
 call put
 ld hl,(px)
 inc hl
 ld (px),hl
 pop bc
 dec bc
 ld a,b
 or c
 jr z,trnewline
 ld a,(trrot)
 rlca
 ld (trrot),a
 jr nc,trpixel
 push bc
 call trread4
 pop bc
 jr trpixel
trnewline:
 ld hl,(py)
 inc hl
 ld (py),hl
 ld hl,(trheight)
 dec hl
 ld (trheight),hl
 ld a,h
 or l
 jp nz,trrow
 ld a,5
 ld e,4fh
 call gwrite
 jp trend
trbad:
 jp trerror
trsize equ sizeop+1

trread4:
 scf
 jr trfouraccess
trstore4:
 or a
trfouraccess:
 ld a,(trfour)
 or a
 jp nz,traccess
 push iy
 pop hl
 ld b,4
trfourbyte:
 push af
 ld a,(trwrite)
 or a
 jr nz,trfourget
 ld a,(hl)
 call trstore
 jr trfouradvance
trfourget:
 call trread
 ld (hl),a
trfouradvance:
 pop af
 inc hl
 djnz trfourbyte
 ret
trread equ 5e00h
trstore equ 5e03h
traccess equ 5e06h
baseop equ 5e09h
cachepage equ 5e0ch
restoretr equ 5e0fh
trincdone equ 5e15h
trsp equ restoretr+1
 include "fastrect.asm"
