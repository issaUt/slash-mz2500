#include "slash/APP.LIB"
SELECT_DEMO()
{
    #ASM
    LD HL,SF_DEMO
    LD (_V_DATA_ADDRESS),HL
    LD HL,SF_DEMO_END-SF_DEMO
    LD (_V_DATA_LENGTH),HL
    JP SF_EMBEDDED_END
SF_DEMO:
    INCLUDE "SCALE.inc"
SF_DEMO_END:
    INCLUDE "API.INC"
SF_EMBEDDED_END:
    #END
}

REFRESH_RESOURCES()
{
 #ASM
 LD BC,2
 LD A,SLSND_RESOURCE_READ
 CALL SOUND_API
 LD A,L
 LD (_V_RESOURCE_INFO+15),A
 LD BC,3
 LD A,SLSND_RESOURCE_READ
 CALL SOUND_API
 LD A,L
 LD (_V_RESOURCE_TAIL),A
 #END
}

MAIN() { VAR WORD RESULT; RESULT=PLAYER_MAIN(); SONG_BUFFER_RELEASE(); RETURN RESULT; }
#include "SLASH_RAM_BUFFER.LIB"
#include "SONG_BUFFER.LIB"
#include "SONG_SOURCE.LIB"
// SLANG control flow with shared IOCS helpers and a guarded native sound adapter.
#include "PLAYER_VRAM_COMMON.LIB"

// slash用：診断は現行のSLERR窓口を使い、未使用の旧診断処理は取り込まない。
#include "SNDMON_STATE.LIB"

// slash用：曲バンクを切り替える制御と転送窓口は、表示より前の低位コード領域に置く。
#include "SNDMON_CONTROL.LIB"

PLAYER_MAIN()
{
    #ASM
    XOR A
    LD (MM_READY),A
    #END
    IF (PARSE_OPTIONS() == 0) { STDERR_ON(); PRINT("sndmon [-q] [--vram] [file.msq|file.miq]",/); STDERR_OFF(); RETURN 2; }
    IF (VRAM_LAUNCH_OK() == 0) { STDERR_ON(); SLERR_DIAG(12,"sndmon",15); STDERR_OFF(); RETURN 3; }
    SOUND_OP = 0; ERROR = SOUND_CALL();
    IF (SOUND_FAILED != 0) { STDERR_ON(); SLERR_API_DIAG(5,"sndmon",ERROR);STDERR_OFF();RETURN 3; }
    IF (ERROR < $010F) { STDERR_ON(); PRINT("sndmon: sound API 1.15 required",/); STDERR_OFF(); RETURN 3; }
    API_VERSION = ERROR;
    M_MIDI = 0; M_FEATURES = 1;
    SOUND_OP = 26; ERROR = SOUND_CALL();
    IF (SOUND_FAILED == 0) { M_FEATURES = ERROR; }
    IF ((M_FEATURES AND 4) != 0) { M_MIDI = 1; }
    IF ((M_MIDI != 0) AND ((M_FEATURES AND 8) == 0)) { PRINT("sndmon: update drvsnd",/); RETURN 3; }
    IF ((M_FEATURES AND 32) != 0) {
        SOUND_OP = 30; ERROR = SOUND_CALL();
        IF (SOUND_FAILED == 0) { PACKED = ((ERROR AND 256) != 0); M_MIDI = 0; IF ((ERROR AND 4) != 0) { M_MIDI = 1; IF ((ERROR AND 8) != 0) { M_MIDI = 2; } } }
    }
    IF (FILE_ARG == 0) { SHOW_MONITOR(); RETURN 0; }
    SOUND_OP = 1; ERROR = SOUND_CALL();
    IF (SOUND_FAILED != 0) { STDERR_ON(); SLERR_API_DIAG(5,"sndmon",ERROR); STDERR_OFF(); RETURN 3; }
    IF ((ERROR AND 255) != 0) { STDERR_ON(); SLERR_DIAG(12,"sndmon",13); STDERR_OFF(); RETURN 3; }
    IF (FILE_ARG == 0) { SELECT_DEMO(); }
    ELSE {
        SOURCE = ARGV[FILE_ARG]; BUFFER = $C000;
        IF (VALID_NAME(SOURCE) == 0) { STDERR_ON(); PRINT("sndmon: one literal filename required",/); STDERR_OFF(); RETURN 2; }
        CHECK_BUFFER();
        IF (^HL == 0) { STDERR_ON(); SLERR_DIAG(12,"sndmon",2); STDERR_OFF(); RETURN 3; }
        ERROR=SONG_SOURCE_LOAD();IF (ERROR!=0) { REPORT_ERROR();RETURN 1; }
        DATA_ADDRESS = BUFFER; DATA_LENGTH = LENGTH;
    }
    BUFFER = DATA_ADDRESS;
    #ASM
    LD HL,(_V_BUFFER)
    LD A,(HL)
    CP 'M'
    JR NZ,MM_FILE_YM
    INC HL
    LD A,(HL)
    CP 'I'
    JR NZ,MM_FILE_YM
    INC HL
    LD A,(HL)
    CP 'Q'
    JR NZ,MM_FILE_YM
    INC HL
    LD A,(HL)
    CP '1'
    JR NZ,MM_FILE_YM
    LD HL,1
    JR MM_FILE_SELECTED
MM_FILE_YM:
    LD HL,0
MM_FILE_SELECTED:
    LD (_V_M_MIDI),HL
    #END

    // slash用：大曲の窓を保持して検証し、失敗時は高位の表示・診断より先に復元する。
    IF (M_MIDI != 0) {
        IF ((DATA_LENGTH < 16) OR (DATA_LENGTH > 4096) OR (BUFFER[0] != 77) OR (BUFFER[1] != 73) OR (BUFFER[2] != 81) OR (BUFFER[3] != 49)) { SONG_BUFFER_RELEASE(); PRINT("sndmon: MIQ1 required",/); RETURN 2; }
        FORMAT = 0; PACKED = 0; DRUM_FLAG = 0; CRASH_FLAG = 0;
    } ELSE IF (VALID_MSQ() == 0) { SONG_BUFFER_RELEASE(); STDERR_ON(); SLERR_DIAG(5,"sndmon",37633); STDERR_OFF(); RETURN 2; }
    IF (((FORMAT_FEATURES AND 4) != 0) AND ((M_FEATURES AND 64) == 0)) { SONG_BUFFER_RELEASE(); PRINT("MIDI needs drvsnd -m",/); RETURN 3; }
    REFRESH_RESOURCES(); OLD_EXTRA = 255; OLD_THIRD = 255;
    IF (API_VERSION >= $0109) { OLD_EXTRA = RESOURCE_INFO[15]; }
    IF (API_VERSION >= $010A) { OLD_THIRD = RESOURCE_TAIL[0]; }
    SOUND_OP = 4; ERROR = SOUND_CALL(); SONG_BUFFER_RELEASE();
    REPORT_RESOURCE_CHANGE();
    IF ((SOUND_FAILED != 0) OR (ERROR != DATA_LENGTH)) {
        STDERR_ON(); IF (SOUND_FAILED!=0) { SLERR_API_DIAG(5,"sndmon",ERROR); } ELSE { SLERR_DIAG(12,"sndmon",16); }
        STDERR_OFF(); RETURN 3;
    }
    IF (PACKED != 0) { M_MIDI = 0; IF ((FORMAT_FEATURES AND 4) != 0) { M_MIDI = 1; IF ((FORMAT_FEATURES AND 8) != 0) { M_MIDI = 2; } } }
    IF (M_MIDI != 0) { MIDI_PREPARE(); }
    SOUND_OP = 5; ERROR = SOUND_CALL();
    IF (SOUND_FAILED != 0) { IF (M_MIDI != 0) { MIDI_CLOSE(); } STDERR_ON(); SLERR_API_DIAG(5,"sndmon",ERROR); STDERR_OFF(); RETURN 3; }
    SHOW_MONITOR();
    RETURN 0;
}
#include "SNDMON_VIEW.LIB"

#include "SNDMON_OPTIONS.LIB"
