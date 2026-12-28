org 66d0h
 ld a,(084ah)
 cp 'F'
 jp z,25664
 cp 'H'
 jp z,25664
 cp 'E'
 jp z,25664
 ld hl,0a01h
 ld ix,(0851h)
 xor a
 rst 18h
 db 7ch
 ret
