; i78h: keep legacy A/B functions and IFF handling in serial.asm.
; Extended TERM functions use channel A only. Status peeks the existing ring.
ext_dispatch:
 push ix
 call ext_fn
 pop ix
 ret
ext_fn:
 dec c
 inc c
 jp nz,b_legacy
 cp 80h
 jp z,ext_parse
 cp 82h
 jp z,ext_init
 cp 85h
 jp nc,ext_send
 cp 7
 jp c,rs
 cp 12
 jp z,rs
 ld l,a
 ld a,(cha)
 dec a
 jp nz,error
 ld a,l
 cp 84h
 jr z,ext_get
 cp 0dh
 jr z,ext_status
 cp 0bh
 jr z,ext_signals
 cp 7
 jr z,ext_rts
 cp 8
 jr z,ext_dtr
 cp 0ah
 jp nz,error
ext_dtr:
 ld a,(ext_wr5)
 and 7fh
 bit 0,b
 jr z,ext_write
 or 80h
 jr ext_write
ext_rts:
 ld a,(ext_wr5)
 and 0fdh
 bit 0,b
 jr z,ext_write
 or 2
ext_write:
 ld (ext_wr5),a
 ld l,a
 ld a,5
 out (0a1h),a
 ld a,l
 out (0a1h),a
 or a
 ret
ext_signals:
 ld a,10h
 out (0a1h),a
 in a,(0a1h)
 ld b,a
 or 0c0h
 ret
ext_get:
 ld a,5
 call rs
 ret c
 jr z,ext_empty
 ld a,b
 or a
 ret
ext_empty:
 ld e,0ffh
 scf
 ret
ext_status:
 call drain
 ld a,(iy+3)
 or a
 jp nz,receive
 ld b,0
 ld e,0ffh
 ld a,(iy+1)
 cp (iy+2)
 jr z,ext_result
 inc b
 inc e
ext_result:
 ld a,b
 cp b
 ret
ext_init:
 ld ix,ext_settings
 ld a,2
 jp rs
ext_send:
 jp nz,error
 ld a,4
 call rs
 ret c
 ld a,80h
 or a
 ret
ext_parse:
 ; serial saved HL below IFF, dispatcher return, IX and ext_fn return.
 ld ix,8
 add ix,sp
 ld l,(ix+0)
 ld h,(ix+1)
 ld de,0
 ld b,6
ext_digit:
 ld a,(hl)
 inc hl
 or a
 jr z,ext_find
 dec b
 jp z,error
 sub 30h
 cp 10
 jp nc,error
 ld c,a
 ld a,d
 cp 8 ; largest valid prefix is 1920, reject wrapped baud values
 jp nc,error
 ld a,c
 push hl
 ld h,d
 ld l,e
 add hl,hl
 add hl,hl
 add hl,de
 add hl,hl
 ld e,a
 ld d,0
 add hl,de
 ex de,hl
 pop hl
 jr ext_digit
ext_find:
 ld ix,ext_rates
 ld b,0
ext_try:
 ld a,(ix+0)
 cp e
 jr nz,ext_next
 ld a,(ix+1)
 cp d
 jr z,ext_ok
ext_next:
 inc ix
 inc ix
 inc b
 ld a,b
 cp 9
 jr c,ext_try
 jp error
ext_ok:
 ld a,b
 ld (ext_settings),a
 ld a,0eah
 ld (ext_wr5),a
 ld a,3
 or a
 ret
ext_rates: dw 19200,9600,4800,2400,1200,600,300,150,75
ext_settings: db 1,0,3,0
ext_wr5: db 0eah
printbyte:
 or a
 ret z
 ld l,a
 ld h,0
 cp 13
 jr nz,one
 ld h,10
one:
 ld de,0
 push de
 push hl
 ld hl,0
 add hl,sp
 ex de,hl
 rst 18h
 db 5
 pop hl
 pop de
 ret

si_vector:
 ld a,2
 out (0a3h),a
 ld a,0f8h
 out (0a3h),a
 ret
si_stop:
 ld a,18h
 out (c),a
 bit 7,(iy+6)
 ret z
 call si_detach
 ret z
 jp si_vector
 if $ > si_map
 .error SIO map overlap
 endif
