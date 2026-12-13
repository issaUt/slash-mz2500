; HL=original48-byte attribute table, DE=14-byte sound descriptor snapshot.
; Only accept one recognized asynchronous BGM-page release. Z=accepted.
SG_SNAPSHOT:
    LD HL,$1800
    LD BC,14
    LDIR
    JP DG_SNAPSHOT
SG_ALLOWED:
    LD (SG_TABLE_PTR),HL
    LD (SG_SOUND_PTR),DE
    EX DE,HL
    LD DE,SG_MAGIC
    LD B,5
SG_MAGIC_CHECK:
    LD A,(DE)
    CP (HL)
    JP NZ,SG_DENIED
    INC DE
    INC HL
    DJNZ SG_MAGIC_CHECK
    LD A,(HL)
    CP 5
    JP C,SG_DENIED
    LD HL,(SG_SOUND_PTR)
    LD DE,$1800
    LD BC,7
    CALL BP_COMPARE
    RET NZ
    LD HL,(SG_SOUND_PTR)
    LD BC,8
    ADD HL,BC
    LD DE,$1808
    LD BC,4
    CALL BP_COMPARE
    RET NZ
    LD A,($01EC)
    CP $21
    JP NZ,SG_DENIED
    LD HL,($01ED)
    LD DE,($180A)
    OR A
    SBC HL,DE
    RET NZ
    LD HL,(SG_SOUND_PTR)
    LD DE,6
    ADD HL,DE
    LD A,(HL)
    CP 32
    JP NC,SG_DENIED
    LD (SG_DRIVER),A
    INC HL
    LD A,(HL)
    CP 32
    JP NC,SG_DENIED
    LD (SG_OLD_PAGE),A
    LD B,A
    LD A,(SG_DRIVER)
    CP B
    JP Z,SG_DENIED
    LD DE,5
    ADD HL,DE
    LD A,(HL)
    CP 32
    JP NC,SG_DENIED
    LD (SG_QUEUE_PAGE),A
    CP B
    JP Z,SG_DENIED
    LD B,A
    LD A,(SG_DRIVER)
    CP B
    JP Z,SG_DENIED
    INC HL
    LD A,(HL)
    CP 2
    JR Z,SG_WAS_READY
    CP 3
    JP NZ,SG_DENIED
SG_WAS_READY:
    LD A,($1807)
    CP B
    JP NZ,SG_DENIED
    LD A,($180C)
    CP $FF
    JP NZ,SG_DENIED
    LD A,($180D)
    OR A
    JP NZ,SG_DENIED
    LD A,(SG_DRIVER)
    CALL SG_TAG_D8
    RET NZ
    LD A,(SG_QUEUE_PAGE)
    CALL SG_TAG_D8
    RET NZ
    LD A,(SG_OLD_PAGE)
    CALL SG_TAG_D8
    RET NZ
    LD A,(SG_OLD_PAGE)
    ADD A,$40
    LD L,A
    LD H,5
    LD A,(HL)
    CP $40
    JP NZ,SG_DENIED
    LD HL,$0540
    LD DE,(SG_TABLE_PTR)
    LD B,48
    LD C,0
SG_ATTRIBUTE_CHECK:
    LD A,(DE)
    CP (HL)
    JR Z,SG_ATTRIBUTE_NEXT
    LD A,(SG_OLD_PAGE)
    CP C
    JP NZ,SG_DENIED
    LD A,(DE)
    CP $D8
    JP NZ,SG_DENIED
    LD A,(HL)
    CP $40
    JP NZ,SG_DENIED
SG_ATTRIBUTE_NEXT:
    INC HL
    INC DE
    INC C
    DJNZ SG_ATTRIBUTE_CHECK
    XOR A
    RET
SG_TAG_D8:
    LD E,A
    LD D,0
    LD HL,(SG_TABLE_PTR)
    ADD HL,DE
    LD A,(HL)
    CP $D8
    RET
SG_DENIED:
    LD A,1
    OR A
    RET
SG_MAGIC: DB "MZSD",1
SG_TABLE_PTR: DW 0
SG_SOUND_PTR: DW 0
SG_DRIVER: DB 0
SG_OLD_PAGE: DB 0
SG_QUEUE_PAGE: DB 0
