; ASCII code-plane-only row. Caller maps TVRAM at 4000h.
; Attribute/bank planes must already be correct for the rendered glyphs;
; update any bank/colour exceptions separately. No font or PCG is changed.
; IX=ASCII source, DE=plane0 destination, B=width (1..255).
; Uses the same captured 95-glyph table as TEXT_ASCII_ROW.inc.
; IX/DE advance; AF/BC/HL clobbered; IY unchanged.
MZ_ASCII_CODES:
 PUSH BC
 LD A,(IX+0)
 SUB 32
 LD L,A
 LD H,0
 LD BC,MZ_ASCII_GLYPHS
 ADD HL,BC
 LD A,(HL)
 LD (DE),A
 INC DE
 LD A,D
 AND $47
 LD D,A
 INC IX
 POP BC
 DJNZ MZ_ASCII_CODES
 RET
