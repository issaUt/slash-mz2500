; MOUSE 7Ah. SIO-B receive interrupts update position and cursor.
mouse:
 di
 call mi_dispatch
 ei
 ret
mi_base:
 di
 push iy
 ld iy,chb
 call mouseop
 pop iy
 ret
mouseop:
 or a
 jr z,mopen
 ld b,a
 ld a,(chb)
 cp 2
 jp nz,error
 ld a,b
 jp cursor
readmouse:
 cp 80h
 jp c,error
 cp 83h
 jp nc,error
 ld a,b
 cp 82h
 jr z,buttons
 ld hl,(mx)
 cp 80h
 ld a,2eh
 jr z,axisdone
 ld hl,(my)
 ld a,30h
axisdone:
 or a
 ret
buttons:
 ld a,e
 cp 3
 jp nc,error
 inc a
 ld e,a
 ld d,0
 ld a,(mb)
 and e
 ld hl,0
 ret z
 dec hl
 or a
 ret
mopen:
 ld c,0a3h
 ld a,(chb)
 or a
 jp nz,error
 ld d,2
 ld e,2
 jp configure
mstop:
 ld hl,stopseq
 ld b,4
 otir
 ld d,(iy+6)
 call setclock
 xor a
 ld (chb),a
 ld hl,0
 ld de,6005h
 ret
stopseq: db 3,0c0h,5,60h
mouseconfig:
 xor a
 out (c),a
 ld a,18h
 out (c),a
 ld hl,mconfig
 ld b,mend-mconfig
 otir
 ld hl,0
 ld (mx),hl
 ld (my),hl
 xor a
 ld (mb),a
 call cursorinit
 call request
 ld de,2
 ; AF=084C in the observed profile.
 ld hl,084ch
 push hl
 pop af
 ld hl,0
 ret
mconfig: db 4,44h,3,0c0h,5,60h,1,18h,12h,0f8h,0,30h,3,0c1h
mend:
request:
 ld c,0a3h
 ld a,5
 out (c),a
 ld a,68h
 out (c),a
 ret
mx: dw 0
my: dw 0
mb: db 0

