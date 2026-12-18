; The four VRAM latches hold eight pixels. Convert those to the existing
; low-nibble-first image format without recalculating each pixel address.
trprepare:
 xor a
 ld (trfour),a
 ld hl,(trptr)
 ld a,l
 and 3
 jr z,trallow
 ; An unaligned buffer is fine unless this row crosses a page.
 ld a,h
 and 31
 ld h,a
 ld a,(trbyte)
 ld e,a
 ld d,0
 sla e
 rl d
 sla e
 rl d
 add hl,de
 bit 5,h
 ret nz
trallow:
 ld a,1
 ld (trfour),a
 ret
trcopy4 equ 5ebeh
; Fast mapped-array store. The previous group validated and mapped this page.
trquick:
 ld hl,(trbase)
 ld a,h
 or l
 scf
 ret z
 ld a,(trfour)
 or a
 scf
 ret z
 ld hl,(trptr)
 ld a,h
 and 1fh
 or l
 scf
 ret z
 ld a,h
 and 1fh
 or 0a0h
 ld h,a
 ld (hl),b
 inc hl
 ld (hl),c
 jp 5ed7h
