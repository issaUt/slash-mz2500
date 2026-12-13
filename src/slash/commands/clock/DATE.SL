#include "slash/APP.LIB"
VAR BYTE DIGITS[6], BYTE TEXT[];
VAR WORD HOUR, MINUTE, SECOND, YEAR, MONTH, DAY, LIMIT, I;

READ_CLOCK(KIND)
{
    ^HL = KIND;
    #ASM
    PUSH IX
    PUSH IY
    LD A,(_HL)
    LD DE,_V_DIGITS
    RST 18H
    DB 79H
    POP IY
    POP IX
    #END
}

DECIMAL(POS)
VAR WORD A, B;
{
    A=TEXT[POS]; B=TEXT[POS+1];
    IF ((A<48) OR (A>57) OR (B<48) OR (B>57)) { RETURN 65535; }
    RETURN ((A-48)*10+B-48);
}

PAIR(VALUE)
{
    STDOUT(VALUE/10+48); STDOUT(VALUE MOD 10+48);
}

STORE_PAIR(POS,VALUE)
{
    DIGITS[POS]=VALUE MOD 10; DIGITS[POS+1]=VALUE/10;
}

VALID_LENGTH()
{
    I=0;
    WHILE TEXT[I]!=0 { I=I+1; IF (I>8) { RETURN 0; } }
    RETURN I==8;
}
MAIN()
{
    IF (ARGC>2) { RETURN USAGE(); }
    IF (ARGC==2) {
        TEXT=ARGV[1];
        IF (VALID_LENGTH()==0) { RETURN USAGE(); }
        IF ((TEXT[2]!=45) OR (TEXT[5]!=45)) { RETURN USAGE(); }
        YEAR=DECIMAL(0); MONTH=DECIMAL(3); DAY=DECIMAL(6);
        IF ((YEAR>99) OR (MONTH<1) OR (MONTH>12) OR (DAY<1)) { RETURN USAGE(); }
        LIMIT=31;
        IF ((MONTH==4) OR (MONTH==6) OR (MONTH==9) OR (MONTH==11)) { LIMIT=30; }
        IF (MONTH==2) { LIMIT=28; IF ((YEAR MOD 4)==0) { LIMIT=29; } }
        IF (DAY>LIMIT) { RETURN USAGE(); }
        STORE_PAIR(0,DAY); STORE_PAIR(2,MONTH); STORE_PAIR(4,YEAR); READ_CLOCK(5);
        // RTC has no century: the weekday convention is explicitly 2000..2099.
        // Days since 2000-01-01 (Saturday), including previous leap years.
        I=0;
        WHILE I<MONTH-1 {
            I=I+1; LIMIT=31;
            IF ((I==4) OR (I==6) OR (I==9) OR (I==11)) { LIMIT=30; }
            IF (I==2) { LIMIT=28; IF ((YEAR MOD 4)==0) { LIMIT=29; } }
            DAY=DAY+LIMIT;
        }
        ^HL=(YEAR*365+(YEAR+3)/4+DAY+5) MOD 7;
        #ASM
        PUSH IX
        PUSH IY
        LD HL,(_HL)
        LD E,L
        LD A,7
        RST 18H
        DB 79H
        POP IY
        POP IX
        #END
    }
    READ_CLOCK(4);
    PAIR(DIGITS[5]*10+DIGITS[4]); STDOUT(45);
    PAIR(DIGITS[3]*10+DIGITS[2]); STDOUT(45);
    PAIR(DIGITS[1]*10+DIGITS[0]); PRINT(/); RETURN 0;
}
USAGE()
{
    STDERR_ON(); PRINT("usage: date [YY-MM-DD] (2000..2099 weekday)",/); STDERR_OFF(); RETURN 2;
}
