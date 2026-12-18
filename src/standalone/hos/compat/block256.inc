 include "fast8.inc"
; Main HL=VRAM (upper nibble), alternate HL=array. Transpose eight
; latched plane bytes into eight colour bytes, or vice versa.
f8go:
 exx
 push bc
 push de
 push hl
 ex af,af'
 push af
 ex af,af'
 call address
 call lowerhalf
 ld a,(trwrite)
 or a
 call nz,patternalu
f256row:
 call address
 ld a,(groups8)
 ld (f256count),a
f256loop:
 ld a,(trwrite)
 or a
 jr nz,f256put
 call f256read
 set 5,h
 push hl
 res 5,h
 exx
 ex (sp),hl
 call f256read
 pop hl
 ld a,4
 ex af,af'
f256collect:
 rept 2
 rr b
 rra
 rr c
 rra
 rr d
 rra
 rr e
 rra
 exx
 rr b
 rra
 rr c
 rra
 rr d
 rra
 rr e
 rra
 exx
 ld (hl),a
 inc hl
 endm
 ex af,af'
 dec a
 jr z,f256collected
 ex af,af'
 jr f256collect
f256collected:
 exx
 jr f256step
f256put:
 ld a,4
 ex af,af'
f256spread:
 rept 2
 exx
 ld a,(hl)
 inc hl
 rra
 rr b
 rra
 rr c
 rra
 rr d
 rra
 rr e
 exx
 rra
 rr b
 rra
 rr c
 rra
 rr d
 rra
 rr e
 endm
 ex af,af'
 dec a
 jr z,f256packed
 ex af,af'
 jr f256spread
f256packed:
 call f256write
 set 5,h
 push hl
 res 5,h
 exx
 ex (sp),hl
 call f256write
 pop hl
 exx
f256step:
 inc hl
 ld a,(f256count)
 dec a
 ld (f256count),a
 jp nz,f256loop
 ld hl,(py)
 inc hl
 ld (py),hl
 ld hl,(trheight)
 dec hl
 ld (trheight),hl
 ld a,h
 or l
 jp nz,f256row
 ex af,af'
 pop af
 ex af,af'
 pop hl
 pop de
 pop bc
 exx
 call initwrite
 jp ok
f256read:
 ld b,(hl)
 in a,(0bdh)
 ld c,a
 in a,(0beh)
 ld d,a
 in a,(0bfh)
 ld e,a
 ret
f256write:
 ld a,80h
 out (0bch),a
 ld a,b
 out (0bdh),a
 ld a,c
 out (0bdh),a
 ld a,d
 out (0bdh),a
 ld a,e
 out (0bdh),a
 ld (hl),255
 ret
f256count equ 5a7fh
