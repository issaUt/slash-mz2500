; i09h. Runs in b07h. TERM owns channel A until BREAK or ESC.
terminal:
 push ix
 push iy
 push bc
 push de
 push hl
 ld (half),a
 ld a,i
 push af
 ld bc,0
 ld a,80h
 call serial
 jr c,done
 ld bc,100h
 ld a,82h
 call serial
 jr c,done
 ei
poll:
 rst 18h
 db 0eh
 jr z,term_close
 ld bc,0
 ld a,0dh
 call serial
 jr c,failed
 ld a,b
 or a
 jr z,keyboard
 ld c,0
 ld a,84h
 call serial
 jr c,failed
 ld a,b
 call printbyte
keyboard:
 ld a,4
 rst 18h
 db 0dh
 jr z,poll
 ld a,b
 cp 93h
 jr z,term_close
 cp 1bh
 jr z,term_close
 cp 1dh
 jr z,term_close
 ld c,0
 push bc
 ld a,85h
 call serial
 pop bc
 jr c,failed
 ld a,(half)
 and 1
 jr z,poll
 ld a,b
 call printbyte
 jr poll
failed:
 call shutdown
 ld a,0f2h
 scf
 jr done
term_close:
 call shutdown
done:
 push af
 pop hl
 pop af
 jp pe,term_enabled
 di
term_enabled:
 push hl
 pop af
 pop hl
 pop de
 pop bc
 pop iy
 pop ix
 ret
shutdown:
 ld c,0
 ld a,3
 call serial
 ret
half: db 0
