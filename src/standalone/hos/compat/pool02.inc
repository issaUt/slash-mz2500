seedread:
 scf
 jr seedcopy
seedwrite:
 or a
seedcopy:
 push af
 push bc
 push de
 push hl
 ld de,seedbuf
 jr c,seedmap
 ex de,hl
seedmap:
 in a,(0b4h)
 ld (seedsel+1),a
 ld a,3
 out (0b4h),a
 in a,(0b5h)
 ld (seedbank+1),a
 ld a,3
 out (0b4h),a
 ld a,workbank
 out (0b5h),a
 ; No stack access while slot 3 is replaced.
 ld bc,3
 ldir
 ld a,3
 out (0b4h),a
seedbank: ld a,0
 out (0b5h),a
seedsel: ld a,0
 out (0b4h),a
 pop hl
 pop de
 pop bc
 pop af
 ret
