ORG $4000
WORK $2800

#include "IOCS_TRY.LIB"
#include "LOADER.LIB"

CONST LINE_LIMIT = 127;
VAR BYTE LINEBUF[127];
VAR WORD LINE_LENGTH, CMD_START, CMD_LENGTH, ARG_START, ARG_LENGTH, POS;
VAR WORD RESULT_CODE, APP_EXIT, COOKIE, PARENT_PRESENT;
VAR BYTE PATHBUF[63], BYTE CANDIDATE[63];
VAR WORD PATHLEN, SEARCH_POS, PART_START, PART_LEN, OUT_LEN, Q, FOUND;
VAR BYTE PWD_PTR[];
VAR BYTE SHELL_GUARD[255];
VAR WORD GUARD_INDEX;
VAR BYTE TOKENS[127];
VAR WORD TOKEN_OFF[7], TOKEN_LEN[7], SHELL_ARGC, TOKEN_USED, QUOTED, CH;
VAR BYTE CALLDATA[], BYTE CALLMETA[];
VAR WORD ARG_INDEX, ARG_POINTER;
VAR BYTE TOKEN_QUOTED[7];
VAR WORD REDIR_REQUEST,REDIR_I, SHELL_EXIT;

VAR BYTE ER_NOTE[], BYTE ER_PREFIX[], BYTE ER_COMMAND[17];
VAR WORD ER_ACTIVE,ER_SAVED_EXIT,ER_SAVED_RESULT,ER_DOMAIN,ER_NUMBER,ER_N,ER_DIV,ER_DIGIT,ER_STARTED,ER_HANDLED;

#include "ENVSH.LIB"
#include "STARTUP.LIB"
#include "SCREEN.LIB"
#include "NATIVE_APP.LIB"

MAIN()
{
    COOKIE = $5AA5;
    PARENT_PRESENT = CHECK_PARENT();
    SHELL24_INIT();
    ENV_INIT();
    ER_ACTIVE=0;
    PATHBUF[0] = $2E;
    PATHBUF[1] = 0;
    PATHLEN = 1;
    FOR GUARD_INDEX = 0 TO 255 { SHELL_GUARD[GUARD_INDEX] = GUARD_INDEX XOR $A5; }
    SCREEN_START();
    IF (PARENT_PRESENT == 0) { LARGE_REPORT(); }
    PRINT("slash @SLASH_VERSION@ / startup RC",/);
    #ASM
    LD HL,1
    LD (_V_SHELL_ARGC),HL
    LD (_V_TOKEN_USED),HL
    #END
    RUN_EXTERNAL("slashkrn");
    IF ((RESULT_CODE OR APP_EXIT)==0) { RC_START(); }
    WHILE 1 {
        FOR GUARD_INDEX = 0 TO 255 {
            IF (SHELL_GUARD[GUARD_INDEX] != (GUARD_INDEX XOR $A5)) {
                PRINT("slash: upper WORK damaged",/); RETURN;
            }
        }
        IF (SHELL24_CHECK() == 0) { PRINT("slash: resident page damaged",/); RETURN; }
        SHOW_PROMPT();
        // IOCSの行編集を使う。127バイト超は切捨て実行せず、行全体を拒否する。
        LINE_LENGTH = READ_COMMAND(LINEBUF);
        IF (LINE_LENGTH == $FFFF) {
            PRINT(/,"cancelled",/);
            CONTINUE;
        }
        IF (LINE_LENGTH > LINE_LIMIT) {
            PRINT("line too long (max 127 bytes)",/);
            CONTINUE;
        }
        EXECUTE_COMMAND();
        IF (SHELL_EXIT != 0) { RETURN; }
    }
}

EXECUTE_COMMAND()
{
        IF (PARSE_LINE() == 0) { RETURN; }
        IF (SHELL_ARGC == 0) { RETURN; }
        IF (REDIR_PARSE()==0) { RETURN; }
        CMD_START = TOKEN_OFF[0];
        CMD_LENGTH = TOKEN_LEN[0];
        ARG_START = 0;
        ARG_LENGTH = 0;
        IF (SHELL_ARGC > 1) { ARG_START = TOKEN_OFF[1]; ARG_LENGTH = TOKEN_LEN[1]; }
        IF (REDIR_REQUEST != 0) { RUN_EXTERNAL(TOKENS+CMD_START); RETURN; }
        IF (MATCH_TOKEN(CMD_START, CMD_LENGTH, "rc")) {
            IF (RC_ACTIVE != 0) { PRINT("rc: recursive invocation rejected",/); }
            ELSE IF (SHELL_ARGC != 1) { PRINT("usage: rc (restore SET lines)",/); }
            ELSE { RC_MODE = 1; RC_RUN(); }
        } ELSE IF (MATCH_TOKEN(CMD_START, CMD_LENGTH, "help")) {
            IF (SHELL_ARGC != 1) {
                PRINT("usage: help",/);
            } ELSE {
                PRINT("help | history | run [file] | run40 file",/);
                PRINT("ls [path] | cd path | pwd | cat file",/);
                PRINT("cp src dst | mv src dst | rm pattern",/);
                PRINT("mkdir path | rmdir path | attr | drvfile",/);
                PRINT("set | path | rc | emconf | emstat | format",/);
                PRINT("algoinst srcFD dest | iocsinst [srcFD] dest | iocsstat",/);
                PRINT("algo calc|editor|calendar|color|directory (register)",/);
                PRINT("cls | width 40/80 | cgen 0/1",/);

                PRINT("ALGO key  select registered app",/);
                PRINT("exit  return to parent",/);
            }
        } ELSE IF (MATCH_TOKEN(CMD_START, CMD_LENGTH, "history")) {
            IF (SHELL_ARGC != 1) { PRINT("usage: history",/); }
            ELSE { HISTORY_SHOW(); }
        } ELSE IF (MATCH_TOKEN(CMD_START, CMD_LENGTH, "exit")) {
            IF (SHELL_ARGC != 1) {
                PRINT("usage: exit",/);
            } ELSE {
                IF (PARENT_PRESENT == 0) {
                    PRINT("exit: no parent to return to",/);
                    RETURN;
                }
                PRINT("slash: bye",/);
                SHELL_EXIT = 1; RETURN;
            }
        } ELSE IF (MATCH_TOKEN(CMD_START, CMD_LENGTH, "run")) {
            IF ((SHELL_ARGC == 1) OR
                ((SHELL_ARGC == 2) AND MATCH_TOKEN(ARG_START, ARG_LENGTH, "demo"))) {
                RUN_DEMO();
            } ELSE IF (SHELL_ARGC == 2) {
                RUN_LARGE(TOKENS + ARG_START);
            } ELSE { PRINT("usage: run file",/); }
        } ELSE IF (MATCH_TOKEN(CMD_START, CMD_LENGTH, "run40")) {
            IF (SHELL_ARGC != 2) { PRINT("usage: run40 file",/); }
            ELSE { RUN_LARGE(TOKENS + ARG_START); }
        } ELSE IF (MATCH_TOKEN(CMD_START, CMD_LENGTH, "cls")) {
            SCREEN_COMMAND(0);
        } ELSE IF (MATCH_TOKEN(CMD_START, CMD_LENGTH, "width")) {
            SCREEN_COMMAND(1);
        } ELSE IF (MATCH_TOKEN(CMD_START, CMD_LENGTH, "cgen")) {
            SCREEN_COMMAND(2);
        } ELSE IF (MATCH_TOKEN(CMD_START, CMD_LENGTH, "set")) {
            SET_ENV();
        } ELSE IF (MATCH_TOKEN(CMD_START, CMD_LENGTH, "path")) {
            CONFIGURE_PATH();
        } ELSE IF (MATCH_TOKEN(CMD_START, CMD_LENGTH, "pwd")) {
            IF (SHELL_ARGC != 1) { PRINT("usage: pwd",/); }
            ELSE { SHOW_PWD(); }
        } ELSE IF (MATCH_TOKEN(CMD_START, CMD_LENGTH, "cd")) {
            CHANGE_DIRECTORY();
        } ELSE {
            RUN_EXTERNAL(TOKENS + CMD_START);
        }
}

// ファイル名の大小文字方針とは独立に、組込み名は小文字完全一致とする。
MATCH_TOKEN(START, LENGTH, TEXT)
VAR BYTE EXPECTED[];
VAR WORD I;
{
    EXPECTED = TEXT;
    IF (LENGTH == 0) { RETURN EXPECTED[0] == 0; }
    FOR I = 0 TO LENGTH - 1 {
        IF (EXPECTED[I] == 0) { RETURN 0; }
        IF (TOKENS[START + I] != EXPECTED[I]) { RETURN 0; }
    }
    IF (EXPECTED[LENGTH] != 0) { RETURN 0; }
    RETURN 1;
}

// 引用符は削除して連結する。エスケープと単一引用符の特別扱いはまだ持たない。
PARSE_LINE()
{
    POS = 0; TOKEN_USED = 0; SHELL_ARGC = 0;
    WHILE POS < LINE_LENGTH {
        WHILE POS < LINE_LENGTH {
            IF ((LINEBUF[POS] != $20) AND (LINEBUF[POS] != $09)) { EXIT; }
            POS = POS + 1;
        }
        IF (POS == LINE_LENGTH) { EXIT; }
        IF (SHELL_ARGC == 8) { PRINT("too many arguments (max 8 incl command)",/); RETURN 0; }
        TOKEN_OFF[SHELL_ARGC] = TOKEN_USED; TOKEN_QUOTED[SHELL_ARGC]=0;
        QUOTED = 0;
        WHILE POS < LINE_LENGTH {
            CH = LINEBUF[POS];
            IF (CH == 0) { PRINT("invalid NUL in command",/); RETURN 0; }
            IF (CH == $22) { QUOTED = QUOTED XOR 1; TOKEN_QUOTED[SHELL_ARGC]=1; }
            ELSE {
                IF ((QUOTED == 0) AND ((CH == $20) OR (CH == $09))) { EXIT; }
                TOKENS[TOKEN_USED] = CH; TOKEN_USED = TOKEN_USED + 1;
            }
            POS = POS + 1;
        }
        IF (QUOTED != 0) { PRINT("unclosed quote",/); RETURN 0; }
        TOKEN_LEN[SHELL_ARGC] = TOKEN_USED - TOKEN_OFF[SHELL_ARGC];
        TOKENS[TOKEN_USED] = 0; TOKEN_USED = TOKEN_USED + 1;
        SHELL_ARGC = SHELL_ARGC + 1;
    }
    IF (SHELL_ARGC != 0) {
        IF (TOKEN_LEN[0] == 0) { PRINT("empty command",/); RETURN 0; }
    }
    RETURN 1;
}

RUN_DEMO()
{
    SELECT_DEMO();
    BANK_PROBE();
    RESULT_CODE = ^HL;
    APP_EXIT = ^BC;
    IF (COOKIE != $5AA5) { RESULT_CODE = 7; }
    IF (RESULT_CODE == 0) {
        PRINT("demo returned ", APP_EXIT,/);
    } ELSE IF (RESULT_CODE == 1) {
        PRINT("run: no free memory block",/);
    } ELSE {
        PRINT("run failed (code ", RESULT_CODE, ")",/);
    }
}

CONFIGURE_PATH()
{
    IF (SHELL_ARGC > 2) { PRINT("usage: path [dir;dir...]",/); RETURN; }
    IF (SHELL_ARGC == 2) {
        IF ((ARG_LENGTH == 0) OR (ARG_LENGTH > 63)) { PRINT("path: invalid length",/); RETURN; }
        // pathのNUL境界を=へ置換し、同じ代入処理へ渡す。
        TOKENS[0]=$50; TOKENS[1]=$41; TOKENS[2]=$54; TOKENS[3]=$48; TOKENS[4]=$3D;
        TOKEN_OFF[1]=0; SET_ENV();
        IF (EN_STATUS != 0) { RETURN; }
    }
    PRINT("PATH=");
    IF (PATHLEN != 0) { FOR Q = 0 TO PATHLEN - 1 { EMIT_CHAR(PATHBUF[Q]); } }
    PRINT(/);
}
RUN_EXTERNAL(BYTE FILE_NAME[])
VAR WORD NAME_LENGTH, NAME_INDEX, DIRECT;
{
    IF (TOKEN_USED > 128) { IF (ER_ACTIVE==0) { PRINT("exec: args exceed 127 bytes",/); } RETURN; }
    NAME_LENGTH = 0; DIRECT = RAW_RUN;
    WHILE FILE_NAME[NAME_LENGTH] != 0 {
        IF ((FILE_NAME[NAME_LENGTH] == $2F) OR (FILE_NAME[NAME_LENGTH] == $3A)) { DIRECT = 1; }
        NAME_LENGTH = NAME_LENGTH + 1;
    }
    IF ((DIRECT == 0) AND (PATHLEN == 0)) { IF (ER_ACTIVE==0) { PRINT("exec: PATH is not set",/); } RETURN; }
    SEARCH_POS = 0;
    FOUND = 0;
    WHILE (DIRECT != 0) OR (SEARCH_POS < PATHLEN) {
        OUT_LEN = 0;
        IF (DIRECT != 0) { DIRECT = 0; SEARCH_POS = PATHLEN; }
        ELSE {
        PART_START = SEARCH_POS;
        WHILE SEARCH_POS < PATHLEN {
            IF (PATHBUF[SEARCH_POS] == $3B) { EXIT; }
            SEARCH_POS = SEARCH_POS + 1;
        }
        PART_LEN = SEARCH_POS - PART_START;
        SEARCH_POS = SEARCH_POS + 1;
        IF (PART_LEN == 0) { CONTINUE; }
        OUT_LEN = 0;
        IF ((PART_LEN != 1) OR (PATHBUF[PART_START] != $2E)) {
            FOR Q = 0 TO PART_LEN - 1 { CANDIDATE[Q] = PATHBUF[PART_START + Q]; }
            OUT_LEN = PART_LEN;
            IF ((CANDIDATE[OUT_LEN - 1] != $2F) AND (CANDIDATE[OUT_LEN - 1] != $3A)) {
                CANDIDATE[OUT_LEN] = $2F;
                OUT_LEN = OUT_LEN + 1;
            }
        }
        }
        IF (OUT_LEN + NAME_LENGTH > 63) { IF (ER_ACTIVE==0) { PRINT("exec: PATH too long",/); } RETURN; }
        FOR NAME_INDEX = 0 TO NAME_LENGTH { CANDIDATE[OUT_LEN + NAME_INDEX] = FILE_NAME[NAME_INDEX]; }
        RESULT_CODE = LOAD_EXTERNAL(CANDIDATE);
        IF (RESULT_CODE == 0) { FOUND = 1; EXIT; }
        IF (RESULT_CODE == 10) { IF (ER_ACTIVE==0) { PRINT("exec: incompatible ABI",/); } RETURN; }
        IF (RESULT_CODE == 2) { IF (ER_ACTIVE==0) { PRINT("exec: memory unavailable",/); } RETURN; }
        IF (RESULT_CODE == 6) { IF (ER_ACTIVE==0) { PRINT("exec: loader check failed",/); } RETURN; }
        IF (RESULT_CODE != $A8) {
            IF (ER_ACTIVE==0) { PRINT("exec: error ", HEX4$(RESULT_CODE),/); }
            RETURN;
        }
    }
    IF (FOUND == 0) {
        IF (ER_ACTIVE!=0) { RETURN; }
        IF (ER_ACTIVE==0) { PRINT("exec: not found: "); }
        ^DE = FILE_NAME;
        #ASM
        PUSH IX
        PUSH IY
        LD DE,(_DE)
        RST $18
        DB 5
        POP IY
        POP IX
        #END
        IF (ER_ACTIVE==0) { PRINT(/); }
        RETURN;
    }
    #ASM
    CALL KR_CHECK
    LD (_HL),HL
    JP KR_IMPL_END
    INCLUDE "KERNEL_RECOVERY.INC"
KR_IMPL_END:
    #END
    IF (^HL != 0) { IF (ER_ACTIVE==0) { PRINT("need kernel: DEVICE:slashkrn",/); } RETURN; }
    IF ((RAW_RUN == 0) AND (COMMAND_ABI == 1) AND (SHELL_ARGC > 2)) { IF (ER_ACTIVE==0) { PRINT("exec: legacy: one argument",/); } RETURN; }
    IF ((REDIR_REQUEST!=0) AND (COMMAND_ABI!=518) AND (COMMAND_ABI!=519) AND (COMMAND_ABI!=4)) { IF (ER_ACTIVE==0) { PRINT("redirect: unsupported command",/); } RETURN; }
    IF (COMMAND_ABI == 4) { RUN_NATIVE_LARGE(CANDIDATE); RETURN; }
    IF (ER_ACTIVE==0) { ER_HANDLED=0;ERROR_REMEMBER_NAME(); }
    SET_APP_ARGS();
    IF (ER_ACTIVE!=0) { ER_STARTED=1; }
    BANK_PROBE();
    RESULT_CODE = ^HL;
    APP_EXIT = ^BC;
    IF (COOKIE != $5AA5) { RESULT_CODE = 7; }
    IF (RESULT_CODE != 0) { IF (ER_ACTIVE==0) { PRINT("exec: return check failed ", RESULT_CODE,/); } }

    ERROR_AFTER_COMMAND();
    IF ((ER_ACTIVE==0) AND (ER_HANDLED==0) AND (RESULT_CODE==0) AND (APP_EXIT!=0)) { PRINT("command exited ",APP_EXIT,/); }

}

EMIT_CHAR(CH)
{
    ^HL = CH;
    #ASM
    LD HL,(_HL)
    LD A,L
    RST 18H
    DB 04H
    #END
}

// PWD$は低位ワークに文字列を返す。C000hへ退避し、固定部と管理表を復元してから表示。
SHOW_PWD()
{ DISPLAY_PWD(0); PRINT(/); }

DISPLAY_PWD(LIMIT)
VAR WORD PREFIX, START;
{
    ^HL = "";
    LOADER_BEGIN();
    RESULT_CODE = ^HL;
    IF (RESULT_CODE != 0) { PRINT("pwd: memory unavailable",/); RETURN; }
    PREPARE_PWD();
    IOCS_TRY();
    RESULT_CODE = ^HL;
    LOADER_FINISH();
    IF (^HL != 0) { PRINT("pwd: memory check failed",/); RETURN; }
    IF (RESULT_CODE != 0) { PRINT("pwd: IOCS error ", HEX2$(RESULT_CODE),/); RETURN; }
    LOADER_LENGTH();
    OUT_LEN = ^HL;
    PWD_PTR = $C000;
    START = 0;
    IF ((LIMIT != 0) AND (OUT_LEN > LIMIT)) {
        // 装置名と末尾を残し、可能ならディレクトリ境界から表示する。
        PREFIX = 0;
        WHILE (PREFIX < OUT_LEN) AND (PWD_PTR[PREFIX] != $3A) { PREFIX = PREFIX + 1; }
        PREFIX = PREFIX + 1;
        IF (PREFIX > LIMIT - 4) { PREFIX = 0; }
        IF (PREFIX != 0) {
            FOR Q = 0 TO PREFIX - 1 { EMIT_CHAR(PWD_PTR[Q]); }
        }
        START = OUT_LEN - (LIMIT - PREFIX - 4);
        Q = START;
        WHILE (Q < OUT_LEN) AND (PWD_PTR[Q] != $2F) { Q = Q + 1; }
        IF (Q < OUT_LEN - 1) { START = Q + 1; }
        PRINT(".../");
    }
    IF (OUT_LEN != 0) {
        FOR Q = START TO OUT_LEN - 1 { EMIT_CHAR(PWD_PTR[Q]); }
    }
}

// DEVNMは末尾の/までをディレクトリとして解釈するため、cd binもbin/へ正規化する。
CHANGE_DIRECTORY()
{
    IF ((SHELL_ARGC != 2) OR (ARG_LENGTH == 0)) { PRINT("usage: cd path",/); RETURN; }
    IF (ARG_LENGTH > 62) { PRINT("cd: path too long",/); RETURN; }
    FOR Q = 0 TO ARG_LENGTH - 1 {
        CH = TOKENS[ARG_START + Q];
        IF ((CH == $2A) OR (CH == $3F)) { PRINT("cd: wildcard not allowed",/); RETURN; }
        CANDIDATE[Q] = CH;
    }
    OUT_LEN = ARG_LENGTH;
    IF ((CANDIDATE[OUT_LEN - 1] != $2F) AND (CANDIDATE[OUT_LEN - 1] != $3A)) {
        CANDIDATE[OUT_LEN] = $2F; OUT_LEN = OUT_LEN + 1;
    }
    CANDIDATE[OUT_LEN] = 0;
    ^HL = CANDIDATE;
    LOADER_BEGIN();
    RESULT_CODE = ^HL;
    IF (RESULT_CODE != 0) { PRINT("cd: memory unavailable",/); RETURN; }
    PREPARE_CD();
    IOCS_TRY();
    RESULT_CODE = ^HL;
    LOADER_FINISH();
    IF (^HL != 0) { PRINT("cd: memory check failed",/); RETURN; }
    IF (RESULT_CODE != 0) { ERROR_CD(); }
}

PREPARE_CD()
{
    #ASM
    LD HL,SP_CD_OP
    LD (_HL),HL
    JP SP_CD_END
SP_CD_OP:
    LD HL,0A01H
    LD DE,0A01H
    LD B,0
SP_CD_LENGTH:
    LD A,(HL)
    OR A
    JR Z,SP_CD_READY
    INC HL
    INC B
    JR SP_CD_LENGTH
SP_CD_READY:
    RST 18H
    DB 2CH
    ; DEVNMが成功した後だけ、IOCSのカレント装置・ディレクトリを登録する。
    RST 18H
    DB 3AH
    RST 18H
    DB 43H
    RET
SP_CD_END:
    #END
}

PREPARE_PWD()
{
    #ASM
    LD HL,SP_PWD_OP
    LD (_HL),HL
    JP SP_PWD_END
SP_PWD_OP:
    RST 18H
    DB 2AH
    LD C,B
    LD B,0
    LD (LX_SIZE),BC
    LD A,C
    OR A
    RET Z
    EX DE,HL
    LD DE,0C000H
    LDIR
    RET
SP_PWD_END:
    #END
}

SELECT_DEMO()
{
    COMMAND_ABI = 6; COMMAND_WIDE = 0;
    #ASM
    LD HL,BP_APP_IMAGE
    LD (BP_IMAGE_PTR),HL
    LD HL,BP_APP_SIZE
    LD (BP_IMAGE_SIZE),HL
    LD HL,0
    LD (BP_ARG_LEN),HL
    LD HL,BP_ARGS
    LD DE,BP_ARGS+1
    LD BC,127
    LD (HL),0
    LDIR
    #END
}

// FE60hの版2ヘッダは従来のFE80h引数と独立。旧形式の呼出し時はヘッダをゼロにする。
SET_APP_ARGS()
{
    #ASM
    LD HL,BP_ARGS
    LD (_HL),HL
    LD HL,BP_ARG_META
    LD (_DE),HL
    #END
    CALLDATA = ^HL; CALLMETA = ^DE;
    FOR ARG_INDEX = 0 TO 127 { CALLDATA[ARG_INDEX] = 0; }
    FOR ARG_INDEX = 0 TO 31 { CALLMETA[ARG_INDEX] = 0; }
    IF (COMMAND_ABI == 1) {
        IF (ARG_LENGTH != 0) {
            FOR ARG_INDEX = 0 TO ARG_LENGTH - 1 { CALLDATA[ARG_INDEX] = TOKENS[ARG_START + ARG_INDEX]; }
        }
        ^HL = ARG_LENGTH;
    } ELSE {
        FOR ARG_INDEX = 0 TO TOKEN_USED - 1 { CALLDATA[ARG_INDEX] = TOKENS[ARG_INDEX]; }
        CALLMETA[0] = $41; CALLMETA[1] = $32; IF (TOKEN_USED > 64) { CALLMETA[1] = $33; }
        CALLMETA[2] = SHELL_ARGC;
        CALLMETA[22]=$45;CALLMETA[23]=$52;CALLMETA[24]=$52;CALLMETA[25]=$30;
        IF (REDIR_REQUEST!=0) { CALLMETA[30]=$53; CALLMETA[31]=1; }
        FOR ARG_INDEX = 0 TO SHELL_ARGC - 1 {
            ARG_POINTER = $FE80 + TOKEN_OFF[ARG_INDEX]; IF (TOKEN_USED > 64) { ARG_POINTER = $2F20 + TOKEN_OFF[ARG_INDEX]; }
            CALLMETA[4 + ARG_INDEX * 2] = ARG_POINTER AND $FF;
            CALLMETA[5 + ARG_INDEX * 2] = ARG_POINTER / 256;
        }
        ^HL = TOKEN_USED;
    }
    #ASM
    LD HL,(_HL)
    LD (BP_ARG_LEN),HL
    #END
}

// BANKRETで実証した起動・復帰。外部ファイルも同じ固定部から実行する。
BANK_PROBE()
{
    #ASM
    INCLUDE "host_probe.inc"
    #END
}


// Boot bridge header: JP at 2000h, signature at 2003h, parent flag at 200Bh.
// Cache once at startup. Missing signature means conventional parent startup.
CHECK_PARENT()
{
    #ASM
    LD HL,2003H
    LD DE,SL_PARENT_MAGIC
    LD B,7
SL_PARENT_CHECK:
    LD A,(DE)
    CP (HL)
    JR NZ,SL_PARENT_YES
    INC DE
    INC HL
    DJNZ SL_PARENT_CHECK
    LD A,(HL)
    CP 33H
    JR Z,SL_PARENT_VERSION_OK
    CP 34H
    JR NZ,SL_PARENT_YES
SL_PARENT_VERSION_OK:
    INC HL
    LD A,(HL)
    CP 1
    JR NZ,SL_PARENT_YES
    LD HL,0
    JR SL_PARENT_END
SL_PARENT_YES:
    LD HL,1
SL_PARENT_END:
    JP SL_PARENT_DONE
SL_PARENT_MAGIC:
    DB 'slashBT3'
SL_PARENT_DONE:
    #END
}
// 実験用低位ブリッジABI。MAP1署名を確認し、現在のシェルへは戻らない。
CALL_LARGE(BYTE NAME[])
{
    IF (CHECK_PARENT() != 0) { PRINT("run40: bridge required",/); RETURN; }
    LARGE_SETUP();
    ^HL = NAME;
    #ASM
    CALL SL_LARGE_AVAILABLE
    JR NZ,SL_LARGE_UNSUPPORTED
    LD HL,(_HL)
    CALL 200CH
    CALL 2013H
    JR SL_LARGE_DONE
SL_LARGE_AVAILABLE:
    LD HL,(200FH)
    LD DE,414DH
    OR A
    SBC HL,DE
    RET NZ
    LD HL,(2011H)
    LD DE,3350H
    OR A
    SBC HL,DE
    RET Z
    LD HL,(2011H)
    LD DE,3450H
    OR A
    SBC HL,DE
    RET
SL_LARGE_UNSUPPORTED:
    #END
    PRINT("run40: bridge required",/);
    #ASM
SL_LARGE_DONE:
    #END
}
LARGE_REPORT()
{
    #ASM
    CALL SL_LARGE_AVAILABLE
    JR NZ,SL_LARGE_REPORT_DONE
    PUSH IX
    PUSH IY
    CALL 2013H
    POP IY
    POP IX
SL_LARGE_REPORT_DONE:
    #END
}
SHELL24_INIT()
{
 #ASM
 LD HL,09700H
 LD DE,09701H
 LD BC,08FFH
 LD (HL),0
 LDIR
 LD HL,09500H
 LD DE,09501H
 LD BC,0FFH
 LD (HL),0A5H
 LDIR
 #END
}
SHELL24_CHECK()
{
 #ASM
 LD HL,09500H
 LD BC,0100H
S24_CHECK:
 LD A,(HL)
 CP 0A5H
 JR NZ,S24_BAD
 INC HL
 DEC BC
 LD A,B
 OR C
 JR NZ,S24_CHECK
 LD HL,1
 JR S24_DONE
S24_BAD:
 LD HL,0
S24_DONE:
 LD (_HL),HL
 #END
}

// slash用：cdのIOCSエラーも同じ外部表で説明する。通知パケットやABI値を偽装しない。
ERROR_CD()
{
 #ASM
 PUSH IX
 PUSH IY
 LD HL,(_V_RESULT_CODE)
 LD (_V_ER_NUMBER),HL
 LD HL,0
 LD (_V_ER_DOMAIN),HL
 LD HL,ER_CD_NAME
 LD DE,_V_ER_COMMAND
 CALL ER_COPY
 XOR A
 LD (DE),A
 LD HL,1
 LD (_V_APP_EXIT),HL
 JP ER_REPORT_READY
ER_CD_NAME: DB 'cd',0
 #END
}

READ_COMMAND(BYTE TARGET[])
{
 ^HL = TARGET;
 #ASM
 PUSH IX
 PUSH IY
 LD HL,(_HL)
 CALL HR_ALGO_LINE
 POP IY
 POP IX
 LD (_HL),HL
 JP HR_CODE_END
 ; Offer the IOCS ALGO menu only while reading a shell command.
 ; The staging area is idle until the next command. Save once per line:
 ; the calculator uses 1800h, which belongs to the resident kernel.
HR_ALGO_LINE:
 PUSH HL
 LD HL,(0EE5H)
 LD DE,1E1FH
 OR A
 SBC HL,DE
 JR NZ,HR_PLAIN
 LD HL,(055EH)
 LD DE,0D2D2H
 OR A
 SBC HL,DE
 JR NZ,HR_PLAIN
 LD HL,1000H
 LD DE,0C000H
 LD BC,0D00H
 LDIR
 POP HL
 CALL HR_LINE
 PUSH HL
 LD HL,0C000H
 LD DE,1000H
 LD BC,0D00H
 LDIR
 POP HL
 RET
HR_PLAIN:
 POP HL
 JP HR_LINE
HR_GET:
 LD HL,(0EE5H)
 LD DE,1E1FH
 OR A
 SBC HL,DE
 JR NZ,HR_NORMAL
 LD HL,(055EH)
 LD DE,0D2D2H
 OR A
 SBC HL,DE
 JR NZ,HR_NORMAL
 LD HL,0ED0H
 SET 7,(HL)
 CALL HR_NORMAL
 LD HL,0ED0H
 RES 7,(HL)
 RET
HR_NORMAL:
 LD A,0DH
 RST 18H
 DB 0DH
 RET

SLASH_PRE_HISTORY_END:
 HR_BASE EQU 09700H
 CT_BASE_ADDR EQU 0A000H
 ORG 08600H
 INCLUDE "HISTORY.inc"
 INCLUDE "COMPLETE.inc"
 INCLUDE "DRIVER_GUARD.INC"
 INCLUDE "LOADER_WIDE.INC"
HR_CODE_END:
 #END
}
HISTORY_SHOW()
{
 #ASM
 PUSH IX
 PUSH IY
 CALL HR_SHOW
 POP IY
 POP IX
 #END
}

REDIR_PARSE()
{
 REDIR_REQUEST=0;
 FOR REDIR_I=0 TO SHELL_ARGC-1 {
  IF (TOKEN_QUOTED[REDIR_I]==0) {
   IF (MATCH_TOKEN(TOKEN_OFF[REDIR_I],TOKEN_LEN[REDIR_I],">>")) { PRINT("redirect: append not supported",/); RETURN 0; }
   IF (MATCH_TOKEN(TOKEN_OFF[REDIR_I],TOKEN_LEN[REDIR_I],">")) {
    IF ((REDIR_REQUEST!=0) OR (REDIR_I==0) OR (REDIR_I!=SHELL_ARGC-2) OR (TOKEN_LEN[SHELL_ARGC-1]==0)) { PRINT("usage: command [args] > newfile",/); RETURN 0; }
    REDIR_REQUEST=1;
   }
  }
 }
 RETURN 1;
}

#include "ERROR_LINK.LIB"
