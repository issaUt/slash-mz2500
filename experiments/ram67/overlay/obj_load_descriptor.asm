org 6b60h
 dec a
 jp nz,17712
 ld a,d
 cp 40h
 jp nc,17712
 push hl
 ex de,hl
 ld de,6bf1h
 ld bc,8
 ldir
 pop hl
 ld a,1
 ld (6bf0h),a
 call 17010
 push af
 xor a
 ld (6bf0h),a
 pop af
 ret
