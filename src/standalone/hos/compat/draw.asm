; ALGO reads inclusive rectangles as four words (x0,y0,x1,y1).
; The default screen never shrinks when VIEW or HVIEW changes.
viewwork equ 0d19h
screenwork equ 0d21h
hwork equ 0d61h
initviews:
 ld hl,0
 ld (screenwork),hl
 ld (screenwork+2),hl
 ld hl,(maxx)
 ld (screenwork+4),hl
 ld hl,(height)
 dec hl
 ld (screenwork+6),hl
 ld hl,screenwork
 ld de,hwork
 call 600ch
fullview:
 ld hl,screenwork
 jr setclip
view:
 jr c,fullview
 ld de,4
 add ix,de
 call validateview
 jp c,bad
setclip:
 ld de,left
 call copyrect
 ld hl,left
 ld de,viewwork
copyrect:
 ld bc,8
 ldir
 xor a
 ret
; Validate both axes before changing any work or CRTC register.
validateview:
 ld hl,(maxx)
 call axis
 ret c
 inc ix
 inc ix
 ld hl,(height)
validateheight:
 dec hl
 call axis
 ret c
 push ix
 pop hl
 dec hl
 dec hl
 ret
axis:
 ld e,(ix+4)
 ld d,(ix+5)
 or a
 sbc hl,de
 ret c
 ex de,hl
 ld c,(ix+0)
 ld b,(ix+1)
 sbc hl,bc
 ret
; left is in work02.inc
; top is in work02.inc
; right is in work02.inc
; bottom is in work02.inc
 if defined split7
; ink is defined in work02.inc
; oldbank is defined in work02.inc
; px is defined in work02.inc
; py is defined in work02.inc
 else
ink: db 0
oldbank: db 0
px: dw 0
py: dw 0
 endif
start:
 ld a,(ix+0)
 ld (0cfdh),a ; IOCS foreground work byte
 ld (ink),a
 ld l,(ix+2)
 ld h,(ix+3)
 ld (px),hl
 ld l,(ix+4)
 ld h,(ix+5)
 ld (py),hl
; MMR6 keeps the transfer buffer at 8000h..BFFFh visible. Never touch MMR3.
map:
 in a,(0b4h)
 ld (restoresel+1),a
 ld a,5
 out (0b4h),a
 in a,(0b5h)
 ld (restore5+1),a
 ld (cachepage+1),a
 in a,(0b5h)
 ld (oldbank),a
 ld (current),a
 ld a,(xorink)
 or a
 ret nz                 ; direct XOR leaves ALU configuration intact
 ; Program all four pattern registers on every call.
 ; Auto-increment wraps within the four pattern registers.
 ld a,80h
 out (0bch),a
 ld a,255
 rept 4
 out (0bdh),a
 endm
 ld a,4
 out (0bch),a
 ld a,(ink)
 and 15
 out (0bdh),a
 ld a,5
 out (0bch),a
 ld a,4fh
 out (0bdh),a
 ret
 if defined split7
; current is defined in work02.inc
 else
current: db 0
 endif
finish:
 xor a
 ld (xorink),a
 ld a,5
 out (0b4h),a
restore5:
 ld a,0
 out (0b5h),a
 ld a,(oldbank)
 out (0b5h),a
restoresel:
 ld a,0
 out (0b4h),a
 xor a
 ret
point:
 call start
 call penpoint
 jr finish
plot:
 call inside
 ret c
 jr put
inside:
 ld hl,(px)
 ld de,(left)
 or a
 sbc hl,de
 ret c
 ld hl,(right)
 ld de,(px)
 sbc hl,de
 ret c
 ld hl,(py)
 ld de,(top)
 sbc hl,de
 ret c
 ld hl,(bottom)
 ld de,(py)
 sbc hl,de
 ret
put:
 call address
 ld a,(xorink)
 or a
 jr z,replacepixel
xormask:
 ; Direct VRAM pages for B/R/G/I. C is the logical ALU page 30h..33h.
 ld b,a
 ld a,c
 and 1
 or 20h
 bit 1,c
 jr z,xlow
 or 8
xlow:
 ld c,a
xplane:
 srl b
 jr nc,xnext
 call selectpage         ; cache the direct page for single-plane lines
 ld a,(hl)
 xor e
 ld (hl),a
xnext:
 inc c
 inc c
 ld a,b
 or a
 jr nz,xplane
 ret
 if defined split7
; xorink is defined in work02.inc
 else
xorink: db 0
 endif
replacepixel:
 ld (hl),e
 ret
 if defined split7

 endif
; HL=window, E=one pixel mask. Skip redundant MMR writes.
address:
 ld hl,(py)
 add hl,hl
 add hl,hl
 ld de,(py)
 add hl,de
 add hl,hl
 add hl,hl
 add hl,hl
 ld a,(stride)
 cp 40
 jr z,rowready
 add hl,hl
rowready:
 ld de,(px)
 ld a,e
 and 7
 ld b,a
 inc b
 ld a,80h
rotate:
 rlca
 djnz rotate
 ld c,a
 srl d
 rr e
 srl d
 rr e
 srl e
 add hl,de
 ld a,(pagebase)
 add a,h
 ld h,a
 and 60h
 rlca
 rlca
 rlca
 add a,30h
 ld e,c
 ld c,a
 ld a,h
 and 1fh
 or 0c0h
 ld h,a
selectbank:
 ld a,(xorink)
 or a
 ret nz
selectpage:
 ld a,(current)
 cp c
 ret z
 ld a,6
 out (0b4h),a
 ld a,c
 ld (current),a
 out (0b5h),a
 ret
clear:
 ld (ink),a
 call map
 ld hl,(left)
 ld de,(top)
 ld a,h
 or l
 or d
 or e
 jr nz,partial
 ld hl,(right)
 ld de,(maxx)
 sbc hl,de
 jr nz,partial
 ld hl,(bottom)
 inc hl
 ld de,(height)
 or a
 sbc hl,de
 jr nz,partial
 ld hl,(wrap)
 inc hl
 ld a,(page)
 add a,30h
; Full clear. Only use SP as a write pointer while interrupts are masked.
; Aligned modes are 8000, 16000 or 32000 bytes. Leave page padding untouched.
 ld (clearsp+1),sp
 set 7,h
 ld sp,hl
 ld (clrmap),a
 ld a,4
 out (0b4h),a
 ld hl,clrsave
 ld bc,04b5h
 inir
 ld a,4
 out (0b4h),a
 ld hl,clrmap
 ld b,4
 otir
 ld hl,8000h
 or a
 sbc hl,sp
 ld de,16
 ld bc,0ffffh
fill16:
 rept 8
 push bc
 endm
 add hl,de
 jr nc,fill16
clearsp:
 ld sp,0
 ld a,4
 out (0b4h),a
 ld hl,clrsave
 ld bc,04b5h
 otir
 jp restoresel
clrmap: db 30h,31h,32h,33h
 if defined split7
; clrsave is defined in work02.inc
 else
clrsave: defs 4
 endif

partial:
 ld hl,(top)
 ld (py),hl
rows:
 ld hl,(left)
 ld (px),hl
 ld de,(right)
 call span
 ld hl,(py)
 ld de,(bottom)
 or a
 sbc hl,de
 jp z,finish
 ld hl,(py)
 inc hl
 ld (py),hl
 jr rows
; Inclusive, clipped px..DE. Last partial byte may cross an 8K bank.
span:
 if defined split7
 ld a,(xorink)
 or a
 jr nz,xorspan
 endif
 call spanhead
 jr nextbyte
spanhead:
 push de
 call address
 pop de
 push hl
 ld a,e
 and 7
 call endmask
 ld b,a
 ld hl,(px)
 ld a,l
 and 7
 ld c,a
 ld a,l
 and 0f8h
 ld l,a
 ex de,hl
 or a
 sbc hl,de
 add hl,hl
 add hl,hl
 add hl,hl
 add hl,hl
 add hl,hl
 ld d,h
 pop hl
 ld a,c
 or a
 ld a,255
 jr z,firstbyte
shiftmask:
 sla a
 dec c
 jr nz,shiftmask
firstbyte:
 inc d
 ret
nextbyte:
 dec d
 jr z,lastbyte
 ld (hl),a
 inc hl
 bit 5,h
 jr z,morebytes
 ld a,(current)
 inc a
 ld c,a
 call selectbank
 ld hl,0c000h
morebytes:
 ld a,255
 jr nextbyte
lastbyte:
 and b
 ld (hl),a
 ret
endmask:
 ld b,a
 inc b
 ld a,255
endmaskloop:
 add a,a
 djnz endmaskloop
 cpl
 ret
 if defined split7
; Exclusive upper bound is rounded only for the byte walk. Preserve
; neighbours in both partial bytes and reuse the direct-plane selector.
xorspan:
 ld (xend),de
 ld a,e
 and 7
 call endmask
 ld (xright),a
xbyte:
 call address
 ld a,e
 dec a
 cpl
 ld e,a
 push hl
 push de
 ld hl,(px)
 ld a,l
 and 0f8h
 ld l,a
 ld de,8
 add hl,de
 ld (px),hl
 ld de,(xend)
 ex de,hl
 or a
 sbc hl,de
 pop de
 pop hl
 jr c,xlast
 ld a,(xorink)
 call xormask
 jr xbyte
xlast:
 ld a,(xright)
 and e
 ld e,a
 ld a,(xorink)
 jp xormask
 if defined split7
; xright is defined in work02.inc
; xend is defined in work02.inc
 else
xright: db 0
xend: dw 0
 endif
 endif
; HL and DE are unsigned endpoints on a visible row.
clipspan:
 call clipends
 ret c
 jp span
clipends:
 push hl
 or a
 sbc hl,de
 pop hl
 jr c,orderedspan
 ex de,hl
orderedspan:
 ld bc,(left)
 or a
 sbc hl,bc
 jr nc,leftok
 ld hl,0
leftok:
 add hl,bc
 ld (px),hl
 ld hl,(right)
 or a
 sbc hl,de
 jr nc,rightok
 ld de,(right)
rightok:
 ld hl,(px)
 ex de,hl
 or a
 sbc hl,de
 ret c
 add hl,de
 ex de,hl
 or a
 ret
; Signed Bresenham. Descriptors hold conventional screen coordinates.
line:
 ; Limit signed error doubling to a safe range.
 push ix
 pop hl
 inc hl
 ld b,4
linecheck:
 inc hl
 inc hl
 ld a,(hl)
 add a,8
 cp 16
 jp nc,bad
 djnz linecheck
 ; Compatibility extension for MDRAW, not a verified native IOCS ABI.
 ; 80h..8Fh: XOR the low four B/R/G/I mask bits, 80h is a no-op.
 ld a,(ix+0)
 and 0f0h
 cp 80h
 jr nz,regularline
 ld a,(ix+0)
 and 15
 jp z,ok
 ld (xorink),a
 call start
 if defined split7
 call segment
 else
 call sloped
 endif
 jp finish
regularline:
 call start
 ld a,(penon)
 or a
 jr z,thinsegment
 call sloped
 jp finish
thinsegment:
 call segment
 jp finish
segment:
 ld hl,(py)
 ld e,(ix+8)
 ld d,(ix+9)
 or a
 sbc hl,de
 jr nz,sloped
 ld hl,(px)
 ld e,(ix+6)
 ld d,(ix+7)
 bit 7,h
 jr nz,sloped
 bit 7,d
 jr nz,sloped
 push hl
 push de
 ld hl,(py)
 ld de,(top)
 or a
 sbc hl,de
 jr c,outsiderow
 ld hl,(bottom)
 ld de,(py)
 sbc hl,de
outsiderow:
 pop de
 pop hl
 ret c
 jp clipspan
sloped:
 if defined split7
 ; The whole segment is inside a convex VIEW if both ends are inside.
 ; graphentry disables interrupts while this RAM call target is active.
 ld hl,penpoint
 ld (step+1),hl
 ld a,(penon)
 or a
 jr nz,slowline
 call inside
 jr c,slowline
 ld hl,(px)
 push hl
 ld hl,(py)
 push hl
 ld l,(ix+6)
 ld h,(ix+7)
 ld (px),hl
 ld l,(ix+8)
 ld h,(ix+9)
 ld (py),hl
 call inside
 pop hl
 ld (py),hl
 pop hl
 ld (px),hl
 jr c,slowline
 ld hl,put
 ld (step+1),hl
slowline:
 endif
 ld l,(ix+6)
 ld h,(ix+7)
 ld de,(px)
 call delta
 ld (dx),hl
 ld (sx),bc
 ld l,(ix+8)
 ld h,(ix+9)
 ld de,(py)
 call delta
 ld (dy),hl
 ld (sy),bc
 ex de,hl
 ld hl,(dx)
 or a
 sbc hl,de
 ld (err),hl
step:
 call penpoint
 ld hl,(px)
 ld e,(ix+6)
 ld d,(ix+7)
 or a
 sbc hl,de
 jr nz,advance
 ld hl,(py)
 ld e,(ix+8)
 ld d,(ix+9)
 sbc hl,de
 ret z
advance:
 ld hl,(err)
 add hl,hl
 push hl
 ld de,(dy)
 add hl,de
 bit 7,h
 jr nz,skipx
 ld hl,(err)
 or a
 sbc hl,de
 ld (err),hl
 ld hl,(px)
 ld de,(sx)
 add hl,de
 ld (px),hl
skipx:
 pop de
 ld hl,(dx)
 or a
 sbc hl,de
 bit 7,h
 jr nz,step
 ld hl,(err)
 ld de,(dx)
 add hl,de
 ld (err),hl
 ld hl,(py)
 ld de,(sy)
 add hl,de
 ld (py),hl
 jr step
delta:
 ld bc,1
 or a
 sbc hl,de
 bit 7,h
 ret z
 ld bc,-1
 ex de,hl
 ld hl,0
 or a
 sbc hl,de
 ret
 if defined split7
; dx is defined in work02.inc
; dy is defined in work02.inc
; sx is defined in work02.inc
; sy is defined in work02.inc
; err is defined in work02.inc
 else
dx: dw 0
dy: dw 0
sx: dw 0
sy: dw 0
err: dw 0
 endif
 include "shapes.asm"
