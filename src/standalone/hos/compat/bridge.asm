; Copied to the same PC range in 02 and 03. Normal calls stay in 02.
 org 5c00h
 jp route
 jp crti
route:
 push af
 ld a,(0cedh)
 bit 5,a
 jp nz,extended
 ld a,c
 cp 59h
 jp z,normal
 cp 58h
 jr nz,other
 push hl
 push de
 ld de,13
 add hl,de
 ld a,(hl)
 pop de
 pop hl
 or a
 jp nz,extended
 jp normal
other:
 cp 4ch
 jr z,paintcheck
 cp 4dh
 jr z,arccheck
 cp 45h
 jp z,normal
 inc hl
 ld a,(hl)
 dec hl
 or a
 jp nz,extended
 ld a,c
 cp 49h
 jr nz,notline
 ld a,(hl)
 and 0f0h
 cp 80h
 jp z,normal
notline:
 ld a,c
 cp 4ah
 jp z,normal
 cp 48h
 jp z,normal
 push hl
 push de
 ld de,10
 add hl,de
 ld a,(hl)
 cp 3
 jr z,stylechecked
 cp 1
 jr nz,stylechecked
 ld a,c
 cp 4bh
 ld a,1
 jr nz,stylechecked
 ; Legacy 16-colour BOX callers use 1 with a blank or solid style for fill.
 inc hl
 ld a,(hl)
 inc hl
 cp (hl)
 jr nz,styled
 or a
 jr z,stylechecked
 inc a
 jr z,stylechecked
styled:
 ld a,1
stylechecked:
 pop de
 pop hl
 cp 1
 jr z,extended
 cp 3
 jr nz,normal
 jr extended
paintcheck:
 push hl
 push de
 ld de,7
 add hl,de
 ld a,(hl)
 pop de
 pop hl
 or a
 jp nz,extended
 jr normal
arccheck:
 inc hl
 ld a,(hl)
 dec hl
 or a
 jp nz,extended
 ; Keep the fast midpoint path for the ordinary full circle.
 push hl
 push de
 ld de,8
 add hl,de
 ld a,(hl)
 inc hl
 or (hl)
 inc hl
 inc hl
 inc hl
 inc hl
 inc hl
 ld d,(hl)
 inc hl
 ld e,(hl)
 or a
 jr nz,isarc
 ld a,d
 cp 83h
 jr nz,isarc
 ld a,e
 cp 49h
 jr nz,isarc
 inc hl
 ld a,(hl)
 cp 0fh
 jr nz,isarc
 inc hl
 ld a,(hl)
 cp 0dah
isarc:
 pop de
 pop hl
 jp nz,extended

normal:
 pop af
 jp 4000h
extended:
 pop af
 push af
 ld a,i
 di
 jp po,off
 ld a,0fbh
 jr irq
off: xor a
irq:
 ld (restore),a
 in a,(0b4h)
 ld (saved),a
 ld a,2
 out (0b4h),a
 ld a,3
 out (0b5h),a
 ; Executing the identical copy in 03, caller's stack remains visible.
 pop af
 call 4015h
 push af
 ld a,2
 out (0b4h),a
 out (0b5h),a
 ld a,(saved)
 out (0b4h),a
 pop af
restore: nop
 ret
saved: db 0

; CRTI accepts a zero-terminated CRT2: string or its suffix.
crti:
 push bc
 push de
 push hl
 call skip
 and 0dfh
 cp 43h
 jr nz,noprefix
 ld de,prefix
 ld b,5
match:
 ld a,(de)
 xor (hl)
 jr z,matchedprefix
 cp 20h
 jp nz,invalid
 ld a,(de)
 cp 41h
 jp c,invalid
matchedprefix:
 inc hl
 inc de
 djnz match
noprefix:
 call skip
 or a
 ld a,10h
 jr z,apply
 ld de,formats
another:
 push hl
scan:
 call skip
 ld c,a
 ld a,(de)
 inc de
 or a
 jr z,last
 cp c
 jr z,matched
 cp 2ch
 jr nz,miss
 ld a,c
 cp 2eh
 jr nz,miss
matched:
 inc hl
 jr scan
last:
 ld a,c
 or a
 jr nz,next
 ld a,(de)
 pop hl
 jr apply
miss:
 ld a,(de)
 inc de
 or a
 jr nz,miss
next:
 pop hl
 inc de
 ld a,(de)
 or a
 jr nz,another
invalid:
 ld a,0f2h
 scf
 jr done
apply:
 ld c,51h
 or a
 call 4000h
done:
 pop hl
 pop de
 pop bc
 ret
skip:
 ld a,(hl)
 cp 32
 ret nz
 inc hl
 jr skip
prefix: db "CRT2:"
formats:
 db "320,200,16",0,10h
 db "640,200,16",0,90h
 db "640,400,16",0,0d0h
 db "320,200,256",0,20h
 db "640,400,4",0,0c0h
 db 0
 if $ > 5e00h
 .error Bridge overlaps extension stack
 endif
