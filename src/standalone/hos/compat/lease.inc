; Exclusive foreground graphics scratch. No IRQ or nested clients.
 if not defined native03
; Caller array table may live behind the work window. No stack while hidden.
leasetable:
 ld a,h
 and 0e0h
 cp 60h
 ld a,(hl)
 ret nz
 ld a,3
 out (0b4h),a
 ld a,(poolold3)
 out (0b5h),a
 ld a,(hl)
 ld c,a
 ld a,3
 out (0b4h),a
 ld a,workbank
 out (0b5h),a
 ld a,c
 ret
 endif
