; slash MZ-2500 IOCS transaction. Single active call, writable resident workspace.
; HL = procedure. A = 0 on RET or IOCS error number, Z follows A.
; A non-local error may leave arbitrary frames and either register set active.
N_TRY:
    LD A,I
    DI
    PUSH AF
    PUSH IY
    PUSH IX
    EX AF,AF'
    PUSH AF
    EX AF,AF'
    EXX
    PUSH HL
    PUSH DE
    PUSH BC
    EXX
    LD DE,(059EH)
    PUSH DE
    LD (GUARD_ANCHOR),SP
    PUSH HL

; Preserve all three software maps before publishing the eight hardware pages.
    LD HL,0570H
    LD DE,GUARD_TABLE
    LD BC,24
    LDIR
    LD DE,N_TRY_CPU
    LD HL,0570H
    LD B,8
    XOR A
    OUT (0B4H),A
GUARD_SAMPLE:
    IN A,(0B5H)
    LD (DE),A
    LD (HL),A
    INC DE
    INC HL
    DJNZ GUARD_SAMPLE
    LD HL,N_TRY_ERROR
    LD (059EH),HL
    POP HL
    EI
    CALL GUARD_INVOKE
    XOR A
N_TRY_ERROR:
    DI
    LD SP,(GUARD_ANCHOR)
    POP HL
    LD (059EH),HL
    PUSH AF
    LD DE,0570H
    LD HL,GUARD_TABLE
    LD BC,24
    LDIR
    LD B,8
    LD HL,N_TRY_CPU
    XOR A
    OUT (0B4H),A
GUARD_APPLY:
    LD A,(HL)
    OUT (0B5H),A
    INC HL
    DJNZ GUARD_APPLY
    POP AF
    LD C,A
    EXX
    POP BC
    POP DE
    POP HL
    EXX
    EX AF,AF'
    POP AF
    EX AF,AF'
    POP IX
    POP IY
    POP AF
    LD A,C
    JP PO,GUARD_RETURN
    EI
GUARD_RETURN:
    OR A
    RET
GUARD_INVOKE:
    JP (HL)
GUARD_ANCHOR: DW 0
GUARD_TABLE: DS 24
N_TRY_CPU: DS 8

