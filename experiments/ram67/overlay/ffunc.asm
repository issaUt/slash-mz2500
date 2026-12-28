org 6600h
ffunc:
 cp 3
 jp nz,17712
 ld a,(0842h)
 cp 088h
 jp nz,17712
 ld a,(05e2h)
 ld c,a
 ld b,0
 xor a
 ret
init:
 push af
 push hl
 ld hl,ffunc
 ld (03c3h),hl
 ld a,6
 ld (03c5h),a
 pop hl
 pop af
 jp 24632
