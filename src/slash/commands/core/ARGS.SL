#include "slash/APP.LIB"
#include "ENV.LIB"

VAR BYTE ARG_TEXT[];
VAR WORD I, J;

MAIN()
{
    IF (ARGC == 3) {
        ARG_TEXT = ARGV[1];
        IF ((ARG_TEXT[0] == $2D) AND (ARG_TEXT[1] == $2D) AND (ARG_TEXT[2] == $65) AND
            (ARG_TEXT[3] == $6E) AND (ARG_TEXT[4] == $76) AND (ARG_TEXT[5] == 0)) {
            ARG_TEXT = GETENV(ARGV[2]);
            IF (ARG_TEXT == 0) { PRINT("env: not defined",/); RETURN 1; }
            J = 0;
            WHILE ARG_TEXT[J] != 0 { EMIT_ARG(ARG_TEXT[J]); J = J + 1; }
            PRINT(/); RETURN 0;
        }
    }
    PRINT("ARGC=", ARGC,/);
    FOR I = 0 TO ARGC - 1 {
        PRINT("ARGV[", I, "]=[");
        ARG_TEXT = ARGV[I];
        J = 0;
        WHILE ARG_TEXT[J] != 0 { EMIT_ARG(ARG_TEXT[J]); J = J + 1; }
        PRINT("]",/);
    }
    RETURN 0;
}

EMIT_ARG(CH)
{
    ^HL = CH;
    #ASM
    LD HL,(_HL)
    LD A,L
    RST 18H
    DB 04H
    #END
}
