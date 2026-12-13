; ABI1.3: one resident 1KB effect. Only FM2 writes, no shared mode changes.
; Upload invalidates the previous inactive effect. No application pointer retained.
FX_DIAG_BUSY: DB 0
FX_READY: DB 0
FX_EXPECTED: DW 0
FX_RECEIVED: DW 0
FX_BEGIN:
    LD A,(F_ACTIVE)
    OR A
    JP NZ,RES_BUSY
    LD A,B
    CP 4
    JP C,FX_BEGIN_SIZE
    JP NZ,RES_BUSY
    LD A,C
    OR A
    JP NZ,RES_BUSY
FX_BEGIN_SIZE:
    LD A,B
    OR A
    JR NZ,FX_BEGIN_OK
    LD A,C
    CP 12
    JP C,RES_BUSY
FX_BEGIN_OK:
    LD A,C
    AND 3
    JP NZ,RES_BUSY
    LD (FX_EXPECTED),BC
    LD HL,0
    LD (FX_RECEIVED),HL
    LD A,0
    LD (FX_READY),A
    OR A
    RET
FX_APPEND:
    LD (FX_SOURCE),DE
    LD A,(F_ACTIVE)
    OR A
    JP NZ,RES_BUSY
    LD A,(FX_READY)
    OR A
    JP NZ,RES_BUSY
    LD A,B
    OR A
    JP NZ,RES_BUSY
    LD A,C
    OR A
    JP Z,RES_BUSY
    CP 33
    JP NC,RES_BUSY
    LD A,D
    CP $20
    JP C,RES_BUSY
    PUSH DE
    POP HL
    ADD HL,BC
    JP C,RES_BUSY
    LD HL,(FX_RECEIVED)
    ADD HL,BC
    PUSH HL
    LD DE,(FX_EXPECTED)
    OR A
    SBC HL,DE
    POP HL
    JP C,FX_APPEND_FITS
    JP NZ,RES_BUSY
FX_APPEND_FITS:
    ; Recover input DE from a dedicated saved copy (no map changes here).
    LD (FX_RECEIVED),HL
    OR A
    SBC HL,BC
    LD DE,FX_BUFFER
    ADD HL,DE
    EX DE,HL
    LD HL,(FX_SOURCE)
    LDIR
    LD HL,(FX_RECEIVED)
    OR A
    RET
FX_SOURCE: DW 0
FX_COMMIT:
    LD A,(F_ACTIVE)
    OR A
    JP NZ,RES_BUSY
    LD HL,(FX_RECEIVED)
    LD DE,(FX_EXPECTED)
    OR A
    SBC HL,DE
    JP NZ,RES_BUSY
    LD HL,(FX_EXPECTED)
    LD DE,12
    OR A
    SBC HL,DE
    JP C,RES_BUSY
    LD HL,FX_BUFFER
    LD DE,F_MAGIC
    LD B,4
FX_MAGIC_LOOP:
    LD A,(DE)
    CP (HL)
    JP NZ,RES_BUSY
    INC HL
    INC DE
    DJNZ FX_MAGIC_LOOP
    LD HL,(FX_EXPECTED)
    LD DE,8
    OR A
    SBC HL,DE
    SRL H
    RR L
    SRL H
    RR L
    LD (F_RECORDS),HL
    LD DE,(FX_BUFFER+4)
    OR A
    SBC HL,DE
    JP NZ,RES_BUSY
    LD HL,(FX_BUFFER+6)
    LD DE,50
    OR A
    SBC HL,DE
    JP NZ,RES_BUSY
    LD A,1
    LD (FX_READY),A
    LD HL,(FX_EXPECTED)
    OR A
    RET
FX_PLAY:
    CALL FX_CHECK_BGM
    RET C
    LD A,(FX_DIAG_BUSY)
    OR A
    JP NZ,RES_BUSY
    LD A,(FX_READY)
    OR A
    JP Z,RES_BUSY
    CALL F_START
    RET C
    JP RES_SYNC
FX_STOP:
    CALL FX_CHECK_BGM
    RET C
    CALL F_STOP
    RET C
    JP RES_SYNC
FX_RELEASE:
    LD A,(F_ACTIVE)
    OR A
    JP NZ,RES_BUSY
    XOR A
    LD (FX_READY),A
    LD HL,0
    LD (FX_EXPECTED),HL
    LD (FX_RECEIVED),HL
    RET
FX_STATUS:
    LD A,(F_ACTIVE)
    LD L,A
    LD A,(F_ERROR_CODE)
    LD H,A
    XOR A
    RET

; A three-channel BGM owns FM2 too; legacy effects may not key it off.
FX_CHECK_BGM:
    LD A,(Z_PAUSED)
    OR A
    RET NZ
FX_CHECK_CURRENT:
    LD A,(C_FEATURES)
    AND 8
    RET Z
    LD A,(SONG_MODE)
    OR A
    RET Z
    LD A,(S_ACTIVE)
    OR A
    RET Z
    LD A,(C_PACKED)
    OR A
    JR NZ,FX_MULTI_RESERVED
    LD A,(S_FORMAT)
    CP 2
    JR C,FX_BGM_SAFE
    SCF
    RET
FX_BGM_SAFE:
    OR A
    RET

FX_MULTI_RESERVED:
    SCF
    RET
