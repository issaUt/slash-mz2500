; Shell startup, formerly inserted into generated ASM.
; @name SLANGINIT
; @resident local
    LD HL,2003H
    LD DE,LW_MAGIC
    LD B,7
LW_CHECK:
    LD A,(DE)
    CP (HL)
    JR NZ,LW_REFUSE
    INC DE
    INC HL
    DJNZ LW_CHECK
    LD A,(HL)
    CP 33H
    JR Z,LW_VERSION_OK
    CP 34H
    JR NZ,LW_REFUSE
LW_VERSION_OK:
    INC HL
    LD A,(HL)
    CP 1
    JR Z,LW_VALID
LW_REFUSE:
    LD DE,LW_TEXT
    RST 18H
    DB 05H
    RET
LW_MAGIC: DB 'slashBT3'
LW_TEXT: DB 'low-work slash: system boot required',13,0
LW_VALID:
XOR A
LD HL,__WORK__
LD DE,__WORK__+1
LD BC,__WORKEND__-__WORK__-1
LD (HL),A
LDIR
LD IY,__IYWORK
CALL MAIN
RET
