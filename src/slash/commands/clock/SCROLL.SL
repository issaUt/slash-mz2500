#include "SLASH_COMMAND.LIB"
VAR BYTE OPTION[];
VAR WORD MODE, INIT_FLAGS;
MAIN()
{
    IF (ARGC>2) { RETURN USAGE(); }
    IF (ARGC==2) {
        OPTION=ARGV[1];
        IF (((OPTION[0]!=48) AND (OPTION[0]!=49)) OR (OPTION[1]!=0)) { RETURN USAGE(); }
        MODE=OPTION[0]-48;
        INIT_FLAGS=0;
        IF (MEM[$05E8]==39) { INIT_FLAGS=1; }
        IF (MEM[$05E9]==19) { INIT_FLAGS=INIT_FLAGS+2; }
        IF (MEM[$05E9]==11) { INIT_FLAGS=INIT_FLAGS+4; }
        IF (MEM[$0610]!=0) { INIT_FLAGS=INIT_FLAGS+8; }
        IF (MODE!=0) { INIT_FLAGS=INIT_FLAGS+16; }
        APPLY_SCROLL();
        IF ((MODE!=0) AND ((MEM[$05ED] AND 1)==0)) {
            STDERR_ON(); PRINT("scroll: smooth mode unavailable in this display mode",/); STDERR_OFF(); RETURN 2;
        }
    }
    IF ((MEM[$05ED] AND 1)!=0) { PRINT("SCROLL 1 (smooth; kanji input unavailable)",/); }
    ELSE { PRINT("SCROLL 0 (line)",/); }
    RETURN 0;
}
APPLY_SCROLL()
{
    #ASM
    PUSH IX
    PUSH IY
    LD A,(_V_INIT_FLAGS)
    OR A
    RST 18H
    DB 64H
    LD A,(05EDH)
    AND 1
    JR NZ,SC_DONE
    LD A,(060CH)
    OR A
    JR Z,SC_DONE
    LD A,(05E8H)
    INC A
    LD E,A
    LD A,(05E9H)
    LD D,A
    LD HL,0
    RST 18H
    DB 6DH
SC_DONE:
    POP IY
    POP IX
    #END
}
USAGE()
{
    STDERR_ON(); PRINT("usage: scroll [0|1] (setting clears text screen)",/); STDERR_OFF(); RETURN 2;
}
