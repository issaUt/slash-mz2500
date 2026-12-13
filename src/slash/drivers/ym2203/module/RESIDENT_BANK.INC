; Slots0..7. slot0 is the unchanged legacy LOAD/PLAY slot.
;14 BEGIN(BC=size)->HL=id,15 APPEND(BC<=32,DE=RAM),16 COMMIT->HL=id,
;17 RELEASE(BC=id,FFFF=all),18 PLAY(BC=id),35 INFO(BC=id/FFFF=count).
B_REGISTER:
    LD A,(B_NEXT_ID)
    CP 8
    JP NC,B_FULL
B_BEGIN_ID:
    LD (B_TARGET),A
    LD (B_SIZE),BC
    CALL RES_FM_BUSY
    JP NZ,B_BUSY
    LD HL,(B_SIZE)
    LD DE,18
    OR A
    SBC HL,DE
    JP C,B_BAD
    LD HL,$5C00
    LD DE,(B_SIZE)
    OR A
    SBC HL,DE
    JP C,B_FULL
    LD HL,(B_USED)
    LD (B_OFFSET),HL
    LD A,(B_TARGET)
    OR A
    JR NZ,B_BEGIN_TAIL
    LD A,(B_NEXT_ID)
    CP 1
    JR Z,B_BEGIN_ZERO
    ; Reuse slot0 only when its existing range is large enough.
    LD HL,(B_TABLE+2)
    LD DE,(B_SIZE)
    OR A
    SBC HL,DE
    JR C,B_BEGIN_TAIL
    LD HL,(B_TABLE)
    JR B_BEGIN_OFFSET
B_BEGIN_ZERO:
    LD HL,0
B_BEGIN_OFFSET:
    LD (B_OFFSET),HL
B_BEGIN_TAIL:
    LD HL,(B_OFFSET)
    LD DE,(B_SIZE)
    ADD HL,DE
    JP C,B_FULL
    LD (B_END),HL
    LD DE,$5C01
    OR A
    SBC HL,DE
    JP NC,B_FULL
    CALL B_ENSURE
    JP C,B_FULL
    LD A,(B_TARGET)
    LD (B_STAGE),A
    LD HL,0
    LD (B_RECEIVED),HL
    LD L,A
    OR A
    RET
B_APPEND:
    LD (B_INPUT),DE
    LD A,(B_STAGE)
    CP $FF
    JP Z,B_BAD
    LD A,B
    OR A
    JP NZ,B_BAD
    LD A,C
    OR A
    JP Z,B_BAD
    CP 33
    JP NC,B_BAD
    LD A,D
    CP $40
    JP C,B_BAD
    PUSH DE
    POP HL
    ADD HL,BC
    JP C,B_BAD
    LD (B_NBYTES),BC
    LD HL,(B_RECEIVED)
    ADD HL,BC
    PUSH HL
    LD DE,(B_SIZE)
    OR A
    SBC HL,DE
    POP HL
    JP C,B_APPEND_FITS
    JP NZ,B_BAD
B_APPEND_FITS:
    ; Legacy replacement invalidates slot0 only once bytes will actually be overwritten.
    LD A,(B_STAGE)
    OR A
    JR NZ,B_APPEND_SOURCE
    XOR A
    LD (B_TABLE+2),A
    LD (B_TABLE+3),A
B_APPEND_SOURCE:
    ; DE was consumed by the bounds check. Source is saved separately at the API entry.
    LD HL,(B_INPUT)
    LD DE,TRANSFER_BUFFER
    LD BC,(B_NBYTES)
    LDIR
    LD HL,(B_OFFSET)
    LD DE,(B_RECEIVED)
    ADD HL,DE
    LD DE,$0400
    ADD HL,DE
    LD A,H
    AND $E0
    RLCA
    RLCA
    RLCA
    LD (B_COPY_PAGE),A
    LD A,H
    AND $1F
    OR $80
    LD D,A
    LD E,L
    CALL X_MAP
    LD A,(B_COPY_PAGE)
    CALL B_SET_PAGE
    LD HL,TRANSFER_BUFFER
    LD A,(B_NBYTES)
    LD B,A
B_COPY_BYTE:
    LD A,(HL)
    LD (DE),A
    INC HL
    INC DE
    LD A,B
    CP 1
    JR Z,B_COPY_NEXT
    LD A,D
    CP $A0
    JR NZ,B_COPY_NEXT
    LD A,(B_COPY_PAGE)
    INC A
    LD (B_COPY_PAGE),A
    CALL B_SET_PAGE
    LD DE,$8000
B_COPY_NEXT:
    DJNZ B_COPY_BYTE
    CALL X_UNMAP
    LD HL,(B_RECEIVED)
    LD BC,(B_NBYTES)
    ADD HL,BC
    LD (B_RECEIVED),HL
    OR A
    RET
B_SET_PAGE:
    OR A
    JR Z,B_PAGE_FIRST
    DEC A
    JR Z,B_PAGE_SECOND
    LD A,($3E10)
    JR B_PAGE_SET
B_PAGE_SECOND:
    LD A,($3E0F)
    JR B_PAGE_SET
B_PAGE_FIRST:
    LD A,(RES_SONG_PAGE)
B_PAGE_SET:
    PUSH AF
    LD A,4
    OUT ($B4),A
    POP AF
    OUT ($B5),A
    RET
B_COMMIT:
    LD A,(B_STAGE)
    CP $FF
    JP Z,B_BAD
    LD HL,(B_RECEIVED)
    LD DE,(B_SIZE)
    OR A
    SBC HL,DE
    JP NZ,B_BAD
    LD HL,(B_OFFSET)
    LD DE,$8400
    ADD HL,DE
    LD (B_BASE),HL
    CALL B_RELOCATE
    LD HL,(B_SIZE)
    LD (SONG_BYTES),HL
    LD A,4
    CALL SONG_MAP
    CALL RES_VALIDATE
    PUSH AF
    CALL SONG_UNMAP
    POP AF
    JR C,B_COMMIT_BAD
    LD A,(B_STAGE)
    OR A
    JR Z,B_COMMIT_VALID
    LD A,(C_FEATURES)
    AND 4
    JR NZ,B_COMMIT_BAD
B_COMMIT_VALID:
    LD A,(B_STAGE)
    CALL B_PTR
    LD DE,(B_OFFSET)
    LD (HL),E
    INC HL
    LD (HL),D
    INC HL
    PUSH HL
    INC HL
    INC HL
    EX DE,HL
    LD HL,C_FEATURES
    LD BC,C_VALIDATE-C_FEATURES
    LDIR
    POP HL
    LD DE,(B_SIZE)
    LD (HL),E
    INC HL
    LD (HL),D
    LD HL,(B_END)
    LD DE,(B_USED)
    OR A
    SBC HL,DE
    JR C,B_COMMIT_HIGH_READY
    LD HL,(B_END)
    LD (B_USED),HL
B_COMMIT_HIGH_READY:
    LD A,(B_TARGET)
    OR A
    JR Z,B_COMMIT_ID_READY
    INC A
    LD (B_NEXT_ID),A
B_COMMIT_ID_READY:
    LD A,$FF
    LD (B_STAGE),A
    CALL B_RESTORE_CURRENT
    LD A,(B_TARGET)
    LD L,A
    LD H,0
    OR A
    RET
B_COMMIT_BAD:
    LD A,$FF
    LD (B_STAGE),A
    CALL B_RESTORE_CURRENT
    JP B_BAD
B_SELECT:
    CALL RES_FM_BUSY
    JP NZ,B_BUSY
    LD A,(B_STAGE)
    CP $FF
    JP NZ,B_BUSY
    CALL B_ID
    RET C
    LD D,A
    CALL B_PTR
    INC HL
    INC HL
    LD A,(HL)
    INC HL
    OR (HL)
    JP Z,B_BAD
    LD A,D
    LD (B_CURRENT),A
    CALL B_RESTORE_CURRENT
    LD A,(SONG_LOADED)
    OR A
    JP Z,B_BAD
    LD HL,0
    OR A
    RET
B_PLAY:
    CALL B_SELECT
    RET C
    JP RES_PLAY_CURRENT
B_RESTORE_CURRENT:
    LD A,(B_CURRENT)
    CALL B_PTR
    LD E,(HL)
    INC HL
    LD D,(HL)
    INC HL
    LD C,(HL)
    INC HL
    LD B,(HL)
    LD A,B
    OR C
    JR Z,B_NO_CURRENT
    LD (SONG_BYTES),BC
    EX DE,HL
    LD BC,$8400
    ADD HL,BC
    LD (B_BASE),HL
    EX DE,HL
    INC HL
    LD DE,C_FEATURES
    LD BC,C_VALIDATE-C_FEATURES
    LDIR
    CALL B_RELOCATE
    CALL C_USE_PACKED
    LD HL,(C_COUNT)
    LD (S_RECORDS),HL
    LD A,1
    LD (SONG_LOADED),A
    OR A
    RET
B_NO_CURRENT:
    XOR A
    LD (SONG_LOADED),A
    JP D_LEGACY
B_RELEASE_DEFAULT:
    CALL RES_FM_BUSY
    JP NZ,B_BUSY
    XOR A
    LD (B_TABLE+2),A
    LD (B_TABLE+3),A
    LD A,(B_NEXT_ID)
    CP 1
    JR NZ,B_RELEASE_DEFAULT_STATE
    CALL L_FREE
    RET C
    LD HL,0
    LD (B_USED),HL
B_RELEASE_DEFAULT_STATE:
    LD A,(B_CURRENT)
    OR A
    JR NZ,B_RELEASE_DEFAULT_OK
    XOR A
    LD (SONG_LOADED),A
    CALL D_LEGACY
B_RELEASE_DEFAULT_OK:
    JP B_OK
B_RELEASE:
    LD A,B
    OR C
    JP NZ,B_TRUNCATE
B_CLEAR:
    CALL RES_FM_BUSY
    JP NZ,B_BUSY
    CALL L_CHECK_ALL
    JP C,B_BUSY
    LD HL,B_TABLE
    LD DE,B_TABLE+1
    LD BC,255
    LD (HL),0
    LDIR
    LD A,$FF
    LD (B_STAGE),A
    LD A,1
    LD (B_NEXT_ID),A
    XOR A
    LD (B_CURRENT),A
    LD (SONG_LOADED),A
    LD HL,0
    LD (B_USED),HL
    CALL L_FREE
    RET C
    CALL D_LEGACY
    JP B_OK
B_INFO:
    LD A,B
    AND C
    CP $FF
    JR Z,B_COUNT
    CALL B_ID
    RET C
    CALL B_PTR
    INC HL
    INC HL
    LD E,(HL)
    INC HL
    LD D,(HL)
    EX DE,HL
    OR A
    RET
B_COUNT:
    LD A,(B_NEXT_ID)
    DEC A
    LD L,A
    LD H,0
    OR A
    RET
B_ID:
    LD A,B
    OR A
    JR NZ,B_BAD
    LD A,C
    CP 8
    JR NC,B_BAD
    OR A
    RET
B_PTR:
    LD L,A
    LD H,0
    ADD HL,HL
    ADD HL,HL
    ADD HL,HL
    ADD HL,HL
    ADD HL,HL
    LD BC,B_TABLE
    ADD HL,BC
    RET
B_BAD:
    LD HL,$9001
    SCF
    RET
B_BUSY:
    LD HL,$9203
    SCF
    RET
B_FULL:
    LD HL,$9202
    SCF
    RET
B_OK:
    LD HL,0
    OR A
    RET
; Grow at most to three pool pages. A failed growth never frees live pages.
B_ENSURE:
    CALL L_CHECK_ALL
    RET C
    LD A,($3E0F)
    LD (B_OLD_SECOND),A
    CALL POOL_CAPTURE_MAPS
    LD HL,(B_END)
    LD DE,$1C01
    OR A
    SBC HL,DE
    JR C,B_ENSURE_OK
    LD A,($3E0F)
    CP $FF
    JR NZ,B_ENSURE_THIRD
    CALL L_ALLOCATE
    RET C
    LD ($3E0F),A
B_ENSURE_THIRD:
    LD HL,(B_END)
    LD DE,$3C01
    OR A
    SBC HL,DE
    JR C,B_ENSURE_OK
    LD A,($3E10)
    CP $FF
    JR NZ,B_ENSURE_OK
    CALL L_ALLOCATE
    JR C,B_ENSURE_ROLLBACK
    LD ($3E10),A
B_ENSURE_OK:
    OR A
    RET
B_ENSURE_ROLLBACK:
    LD A,(B_OLD_SECOND)
    CP $FF
    JR NZ,B_ENSURE_FAILED
    LD A,($3E0F)
    CALL L_RETURN_PAGE
    LD A,$FF
    LD ($3E0F),A
B_ENSURE_FAILED:
    SCF
    RET
POOL_CPU: DS 8
POOL_INDEX: DB 0
TRANSFER_BUFFER: DS 32
POOL_CAPTURE_MAPS:
    IN A,($B4)
    LD (POOL_INDEX),A
    XOR A
    OUT ($B4),A
    LD HL,POOL_CPU
    LD BC,$08B5
    INIR
    LD A,($3E0E)
    LD (POOL_CPU+1),A
    LD A,(POOL_INDEX)
    OUT ($B4),A
    RET
B_RELOCATE:
    LD IX,B_RELOCS
    LD B,B_RELOC_COUNT
B_RELOC_LOOP:
    LD E,(IX+0)
    LD D,(IX+1)
    LD A,(IX+2)
    LD HL,(B_BASE)
    ADD A,L
    LD L,A
    JR NC,B_RELOC_READY
    INC H
B_RELOC_READY:
    EX DE,HL
    LD (HL),E
    INC HL
    LD (HL),D
    LD DE,3
    ADD IX,DE
    DJNZ B_RELOC_LOOP
    RET
B_RELOCS:
    DW B_RELOC_0
    DB 0
    DW B_RELOC_1
    DB 0
    DW B_RELOC_2
    DB 4
    DW B_RELOC_3
    DB 14
    DW B_RELOC_4
    DB 12
    DW B_RELOC_5
    DB 0
    DW B_RELOC_6
    DB 6
    DW B_RELOC_7
    DB 8
    DW B_RELOC_8
    DB 10
    DW B_RELOC_9
    DB 0
    DW B_RELOC_10
    DB 16
    DW B_RELOC_11
    DB 16
B_RELOC_COUNT EQU 12
B_CODE_END:
