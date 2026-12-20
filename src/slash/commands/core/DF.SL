#include "SLASH_COMMAND.LIB"
VAR BYTE DF_DEVICE[31], BYTE DF_TEXT[];
VAR WORD DF_N, DF_I, DF_ARG, DF_ERROR, DF_FREE, DF_UNSUPPORTED, DF_FAILED, DF_CURRENT_LENGTH;

MAIN()
{
    PRINT("DEVICE          FREE (KiB)",/);
    IF (ARGC == 1) {
        DF_CURRENT(); DF_TEXT = ^HL; DF_N = 0;
        WHILE (DF_N < DF_CURRENT_LENGTH) AND (DF_N < 31) {
            DF_DEVICE[DF_N] = DF_TEXT[DF_N]; DF_N = DF_N + 1;
            IF (DF_DEVICE[DF_N - 1] == $3A) { EXIT; }
        }
        IF ((DF_N == 0) OR (DF_DEVICE[DF_N - 1] != $3A)) {
            PRINT("df: current device unavailable",/); RETURN 1;
        }
        DF_DEVICE[DF_N] = 0; DF_SHOW();
    } ELSE {
        FOR DF_ARG = 1 TO ARGC - 1 {
            DF_TEXT = ARGV[DF_ARG]; DF_N = 0;
            WHILE DF_TEXT[DF_N] != 0 {
                IF (DF_N >= 31) { EXIT; }
                DF_DEVICE[DF_N] = DF_TEXT[DF_N]; DF_N = DF_N + 1;
            }
            DF_DEVICE[DF_N] = 0;
            IF (DF_VALID() == 0) { PRINT("usage: df [device: ...]",/); RETURN 2; }
            DF_SHOW();
        }
    }
    RETURN DF_FAILED;
}

DF_VALID()
{
    IF ((DF_N < 2) OR (DF_N >= 31) OR (DF_DEVICE[DF_N - 1] != $3A)) { RETURN 0; }
    FOR DF_I = 0 TO DF_N - 2 {
        IF (((DF_DEVICE[DF_I] < $30) OR (DF_DEVICE[DF_I] > $39)) AND
            ((DF_DEVICE[DF_I] < $41) OR (DF_DEVICE[DF_I] > $5A)) AND
            ((DF_DEVICE[DF_I] < $61) OR (DF_DEVICE[DF_I] > $7A))) { RETURN 0; }
    }
    RETURN 1;
}

DF_SHOW()
{
    DF_UNSUPPORTED = 0; DF_FREE = 0;
    DF_PREPARE(); IOCS_TRY(); DF_ERROR = ^HL;
    FOR DF_I = 0 TO DF_N - 1 { DF_EMIT(DF_DEVICE[DF_I]); }
    DF_I = DF_N;
    WHILE DF_I < 16 { PRINT(" "); DF_I = DF_I + 1; }
    IF (DF_ERROR != 0) { PRINT("IOCS error ", HEX2$(DF_ERROR),/); DF_FAILED = 1; }
    ELSE IF (DF_UNSUPPORTED != 0) { PRINT("not supported",/); DF_FAILED = 1; }
    ELSE { PRINT(DF_FREE,/); }
}

DF_CURRENT()
{
    #ASM
    PUSH IX
    PUSH IY
    RST 18H
    DB 2AH
    LD (_HL),DE
    LD L,B
    LD H,0
    LD (_V_DF_CURRENT_LENGTH),HL
    POP IY
    POP IX
    #END
}

DF_PREPARE()
{
    #ASM
    LD HL,_V_DF_DEVICE
    LD DE,0A01H
    LD B,32
DF_STAGE:
    LD A,(HL)
    LD (DE),A
    INC HL
    INC DE
    OR A
    JR Z,DF_STAGED
    DJNZ DF_STAGE
DF_STAGED:
    LD HL,DF_OP
    LD (_HL),HL
    JP DF_PREPARED
DF_OP:
    LD DE,0A01H
    LD A,(_V_DF_N)
    LD B,A
    RST 18H
    DB 2CH
    XOR A
    RST 18H
    DB 42H
    ; DEVF returns KiB in BC; this IOCS preserves the caller's DE/HL.
    LD (_V_DF_FREE),BC
    LD HL,0
    JR NC,DF_SUPPORTED
    INC HL
DF_SUPPORTED:
    LD (_V_DF_UNSUPPORTED),HL
    RST 18H
    DB 43H
    RET
DF_PREPARED:
    #END
}

DF_EMIT(CH)
{
    ^HL = CH;
    #ASM
    LD HL,(_HL)
    LD A,L
    INCLUDE "SLASH_COMMAND_CHAR.INC"
    #END
}
