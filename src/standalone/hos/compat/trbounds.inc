; 600fh is called by 02 after validating the 16-colour rectangle.
; IX = copied descriptor. DE = row bytes, BC = rows. A = table ceiling high byte OR header bytes.
; HL = remaining direct-buffer capacity (unused for mapped arrays).
 if $ != 600fh
 .error Shared transfer entry moved
 endif
 ld a,0a5h ; table visible below A000h in 02, below 8000h in 03
trbounds:
 push af
 ld a,(ix+0)
 or (ix+1)
 jr nz,tbmap
 pop af
 or a
tbrow:
 sbc hl,de
 ret c
 dec bc
 ld a,b
 or c
 jr nz,tbrow
 ret
tbmap:
 ; The original mapped service uses +2..4 plus +7..8 even when +5 is
 ; zero or smaller than the transfer. Check the pages actually touched.
 pop af
 dec a
 push de
 push bc
 push af
 ld l,(ix+2)
 ld h,(ix+3)
 ld e,(ix+7)
 ld d,(ix+8)
 add hl,de
 ld a,(ix+4)
 adc a,0
 jr c,tboverflow
 cp 32
 jr nc,tboverflow
 rlca
 rlca
 rlca
 ld d,a
 ld a,h
 rlca
 rlca
 rlca
 and 7
 or d
 ld e,a
 ld d,0
 ld a,h
 and 31
 ld h,a
 pop af
 push af
 and 7
 ld c,a
 ld b,0
 add hl,bc
 ex de,hl
 ld c,(ix+0)
 ld b,(ix+1)
 add hl,bc
 jr c,tboverflow
 ex de,hl
 pop af
 pop bc
 ex (sp),hl
 ex de,hl
 ; stack = starting displacement + header - 1, HL = table entry.
 ex (sp),hl
 and 0e0h
 push af
 ; DE = bytes/row. Fold each 64 KiB carry into eight extra pages.
 xor a
tbcount:
 add hl,de
 adc a,0
 dec bc
 inc c
 dec c
 jr nz,tbcount
 inc b
 dec b
 jr nz,tbcount
 rlca
 rlca
 rlca
 ld b,a
 ld a,h
 rlca
 rlca
 rlca
 and 7
 or b
 ld b,a
 pop af
 ld c,a
 pop hl
 ld a,l
 sub (ix+0)
 add a,b
 ret c
 inc b
tbpage:
 ld a,h
 and 0e0h
 cp 40h
 jr z,tbbad
 cp 0e0h
 jr nc,tbvisible
 cp c
 jr nc,tbbad
tbvisible:
 call userread
 cp 4
 ret c
 cp 32
 jr nc,tbbad
 djnz tbnext
 or a
 ret
tbnext:
 inc hl
 ld a,h
 or l
 jr nz,tbpage
 jr tbbad
tboverflow:
 pop af
 pop bc
tbwrap:
 pop de
tbbad:
 scf
 ret
