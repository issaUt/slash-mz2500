mi_stub equ 02c4h
mi_vec equ 02f8h
mi_dispatch:
 or a
 jr nz,mi_existing
 ld a,(chb)
 or a
 jp nz,error
 call si_attach
 jp c,error
 xor a
 ld (mi_used),a
 call mi_base
 push af
 call mi_startreq
 pop af
 ret
; Count serial and mouse owners independently of the polling fallback.
si_attach:
 call pair_attach
 ret nc
 ld a,(pair_mode)
 or a
 jr nz,si_busy
 ld a,i
 cp 2
 jr nz,si_busy
 ld a,(si_users)
 or a
 jr nz,si_more
 ld hl,mi_stub

 ld b,mi_stublen
mi_check:
 or (hl)
 inc hl
 djnz mi_check
 jr nz,si_busy
 ld hl,(mi_vec)
 ld (mi_prior),hl
 ld hl,mi_template
 ld de,mi_stub
 ld bc,mi_stublen
 ldir
 ld hl,mi_stub
 ld (mi_vec),hl
 xor a
si_more:
 inc a
 ld (si_users),a
 or a
 ret
si_busy:
 scf
 ret
si_users: db 0
mi_existing:
 ; Native driver uses receive IRQs; the ROM periodic hook is a no-op.
 cp 0ah
 jp z,success
 cp 7
 jp nz,mi_base
 ld a,(chb)
 cp 2
 jp nz,error
 ld a,1
 out (0a3h),a
 xor a
 out (0a3h),a
 call si_detach
 ld a,7
 jp mi_base
si_detach:
 ld a,(pair_mode)
 or a
 jp nz,pair_detach
 ld hl,si_users
 dec (hl)
 ret nz
 xor a
 ld hl,(mi_prior)
 ld (mi_vec),hl
 ld hl,mi_stub
 ld b,mi_stublen
mi_clear:
 ld (hl),a
 inc hl
 djnz mi_clear
 ret
mi_prior: dw 0
mi_used: db 0
; preserve selector, window and user stack even if SP points into the window
mi_template:
 push af
 push bc
 push hl
 ld hl,mi_stub
 ld bc,08b5h
 inir
 ld (mi_stub+mi_restoresp-mi_template+1),sp
 ld a,2
 out (0b4h),a
 in a,(0b5h)
 ld c,a
 ld a,2
 out (0b4h),a
 ld a,5
 out (0b5h),a
 ld sp,5e80h
 call mi_mapped
 out (0b5h),a
 ld a,b
 out (0b4h),a
mi_restoresp:
 ld sp,0
 pop hl
 pop bc
 pop af
 ei
 reti
mi_stublen equ $-mi_template
; No readback from B4. Compare the captured rotation with all eight mappings.
mi_mapped:
 push de
 push bc
 xor a
 out (0b4h),a
 ld hl,si_map
 ld bc,08b5h
 inir
 pop bc
 ld a,c
 ld (si_map+2),a
 push af
 ld b,0
mi_match:
 ld hl,si_map
 ld c,b
 push bc
 ld b,0
 add hl,bc
 ld de,mi_stub
 ld b,8
mi_cmp8:
 ld a,(de)
 cp (hl)
 jr nz,mi_again
 inc l
 jr nz,mi_next
 ld l,0f8h
mi_next:
 inc de
 djnz mi_cmp8
 pop bc
 jr mi_found
mi_again:
 pop bc
 inc b
 bit 3,b
 jr z,mi_match
mi_found:
 push bc
 ld hl,mi_template
 ld de,mi_stub
 ld bc,8
 ldir
 call pump
 ld a,(chb)
 cp 2
 jr nz,si_done
 in a,(0a3h)
 rrca
 jr nc,si_done
 ; B belongs to mouse, so its ring page is available for the deeper XOR path.
 ld hl,0
 add hl,sp
 ld sp,5800h
 push hl
 call mi_rx
 pop hl
 ld sp,hl
si_done:

 pop bc
 ld a,2
 out (0b4h),a
 pop af
 pop de
 ret



mi_rx:
 push hl
 push bc
 push de
 in a,(0a2h)
 ld c,a
 ld hl,mi_used
 ld a,(hl)
 inc (hl)
 ld l,a
 ld h,high bufb
 ld (hl),c
 or a
 jr nz,mi_later
 ld a,5
 out (0a3h),a
 ld a,0e8h
 out (0a3h),a
 jr mi_exitirq
mi_later:
 cp 2
 jr nz,mi_exitirq
 xor a
 ld (mi_used),a
 ld a,(bufb)
 and 3
 ld (mb),a
 ld a,(bufb)
 rrca
 rrca
 rrca
 rrca
 ld e,a
 ld a,(bufb+1)
 ld bc,639
 ld hl,(mx)
 call mi_axis
 ld (mx),hl
 ld a,(bufb)
 rlca
 rlca
 ld e,a
 ld a,(bufb+2)
 ld bc,(0d27h)
 ld hl,(my)
 call mi_axis
 ld (my),hl
 call mi_changed
 call request
mi_exitirq:
 pop de
 pop bc
 pop hl
 ret


mi_axis:
 ; sign-extend low byte, then correct for the two overflow flags
 ld d,0
 bit 7,a
 jr z,mi_low_positive
 dec d
mi_low_positive:
 bit 0,e
 jr z,mi_not_pos_over
 inc d
mi_not_pos_over:
 bit 1,e
 jr z,mi_delta
 dec d
mi_delta:
 ld e,a
 add hl,de
 bit 7,h
 jr z,mi_upper
 ld hl,0
 ret
mi_upper:
 or a
 sbc hl,bc
 jr c,mi_within
 ld h,b
 ld l,c
 ret
mi_within:
 add hl,bc
 ret
mi_changed:
 ld hl,(mx)
 ld de,(lastx)
 or a
 sbc hl,de
 jr nz,mi_redraw
 ld hl,(my)
 ld de,(lasty)
 or a
 sbc hl,de
 ret z
mi_prev_write: db 0
mi_redraw:
 ; Keep sampling the mouse, but defer XOR while serial A is behind.
 ld a,(cha)
 or a
 jr z,mi_draw_now
 ld a,(cha+1)
 ld b,a
 ld a,(cha+2)
 ld c,a
 ld a,(mi_prev_write)
 cp c
 ld a,c
 ld (mi_prev_write),a
 jr z,mi_draw_now
 sub b
 cp 16
 ret nc
mi_draw_now:
 call toggle
 jp repaint
mi_startreq: ld a,5
 out (0a3h),a
 ld a,0e8h
 out (0a3h),a
 jp request


 if mi_stub+mi_stublen > 02f6h
 .error IM2 overlap
 endif
; WR2 belongs to B and is reset by a B channel reset.
si_enable:
 call si_attach
 ld c,(iy+5)
 ld e,0
 jr c,si_wr1
 call si_vector
 ; Bit 7 of saved CD is ignored by setclock. Only attached owners detach.
 set 7,(iy+6)
 ld e,18h
si_wr1:
 ld a,1
 out (c),a
 out (c),e
 ret
si_end:
 if $ > 5de8h
 .error IRQ stack
 endif
si_map equ 5ff8h
