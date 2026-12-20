#include "SLASH_COMMAND.LIB"
VAR BYTE OPTION[];
VAR WORD MODE;
MAIN()
{
    IF (ARGC>2) { RETURN USAGE(); }
    IF (ARGC==2) {
        OPTION=ARGV[1];
        IF (((OPTION[0]!=48) AND (OPTION[0]!=49)) OR (OPTION[1]!=0)) { RETURN USAGE(); }
        MODE=OPTION[0]-48;
        APPLY_MODE();
    }
    IF (MEM[$060C]!=0) {
        IF ((MEM[$05ED] AND 1)!=0) { PRINT("KMODE 1 (Shift-JIS; kanji input needs SCROLL 0)",/); }
        ELSE { PRINT("KMODE 1 (Shift-JIS)",/); }
    }
    ELSE { PRINT("KMODE 0 (ANK / semigraphics)",/); }
    RETURN 0;
}
APPLY_MODE()
{
    #ASM
    PUSH IX
    PUSH IY
    LD HL,(05E2H)
    PUSH HL
    LD A,(_V_MODE)
    LD C,0
    RST 18H
    DB 66H
    ; スムース時は表示コードだけ変更。変換用の部分ウインドウは設定しない。
    LD A,(05EDH)
    AND 1
    JR Z,KM_LINE
    POP HL
    JR KM_CURSOR
KM_LINE:
    LD A,(05E8H)
    INC A
    LD E,A
    LD A,(05E9H)
    LD D,A
    LD A,(_V_MODE)
    OR A
    JR NZ,KM_WINDOW
    INC D
KM_WINDOW:
    PUSH DE
    LD HL,0
    RST 18H
    DB 6DH
    POP DE
    POP HL
    LD A,H
    CP D
    JR C,KM_CURSOR
    LD H,D
    DEC H
KM_CURSOR:
    RST 18H
    DB 6FH
    POP IY
    POP IX
    #END
}
USAGE()
{
    STDERR_ON(); PRINT("usage: kmode [0|1]",/); STDERR_OFF(); RETURN 2;
}
