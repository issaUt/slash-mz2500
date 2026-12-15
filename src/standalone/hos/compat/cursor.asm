; 07h only. mouse holds DI throughout. Reset on open.
cursorinit:
 xor a
 ld (shown),a
 ld (mc_plane),a
 ld hl,0
 ld (hot),hl
 ld hl,mc_arrow
 ld de,mc_shape
 ld bc,32
 ldir
 ret
cursor:
 cp 80h
 jp nc,mc_poll
 cp 1
 jr z,mc_change
 cp 2
 jr z,mc_change
 cp 6
 jr z,mc_change
 cp 7
 jp nz,error
mc_change:
 push af
 push bc
 push hl
 push de
 call toggle
 pop de
 pop hl
 pop bc
 pop af
 cp 1
 jr nz,defshape
 ld (mx),hl
 ld (my),de
 ld a,c
 and 1
 ld (shown),a
 jp repaint
defshape:
 cp 2
 jr nz,setcolor
 ld a,d
 ld (hot),a
 ld a,e
 ld (hot+1),a
 ld de,mc_shape
 ld bc,32
 ldir
 jp repaint
setcolor:
 cp 6
 jr nz,mc_other
 ld a,e
 cp 4
 jr z,mc_green
 and 2
 jr colorready
mc_green: ld a,4
colorready:
 ld (mc_plane),a
 jp repaint
mc_other:
 cp 7
 jr nz,mc_unknown
 xor a
 ld (shown),a
 ld a,7
 ld c,0a3h
 jp mstop
mc_unknown:
 call toggle
 jp error
mc_poll: jp readmouse
repaint:
 ld hl,(mx)
 ld (lastx),hl
 ld hl,(my)
 ld (lasty),hl
 call toggle
 xor a
 ret
toggle:
 ld a,(shown)
 or a
 ret z
 ld hl,(0d25h)
 ld de,639
 or a
 sbc hl,de
 ret nz
 di
 in a,(0b4h)
 push af
 ld a,6
 out (0b4h),a
 in a,(0b5h)
 push af
 ld hl,(lasty)
 ld a,(hot+1)
 and 15
 ld e,a
 ld a,(0d28h)
 or a
 jr nz,mc_full
 srl e
mc_full:
 ld d,0
 or a
 sbc hl,de
 ld (mc_row),hl
 ld hl,mc_shape
 ld b,16
mc_rows:
 push bc
 ld b,2
 ld de,(lastx)
 ld a,(hot)
 and 15
 ld c,a
 ld a,e
 sub c
 ld e,a
 jr nc,bytepair
 dec d
bytepair:
 ld a,(cha)
 or a
 call nz,pump
 ld c,(hl)
 inc hl
 push bc
 ld b,8
mc_bits:
 sla c
 call c,mc_pixel
 inc de
 djnz mc_bits
 pop bc
 djnz bytepair
 push hl
 ld hl,(mc_row)
 inc hl
 ld (mc_row),hl
 pop hl
 pop bc
 ld a,(0d28h)
 or a
 jr nz,nextrow
 inc hl
 inc hl
 dec b
nextrow:
 djnz mc_rows
 ld a,6
 out (0b4h),a
 pop af
 out (0b5h),a
 pop af
 out (0b4h),a
 ret
mc_pixel:
 push hl
 push bc
 push de
 ld hl,639
 or a
 sbc hl,de
 jr c,mc_skip
 ld hl,(mc_row)
 ld bc,(0d27h)
 ex de,hl
 push hl
 ld h,b
 ld l,c
 or a
 sbc hl,de
 pop hl
 jr c,mc_skip
 ld a,l
 and 7
 ld b,a
 inc b
 ld a,80h
mc_rot:
 rlca
 djnz mc_rot
 ld c,a
 srl h
 rr l
 srl h
 rr l
 srl h
 rr l
 ex de,hl
 ld a,c
 ld b,h
 ld c,l
 add hl,hl
 add hl,hl
 add hl,bc
 add hl,hl
 add hl,hl
 add hl,hl
 add hl,hl
 add hl,de
 ld c,a
 ld a,h
 and 60h
 rlca
 rlca
 rlca
 cp 2
 jr c,lowpage
 add a,6
lowpage:
 ld b,a
 ld a,(mc_plane)
 add a,b
 or 20h
 ld b,a
 ld a,6
 out (0b4h),a
 ld a,b
 out (0b5h),a
 ld a,h
 and 31
 or 0c0h
 ld h,a
 ld a,(hl)
 xor c
 ld (hl),a
mc_skip:
 pop de
 pop bc
 pop hl
 ret
shown: db 0
mc_plane: db 0
hot: dw 0
lastx: dw 0
lasty: dw 0
mc_row: dw 0
mc_shape: defs 32,0
mc_arrow: db 128,0,192,0,224,0,240,0,248,0,252,0,254,0,255,0
 db 255,128,252,0,220,0,142,0,14,0,7,0,7,0,0,0

