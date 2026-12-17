; The four VRAM latches hold eight pixels. Convert those to the existing
; low-nibble-first image format without recalculating each pixel address.
trprepare:
 xor a
 ld (trfour),a
 ld a,(ix+9)
 ld hl,trwidth
 or (hl)
 and 7
 ret nz
 ld hl,(trptr)
 ld a,l
 and 3
 jr z,trallow
 ; An unaligned buffer is fine unless this row crosses a page.
 ld a,h
 and 31
 ld h,a
 ld de,(trwidth)
 srl d
 rr e
 add hl,de
 bit 5,h
 ret nz
trallow:
 ld a,1
 ld (trfour),a
 ret
 if defined split7
trfour equ gtemp+73
trscratch equ gtemp+74
 else
trfour: db 0
trscratch: defs 4,0
 endif
trgroup:
 push bc
 ld a,(trwrite)
 or a
 jr nz,trput8
 call address
 ld b,(hl)
 in a,(0bdh)
 ld c,a
 in a,(0beh)
 ld d,a
 in a,(0bfh)
 ld e,a
 ld hl,trscratch
pack8:
 rept 2
 rr b
 rra
 rr c
 rra
 rr d
 rra
 rr e
 rra
 endm
 ld (hl),a
 inc hl
 ld a,l
 cp low (trscratch+4)
 jr nz,pack8
 call trstore
 jr trstep8
trput8:
 call trread
 call address
 ld de,trscratch
 ld bc,0401h
 ld a,4
 out (0bch),a
putpair:
 ld a,(de)
 and 15
 out (0bdh),a
 ld (hl),c
 rlc c
 ld a,(de)
 rrca
 rrca
 rrca
 rrca
 and 15
 out (0bdh),a
 ld (hl),c
 rlc c
 inc de
 djnz putpair
trstep8:
 ld hl,(px)
 ld de,8
 add hl,de
 ld (px),hl
 pop hl
 or a
 sbc hl,de
 ld b,h
 ld c,l
 ld a,h
 or l
 jr nz,trgroup
 jp trnewline

; trprepare guarantees each four-byte group stays in the mapped page.
trcopy4:
 ld de,trscratch
 ld a,(trwrite)
 or a
 jr nz,trcopydir
 ex de,hl
trcopydir:
 ld bc,4
 ldir
 ld hl,(trptr)
 ld de,4
 add hl,de
 jp trincdone
