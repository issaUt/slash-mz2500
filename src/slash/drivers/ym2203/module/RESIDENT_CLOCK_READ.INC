; A=24 BC=16 DE=caller APP-owned buffer. Gate holds DI for atomic snapshot.
; 16bytes remain in one RAM window. Reject OS/ALGO and resident-owned pages.
CLOCK_READ:
    LD A,B
    OR A
    JR NZ,CLOCK_BAD
    LD A,C
    CP 16
    JR NZ,CLOCK_BAD
    LD A,D
    CP $40
    JR C,CLOCK_BAD
    AND $1F
    CP $1F
    JR NZ,CLOCK_CHECK_PAGE
    LD A,E
    CP $F1
    JR NC,CLOCK_BAD
CLOCK_CHECK_PAGE:
    LD A,D
    RLCA
    RLCA
    RLCA
    AND 7
    OUT ($B4),A
    IN A,($B5)
    AND $3F
    CP 32
    JR NC,CLOCK_BAD
    LD C,A
    ADD A,$40
    LD L,A
    LD H,5
    LD A,(HL)
    CP $D1
    JR Z,CLOCK_PAGE_OK
    CP $D9
    JR Z,CLOCK_PAGE_OK
    CP $C0
    JR Z,CLOCK_PAGE_OK
    CP $D8
    JR NZ,CLOCK_BAD
    LD A,($3E06)
    CP C
    JR Z,CLOCK_BAD
    LD A,($3E07)
    CP C
    JR Z,CLOCK_BAD
    LD A,($3E0F)
    CP C
    JR Z,CLOCK_BAD
    LD A,($3E10)
    CP C
    JR Z,CLOCK_BAD
    LD A,($3E0C)
    CP C
    JR Z,CLOCK_BAD
CLOCK_PAGE_OK:
    LD A,(CLOCK_FLAGS)
    AND 2
    LD B,A
    LD A,(SONG_MODE)
    OR A
    JR Z,CLOCK_COPY
    LD A,(S_ACTIVE)
    OR A
    JR Z,CLOCK_COPY
    INC B
CLOCK_COPY:
    LD A,B
    LD (CLOCK_FLAGS),A
    LD HL,CLOCK_SNAPSHOT
    LD BC,16
    LDIR
    LD HL,16
    XOR A
    RET
CLOCK_BAD:
    LD HL,0
    LD A,2
    SCF
    RET
CLOCK_READ_END:
