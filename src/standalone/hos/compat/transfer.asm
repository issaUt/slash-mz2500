; 16-colour self-contained format: little endian width, height,
; then 2 pixels per byte (left pixel low). Row starts at byte boundary.
; Zero table = logical address. Nonzero table indexes 8K RAM pages.
 if defined split7
trwrite equ gtemp+63
trptr equ gtemp+64
trhigh equ gtemp+66
 else
trwrite: db 0
trptr: dw 0
trhigh: db 0
 endif
trbase equ baseop+1
 if defined split7
trwidth equ gtemp+67
trheight equ gtemp+69
trhalf equ gtemp+71
trbyte equ gtemp+72
 else
trwidth: dw 0
trheight: dw 0
trhalf: db 0
trbyte: db 0
 endif
gput:
 ld a,(ix+13)
 or a
 jp nz,bad
 inc a
 jr transfer
gget:
 xor a
transfer:
 ld (trsp),sp
 ld (trwrite),a
 if defined split7
 xor a
 ld (trfour),a
 endif
 ld a,(mask)
 cp 15
 jp nz,bad
 ld e,(ix+7)
 ld d,(ix+8)
 ld l,(ix+5)
 ld h,(ix+6)
 or a
 sbc hl,de
 jp c,bad
 ld bc,4
 sbc hl,bc
 jp c,bad
 ld (trsize),hl
 ld l,(ix+2)
 ld h,(ix+3)
 add hl,de
 ld (trptr),hl
 ld a,(ix+4)
 adc a,0
 jp c,bad
 ld (trhigh),a
 ld l,(ix+0)
 ld h,(ix+1)
 ld (trbase),hl
 call map
 ld e,0
 ld a,7
 call gwrite
 ld a,(trwrite)
 or a
 jr z,makeheader
 ld hl,trwidth
 ld b,4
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
 jr checkrect
trbad:
 call finish
 jp bad
checkrect:
 ld l,(ix+9)
 ld h,(ix+10)
 ld (px),hl
 ld l,(ix+11)
 ld h,(ix+12)
 ld (py),hl
 call inside
 jr c,trbad
 ld hl,(trwidth)
 ld a,h
 or l
 jr z,trbad
 dec hl
 ld de,(px)
 add hl,de
 jr c,trbad
 ex de,hl
 ld hl,(right)
 or a
 sbc hl,de
 jr c,trbad
 ld hl,(trheight)
 ld a,h
 or l
 jr z,trbad
 dec hl
 ld de,(py)
 add hl,de
 jr c,trbad
 ex de,hl
 ld hl,(bottom)
 or a
 sbc hl,de
 jr c,trbad
 ld hl,(trwidth)
 inc hl
 srl h
 rr l
 ex de,hl
sizeop: ld hl,0
 ld bc,(trheight)
 or a
sizerow:
 sbc hl,de
 jr c,trbad
 dec bc
 ld a,b
 or c
 jr nz,sizerow
 ld a,(trwrite)
 or a
 jr nz,trstart
 ld hl,trwidth
 ld b,4
saveheader:
 ld a,(hl)
 call trstore
 inc hl
 djnz saveheader
trstart:
trrow:
 if defined split7
 call trprepare
 endif
 ld l,(ix+9)
 ld h,(ix+10)
 ld (px),hl
 ld bc,(trwidth)
 if defined split7
 ld a,(trfour)
 or a
 jp nz,trgroup
 endif
 xor a
 ld (trhalf),a
trpixel:
 push bc
 ld a,(trwrite)
 or a
 jr nz,paste
 call samplepixel
 ld a,(trhalf)
 or a
 ld a,d
 jr nz,packhi
 ld (trbyte),a
 jr trnext
packhi:
 rlca
 rlca
 rlca
 rlca
 ld hl,trbyte
 or (hl)
 call trstore
 jr trnext
paste:
 ld a,(trhalf)
 or a
 jr nz,unpackhi
 call trread
 ld (trbyte),a
 jr unpack
unpackhi:
 ld a,(trbyte)
 rrca
 rrca
 rrca
 rrca
unpack:
 and 15
 ld e,a
 ld a,4
 call gwrite
 call put
trnext:
 ld hl,(px)
 inc hl
 ld (px),hl
 ld a,(trhalf)
 xor 1
 ld (trhalf),a
 pop bc
 dec bc
 ld a,b
 or c
 jr nz,trpixel
 ld a,(trwrite)
 or a
 jr nz,trnewline
 ld a,(trhalf)
 or a
 ld a,(trbyte)
 call nz,trstore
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
 jp finish
trsize equ sizeop+1

trread:
 scf
 jr traccess
trstore:
 or a
traccess:
 push hl
 push bc
 push de
 push af
 ld hl,(trptr)
 ld bc,(trptr+1) ; B is the high byte of the 24-bit pointer
baseop: ld de,0
 ld a,d
 or e
 jr nz,trmapped
 ld a,b
 or a
 jr nz,trfail
 ld a,h
 cp 10h
 jr c,trfail
 and 0e0h
 cp 40h
 jr z,trfail
 cp 0c0h
 jr nz,trready
 call originalpage
 jr trready
trmapped:
 ld a,b
 cp 32
 jr nc,trfail
 rlca
 rlca
 rlca
 ld b,a
 ld a,h
 rlca
 rlca
 rlca
 and 7
 or b
 push hl
 ld l,a
 ld h,0
 add hl,de
 ld a,h
 and 0e0h
 cp 40h
 jr z,trtablefail
 sub 0a0h
 cp 40h
 jr c,trtablefail
trtable:
 ld a,(hl)
 pop hl
 cp 32
 jr nc,trfail
 cp 2
 jr z,trfail
 ; Map the array through MMR5, leaving the current VRAM page in MMR6.
cachepage:
 cp 0
 jr z,cached
 ld (cachepage+1),a
 ld c,a
 ld a,5
 out (0b4h),a
 ld a,c
 out (0b5h),a
cached:
 ld a,h
 and 31
 or 0a0h
 ld h,a
trready:
 if defined split7
 ld a,(trfour)
 or a
 jr z,trsingle
 pop af
 jp trcopy4
trsingle:
 endif
 pop af
 jr c,trfetch
 ld (hl),a
trfetch:
 ld a,(hl)
 ld hl,(trptr)
 inc hl
trincdone:
 ld (trptr),hl
 ld d,a
 ld a,h
 or l
 jr nz,trdone
 ld hl,trhigh
 inc (hl)
trdone:
 ld a,d
 pop de
 pop bc
 pop hl
 ret
trtablefail:
trfail:
restoretr: ld sp,0
 jp trbad
trsp equ restoretr+1
 if defined split7
 include "fastrect.asm"
 endif
