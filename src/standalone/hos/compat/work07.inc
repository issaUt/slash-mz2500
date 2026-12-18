; Private foreground API. Caller holds DI, maps physical 07, owns token
; until release. No IRQ clients. No MMU or IFF changes. Clobbers AF,HL.
; CALL 5710h (slot 2) or 7715h (slot 3). Relative branches only.
; A=0 acquire 512 bytes, A=80h acquire both atomically.
; NC: HL=buffer, A=token. Release with same A while 07 is mapped.
; C: busy/invalid, no changes. Never reuse a released token.
work07_slot2:
 ld hl,4fffh
 jr work07_op
work07_slot3:
 ld hl,6fffh
work07_op:
 or a
 jr z,work07_one
 cp 80h
 jr z,work07_two
 cp 83h
 jr z,work07_pair
 cp 3
 jr nc,work07_fail
 bit 7,(hl)
 jr nz,work07_fail
 push af
 and (hl)
 jr z,work07_invalid
 pop af
 xor (hl)
 ld (hl),a
 xor a
 ret
work07_invalid:
 pop af
work07_fail:
 scf
 ret
work07_pair:
 cp (hl)
 jr nz,work07_fail
 xor a
 ld (hl),a
 ret
work07_two:
 ld a,(hl)
 or a
 jr nz,work07_fail
 ld a,83h
 ld (hl),a
 inc hl
 ret
work07_one:
 ld a,(hl)
 cp 3
 jr nc,work07_fail
 bit 0,a
 jr nz,work07_upper
 set 0,(hl)
 ld a,1
 inc hl
 or a
 ret
work07_upper:
 set 1,(hl)
 inc hl
 inc h
 inc h
 ld a,2
 or a
 ret
work07_end:
 if work07_slot3 != 5715h
 .error Work API offset changed
 endif
 if work07_end > 5800h
 .error Work API overlaps receive FIFO
 endif
