ORG $6000
WORK $E000
#include "SLASH_ARGS.LIB"
#include "TRY.LIB"
#include "TEXT_IO.LIB"
#include "STORAGE.LIB"
#include "BATCH_IO.LIB"
#include "SAVE_TX.LIB"
#include "SLASH_ERROR_REPORT.LIB"

// slash用：状態と責務別のedit専用部品を接続する。汎用SDKには追加しない。
#include "EDITOR_STATE.LIB"
#include "EDITOR_TEXT.LIB"
#include "EDITOR_VIEW.LIB"
#include "EDITOR_INPUT.LIB"
#include "JP_EDITOR.LIB"

// slash用：起動・編集ループ・終了だけをここで指揮する。
EDITOR_MAIN()
{
    BUF = $A000; CUT = $E800; HI = CAP;
    CHECK_BUFFER();
    IF (^HL == 0) { EDIT_DIAG(12,2); RETURN 1; }
    IF (INIT_ARGS() != 0) {
        IF (ARGC > 2) { PRINT("usage: edit [file]",/); RETURN 1; }
        N = 0;
        IF (ARGC == 2) {
            ARGNAME = ARGV[1];
            WHILE ARGNAME[N] != 0 {
                IF (N == 63) { EDIT_DIAG(12,4); RETURN 1; }
                NAME[N] = ARGNAME[N]; N = N + 1;
            }
            NAME[N] = 0;
        }
    } ELSE {
        PRINT("File (Enter=new): ");
        N = LINPUT(NAME,64);
        IF (N == $FFFF) { RETURN 0; }
        IF (N > 63) { EDIT_DIAG(12,4); RETURN 1; }
    }
    IF (N != 0) {
        ERR = TEXT_OPEN(NAME);
        IF (ERR == $A8) { ERR = 0; MSG = 12; }
        ELSE IF (ERR != 0) { EDIT_DIAG(1,ERR); RETURN 1; }
        ELSE {
        PREVCR = 0; BSR_INIT();
        WHILE 1 {
            ERR = READ_BATCH(); IF (ERR != 0) { EXIT; }
            NORMALIZE_BATCH();
            IF (ERR != 0) { EXIT; }
            IF (IO_VALUE != 0) {
                IF (STORAGE_ENSURE(IO_VALUE) != 0) { ERR = $111; EXIT; }
                BUFFER_WRITE(LO,IO_VALUE); LO = LO + IO_VALUE;
            }
            IF (IO_EOF != 0) { EXIT; }
        }
        N = TEXT_CLOSE();
        IF (ERR == 0) { ERR = N; }
        IF (ERR != 0) { EDIT_DIAG(1,ERR); RETURN 1; }
        }
    }
    GOTO_POS(0); INIT_SCREEN(); INIT_VRAM(); TEXT_CHANGED = 1;
    WHILE QUIT == 0 {
        DRAW(); READ_KEY();
        DISPATCH_KEY();
    }
    CLEAR(); RESTORE_KMODE(); PRINT("editor: done",/); RETURN 0;
}
REQUEST_QUIT()
{
    MINI_VALID = 0; HINT_VALID = 0;
    IF (DIRTY == 0) { QUIT = 1; RETURN; }
    PROMPT_LINE(); PRINT("Discard changes? y/N "); READ_KEY();
    IF ((KEY == $79) OR (KEY == $59)) { QUIT = 1; }
}

// slash用：起動失敗を共通診断へ通知する。保存・再試行の操作案内はedit内で表示する。
EDIT_DIAG(DOMAIN,ERROR_NUMBER)
{
 IF (SLERR_REPORT(DOMAIN,ERROR_NUMBER)==0) { PRINT("edit: ",HEX4$(ERROR_NUMBER),/); }
}
MAIN()
{
    IF (STORAGE_INIT() != 0) { EDIT_DIAG(12,17); RETURN 1; }
    EDITOR_RESULT = EDITOR_MAIN();
    STORAGE_RELEASE(); RETURN EDITOR_RESULT;
}
