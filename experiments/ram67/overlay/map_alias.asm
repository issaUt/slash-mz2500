ALNUM equ 20327
ALBIAS equ 20328
OLDSEL equ 20325
OLDWIN equ 20326
org 6800h
 ld a,(6bf0h)
 or a
 jr nz,translate
 ld a,h
 and 0e0h
 cp 40h
 jr z,translate
 cp 60h
 ret nz
translate:
 push bc
 push de
 ld a,h
 and 0e0h
 rrca
 rrca
 rrca
 rrca
 rrca
 ld b,a
 push hl
 ld hl,0
 add hl,sp
 ld a,h
 pop hl
 sub 0a0h
 cp 21h
 ld a,5
 jr nc,window
 dec a
window:
 ld (ALNUM),a
 sub b
 rrca
 rrca
 rrca
 and 0e0h
 ld (ALBIAS),a
 add a,h
 ld h,a
 ld a,(6bf0h)
 or a
 jr nz,objmap
 ld a,b
 sub 2
 add a,a
 inc a
 ld e,a
 ld d,0
 push hl
 ld hl,(02bbh)
 add hl,de
 ld a,(hl)
 pop hl
 jr selected
objmap:
 ld e,b
 ld d,0
 push hl
 ld hl,6bf1h
 add hl,de
 ld a,(hl)
 pop hl
selected:
 ld b,a
 in a,(0b4h)
 ld (OLDSEL),a
 ld a,(ALNUM)
 out (0b4h),a
 in a,(0b5h)
 ld (OLDWIN),a
 ld a,(ALNUM)
 out (0b4h),a
 ld a,b
 out (0b5h),a
 pop de
 pop bc
 xor a
 ret
