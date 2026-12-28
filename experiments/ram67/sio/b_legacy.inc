; Standard B-channel functions used by external PDD.
b_legacy:
 cp 8
 jr z,b_dtr
 cp 0dh
 jp nz,rs
 call drain
 ld a,(iy+2)
 sub (iy+1)
 ld b,a
 ld e,0
 ld a,(iy+3)
 or a
 ret z
 scf
 ret
b_dtr:
 ld a,(iy+0)
 dec a
 jp nz,error
 ld a,5
 out (0a3h),a
 ld a,68h
 bit 0,b
 jr z,b_write
 or 80h
b_write:
 out (0a3h),a
 or a
 ret
; Preserve the pointing-device route when PDD opens B as serial.
; PDD lives in this dedicated bank and calls i78 from the same bank.
b_route:
 ld a,e
 or a
 jr nz,b_route_go
 ld hl,17
 add hl,sp
 ld a,(hl)
 cp 5
 jr nz,b_route_done
 ld a,(0470h)
 cp 5
 jr nz,b_route_done
 ld e,8
b_route_done:
b_route_go:
 jp route

; Preserve the caller IFF policy, including calls from the ROM IRQ hook.
mouse_preserve:
 push iy
 push hl
 push af
 ld a,i
 di
 push af
 pop hl
 ex (sp),hl
 push hl
 pop af
 call mi_dispatch
 jp leave
