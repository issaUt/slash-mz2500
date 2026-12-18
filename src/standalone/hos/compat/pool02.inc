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
 ld bc,3
 ldir
 pop hl
 pop de
 pop bc
 pop af
 ret
