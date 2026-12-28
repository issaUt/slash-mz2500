org 6a60h
 ; Preserve the standard i3F registers, leaving custom import modes unchanged.
 cp 0a1h
 jp z,22234
 cp 0a2h
 jp z,22234
 push bc
 push de
 push hl
 push ix
 push iy
 call 22234
 pop iy
 pop ix
 pop hl
 pop de
 pop bc
 ret
