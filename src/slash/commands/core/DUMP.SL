#include "slash/APP.LIB"
#include "SLASH_COMMON_READER.LIB"



VAR BYTE SOURCE[], BYTE BUFFER[], BYTE ROW[15];
VAR WORD ERROR, SKIP_BYTES, LIMIT, AT, USED, I, STATUS, NUMBER;
VAR WORD MODE, BLOCK_ID, NO_PAGE, PAGE_ROWS, STOPPED, LEFT_BYTES, ARG_POS, J, ROW_AT;
MAIN()
{
 // SDK STD_START already parsed arguments and removed stdout redirection.
    NO_PAGE = 0; PAGE_ROWS = 0; STOPPED = 0; MODE = 0;
    ARG_POS = 1;
    WHILE ARG_POS < ARGC {
        IF (TEXT_EQUALS(ARGV[ARG_POS], "-n")) {
            NO_PAGE = 1; J = ARG_POS;
            WHILE J < ARGC - 1 { ARGV[J] = ARGV[J + 1]; J = J + 1; }
            ARGC = ARGC - 1;
        } ELSE { ARG_POS = ARG_POS + 1; }
    }
    IF (ARGC < 2) { USAGE(); RETURN 2; }
    SKIP_BYTES = 0; LIMIT = 256; BUFFER = $C000; ARG_POS = 2;
    SOURCE = ARGV[1];
    IF (TEXT_EQUALS(SOURCE, "-m")) { MODE = 1; }
    IF (TEXT_EQUALS(SOURCE, "-b")) { MODE = 2; }
    IF (MODE != 0) {
        IF (ARGC < 3) { USAGE(); RETURN 2; }
        IF (PARSE_NUMBER(ARGV[2]) == 0) { USAGE(); RETURN 2; }
        IF (MODE == 1) { SKIP_BYTES = NUMBER; }
        ELSE { BLOCK_ID = NUMBER; }
        ARG_POS = 3;
    }
    IF (MODE != 1) {
        IF (ARGC > ARG_POS) {
            IF (PARSE_NUMBER(ARGV[ARG_POS]) == 0) { USAGE(); RETURN 2; }
            SKIP_BYTES = NUMBER; ARG_POS = ARG_POS + 1;
        }
    }
    IF (ARGC > ARG_POS) {
        IF (PARSE_NUMBER(ARGV[ARG_POS]) == 0) { USAGE(); RETURN 2; }
        LIMIT = NUMBER; ARG_POS = ARG_POS + 1;
    }
    IF (ARGC != ARG_POS) { USAGE(); RETURN 2; }
    IF (MODE != 0) { RETURN MEMORY_DUMP(); }
    IF (VALID_NAME(SOURCE) == 0) { USAGE(); RETURN 2; }
    CHECK_BUFFER();
    IF (^HL == 0) { SLERR_DIAG(12,"dump",2); RETURN 1; }
    RETURN DUMP_SOURCE();
}

USAGE()
{
    PRINT("dump [-n] file [offset [count]]",/);
    PRINT("dump [-n] -m address [count]",/);
    PRINT("dump [-n] -b block [offset [count]]",/);
    PRINT("numbers: decimal or 0xHEX; -n: no paging",/);
}
REPORT_ERROR() { SLERR_API_DIAG(1,"dump",ERROR); }
TEXT_EQUALS(BYTE TEXT[], BYTE EXPECTED[])
VAR WORD N;
{
    N = 0;
    WHILE TEXT[N] == EXPECTED[N] {
        IF (TEXT[N] == 0) { RETURN 1; }
        N = N + 1;
    }
    RETURN 0;
}
PARSE_NUMBER(BYTE TEXT[])
VAR WORD N, DIGIT, BASE;
{
    N = 0; NUMBER = 0; BASE = 10;
    IF ((TEXT[0] == $30) AND ((TEXT[1] == $78) OR (TEXT[1] == $58))) { BASE = 16; N = 2; }
    IF (TEXT[N] == 0) { RETURN 0; }
    WHILE TEXT[N] != 0 {
        DIGIT = TEXT[N];
        IF ((DIGIT >= $30) AND (DIGIT <= $39)) { DIGIT = DIGIT - $30; }
        ELSE IF ((DIGIT >= $41) AND (DIGIT <= $46)) { DIGIT = DIGIT - $41 + 10; }
        ELSE IF ((DIGIT >= $61) AND (DIGIT <= $66)) { DIGIT = DIGIT - $61 + 10; }
        ELSE { RETURN 0; }
        IF (DIGIT >= BASE) { RETURN 0; }
        IF (BASE == 10) {
            IF ((NUMBER > 6553) OR ((NUMBER == 6553) AND (DIGIT > 5))) { RETURN 0; }
        } ELSE { IF (NUMBER > 4095) { RETURN 0; } }
        NUMBER = NUMBER * BASE + DIGIT; N = N + 1;
    }
    RETURN 1;
}
PAGE_READY()
VAR WORD KEY_VALUE;
{
    IF ((NO_PAGE != 0) OR (PAGE_ROWS < 16)) { RETURN 1; }
    PRINT("-- more -- (key: next, q/Esc: quit)");
    KEY_VALUE = INKEY(1);
    PRINT(/); PAGE_ROWS = 0;
    IF ((KEY_VALUE == $71) OR (KEY_VALUE == $51) OR (KEY_VALUE == $1B)) {
        STOPPED = 1; RETURN 0;
    }
    RETURN 1;
}
MEMORY_DUMP()
{
    IF (MODE == 2) {
        IF ((BLOCK_ID > 47) OR (SKIP_BYTES > 8191)) {
            PRINT("dump: block 0..47, offset 0..8191",/); RETURN 2;
        }
        IF (LIMIT > 8192 - SKIP_BYTES) { LIMIT = 8192 - SKIP_BYTES; }
        PRINT("physical block ", BLOCK_ID, " (",HEX2$(BLOCK_ID),"h)",/);
    } ELSE {
        IF (SKIP_BYTES != 0) {
            IF (LIMIT > (0 - SKIP_BYTES)) { LIMIT = 0 - SKIP_BYTES; }
        }
        PRINT("CPU memory (dump running)",/);
    }
    AT = SKIP_BYTES; LEFT_BYTES = LIMIT;
    WHILE LEFT_BYTES != 0 {
        IF (PAGE_READY() == 0) { EXIT; }
        USED = LEFT_BYTES;
        IF (USED > 16) { USED = 16; }
        IF (MODE == 2) { READ_BLOCK_ROW(); }
        ELSE {
            BUFFER = AT;
            FOR I = 0 TO USED - 1 { ROW[I] = BUFFER[I]; }
        }
        SHOW_ROW(AT);
        AT = AT + USED; LEFT_BYTES = LEFT_BYTES - USED;
    }
    RETURN 0;
}
// 窓6だけを一時変更する。コード/WORK/スタックはこの窓の外。
// IOCSやキー入力はマップ復元後に呼び、ソフトマップは変更しない。
READ_BLOCK_ROW()
{
    #ASM
    LD A,I
    PUSH AF
    DI
    IN A,(0B4H)
    PUSH AF
    LD A,6
    OUT (0B4H),A
    IN A,(0B5H)
    PUSH AF
    ; B5h読出しは選択窓を次へ進めるので窓6を再指定する。
    LD A,6
    OUT (0B4H),A
    LD A,(_V_BLOCK_ID)
    OUT (0B5H),A
    LD HL,(_V_AT)
    LD DE,0C000H
    ADD HL,DE
    LD DE,_V_ROW
    LD BC,(_V_USED)
    LDIR
    LD A,6
    OUT (0B4H),A
    POP AF
    OUT (0B5H),A
    POP AF
    OUT (0B4H),A
    POP AF
    JP PO,DP_BLOCK_DONE
    EI
DP_BLOCK_DONE:
    #END
}
SHOW_ROW(ADDRESS)
{
    PRINT(HEX4$(ADDRESS),"  ");
    FOR I = 0 TO 15 {
        IF (I == 8) { PRINT(" "); }
        IF (I < USED) { PRINT(HEX2$(ROW[I])," "); } ELSE { PRINT("   "); }
    }
    PRINT(" |");
    FOR I = 0 TO USED - 1 {
        IF (I == 8) { PRINT(" "); }
        IF ((ROW[I] >= $20) AND (ROW[I] <= $7E)) { EMIT_TEXT(ROW[I]); }
        ELSE { PRINT("."); }
    }
    PRINT("|",/); PAGE_ROWS = PAGE_ROWS + 1;
}
EMIT_TEXT(CH) { STDOUT(CH); }
VALID_NAME(BYTE NAME[])
VAR WORD N;
{
    N = 0;
    WHILE NAME[N] != 0 {
        IF ((NAME[N] == $2A) OR (NAME[N] == $3F)) { RETURN 0; }
        N = N + 1;
    }
    IF (N == 0) { RETURN 0; }
    RETURN ((NAME[N - 1] != $2F) AND (NAME[N - 1] != $3A));
}

CHECK_BUFFER()
{
    #ASM
    LD HL,DP_CPU
    LD BC,08B5H
    XOR A
    OUT (0B4H),A
    INIR
    LD HL,0
    LD (_HL),HL
    LD A,(DP_CPU+6)
    AND 3FH
    CP 30H
    JR NC,DP_MAP_END
    LD D,A
    LD L,A
    LD H,0
    LD BC,0540H
    ADD HL,BC
    LD A,(HL)
    CP 0D9H
    JR NZ,DP_MAP_END
    LD HL,DP_CPU
    LD B,8
    LD C,0
DP_MAP_SCAN:
    LD A,C
    CP 6
    JR Z,DP_MAP_NEXT
    LD A,(HL)
    AND 3FH
    CP D
    JR Z,DP_MAP_END
DP_MAP_NEXT:
    INC HL
    INC C
    DJNZ DP_MAP_SCAN
    LD HL,1
    LD (_HL),HL
DP_MAP_END:
    JP DP_MAP_DATA_END
DP_CPU: DS 8
DP_MAP_DATA_END:
    #END
}

// One raw source API for IOCS OBJ/BTX/BSD/BRD and HOST. Display stays device-neutral.
DUMP_SOURCE()
VAR WORD N,INDEX;
{
 ERROR=SLSRC_OPEN(SOURCE);
 IF (ERROR!=0) { SLERR_API_DIAG(1,"dump",ERROR);RETURN 1; }
 IF ((SLSRC_SIZE_HI==0) AND (SKIP_BYTES>=SLSRC_SIZE_LO)) { SLSRC_CLOSE();RETURN 0; }
 ERROR=SLSRC_SEEK(SKIP_BYTES,0);AT=SKIP_BYTES;LEFT_BYTES=LIMIT;USED=0;
 WHILE (ERROR==0) AND (LEFT_BYTES!=0) {
  IF (PAGE_READY()==0) { EXIT; }
  N=LEFT_BYTES;IF (N>256) { N=256; }
  ERROR=SLSRC_READ(BUFFER,N);IF (ERROR!=0) { EXIT; }
  N=SLSRC_COUNT;IF (N==0) { EXIT; }
  INDEX=0;
  WHILE INDEX<N {
   ROW[USED]=BUFFER[INDEX];USED=USED+1;INDEX=INDEX+1;
   AT=AT+1;LEFT_BYTES=LEFT_BYTES-1;
   IF (USED==16) { SHOW_ROW(AT-16);USED=0; }
   IF ((USED==0) AND (INDEX<N)) { IF (PAGE_READY()==0) { EXIT; } }
  }
  IF (STOPPED!=0) { EXIT; }
  IF (SLSRC_EOF!=0) { EXIT; }
 }
 IF (USED!=0) { SHOW_ROW(AT-USED); }
 STATUS=SLSRC_CLOSE();IF (ERROR==0) { ERROR=STATUS; }
 IF (ERROR!=0) { SLERR_API_DIAG(1,"dump",ERROR);RETURN 1; }
 RETURN 0;
}
