; ASCII 32..126 glyph row, three planes of 95 glyph bytes.
; Caller maps TVRAM and supplies MZ_ASCII_GLYPHS / MZ_ASCII_WRAP_MASK.
; IX=source, DE=plane-0 destination, B=width (1..255).
; Returns IX/DE advanced, preserves IY; AF/BC/HL clobbered.
MZ_ASCII_ROW:
 PUSH BC
 LD A,(IX+0)
 SUB 32
 LD L,A
 LD H,0
 LD BC,MZ_ASCII_GLYPHS
 ADD HL,BC
 LD A,(HL)
 LD (DE),A
 LD BC,95
 ADD HL,BC
 LD A,D
 ADD A,8
 LD D,A
 LD A,(HL)
 LD (DE),A
 ADD HL,BC
 LD A,D
 ADD A,8
 LD D,A
 LD A,(HL)
 LD (DE),A
 LD A,D
 SUB 16
 LD D,A
 INC DE
 LD A,D
 AND MZ_ASCII_WRAP_MASK
 LD D,A
 INC IX
 POP BC
 DJNZ MZ_ASCII_ROW
 RET
