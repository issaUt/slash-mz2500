ORG $4000
WORK $E000
// SLANG control flow with shared IOCS helpers and a guarded native sound adapter.
#include "QUEUE_ARGS.LIB"
#include "IOCS_TRY.LIB"
#include "SOUND_RECORD.LIB"
#include "PLAYER_VRAM.LIB"
#include "SLASH_PLAY_ERROR.LIB"
VAR BYTE SOURCE[], BYTE BUFFER[], BYTE META[31];
VAR WORD ERROR, COUNT, LENGTH, KIND, DIR_ENTRY;
VAR WORD QUIET, FILE_ARG, OLD_EXTRA, OLD_THIRD, NEW_THIRD, RESOURCE_CAPACITY;
VAR BYTE RESOURCE_INFO[16], RESOURCE_TAIL[0];
VAR WORD DATA_ADDRESS, DATA_LENGTH, SOUND_OP, SOUND_FAILED;
VAR WORD I, REG, VALUE, GROUP, RECORDS;
VAR WORD GROUP_COST, PREFIX_COST, RECORD_COST;
VAR WORD PACKED, NEXT_I, WAIT_WHOLE, SEEN_RECORDS, FOUND_LOOP, TOKEN, TOKEN_BYTES, AT, WRAP_LIMIT, DRUM_FLAG, CRASH_FLAG;
VAR WORD SOUND_FEATURES;
VAR WORD FORMAT_CHANNELS, FORMAT_FEATURES, MIDI_PART, MIDI_WANT, MIDI_MESSAGES;
VAR WORD FORMAT, STRIDE, HEADER, LOOP_INDEX, LOOP_AT, PREFIX_GROUP, PREFIX_OPEN, LOOP_UNITS, FRACTION, API_VERSION;
COMMAND_MAIN()
{
    IF (PARSE_OPTIONS() == 0) { STDERR_ON(); PRINT("sndplay [-q] [--vram] [file.msq|file.miq]",/); STDERR_OFF(); RETURN 2; }
    IF (VRAM_LAUNCH_OK() == 0) { STDERR_ON(); PRINT("sndplay: --vram requires updated SLASH/SLASHBOOT",/); STDERR_OFF(); RETURN 3; }
    SOUND_OP = 0; ERROR = SOUND_CALL();
    IF (SOUND_FAILED != 0) { STDERR_ON(); PRINT("sndplay: driver error ",HEX4$(ERROR),/);SLPE_CODE=ERROR;SL_PLAY_ERROR();STDERR_OFF();RETURN 3; }
    IF (ERROR < $0102) { STDERR_ON(); PRINT("sndplay: sound API 1.2 required",/); STDERR_OFF(); RETURN 3; }
    API_VERSION = ERROR;
    SOUND_OP = 1; ERROR = SOUND_CALL();
    IF (SOUND_FAILED != 0) { STDERR_ON(); PRINT("sndplay: status failed ",HEX4$(ERROR),/);SLPE_CODE=ERROR;SL_PLAY_ERROR(); STDERR_OFF(); RETURN 3; }
    IF ((ERROR AND 255) != 0) { STDERR_ON(); PRINT("sndplay: stop current sound first",/); STDERR_OFF(); RETURN 3; }
    IF (FILE_ARG == 0) { SELECT_DEMO(); }
    ELSE {
        SOURCE = ARGV[FILE_ARG]; BUFFER = $C000;
        IF (VALID_NAME(SOURCE) == 0) { STDERR_ON(); PRINT("sndplay: one literal filename required",/); STDERR_OFF(); RETURN 2; }
        CHECK_BUFFER();
        IF (^HL == 0) { STDERR_ON(); PRINT("sndplay: buffer mapping unsupported",/); STDERR_OFF(); RETURN 3; }
        STAGE_NAME(SOURCE); PREPARE_INFO(); IOCS_TRY(); ERROR = ^HL;
        IF (ERROR != 0) { REPORT_ERROR(); RETURN 1; }
        IF (COUNT != 1) { STDERR_ON(); PRINT("sndplay: file not found",/); STDERR_OFF(); RETURN 1; }
        KIND = META[0]; LENGTH = META[20] + META[21] * 256;
        IF ((KIND != 1) AND (KIND != 2)) { STDERR_ON(); PRINT("sndplay: binary MSQ/MIQ file required",/); STDERR_OFF(); RETURN 2; }
        IF ((LENGTH < 12) OR (LENGTH > 24576)) { STDERR_ON(); PRINT("sndplay: size must be 12..24576",/); STDERR_OFF(); RETURN 2; }
        IF (LENGTH > 8192) {
            BUFFER = $8000;
            CHECK_BUFFER4(); IF (^HL == 0) { RETURN 3; }
            CHECK_BUFFER5(); IF (^HL == 0) { RETURN 3; }
            IF (LENGTH > 16384) { CHECK_BUFFER6(); IF (^HL == 0) { RETURN 3; } }
        }
        FILE_RECORD = META[30] + META[31] * 256;
        FILE_VRAM = ALLOW_VRAM; FILE_WRITE = 0; FILE_BUFFER = BUFFER; FILE_BLOCKS = (LENGTH + 255) / 256;
        STAGE_NAME(SOURCE); PREPARE_RECORD(); IOCS_TRY(); ERROR = ^HL;
        IF (ERROR != 0) { REPORT_ERROR(); RETURN 1; }
        DATA_ADDRESS = BUFFER; DATA_LENGTH = LENGTH;
    }
    BUFFER = DATA_ADDRESS;
    SOUND_FEATURES = 1; SOUND_OP = 26; ERROR = SOUND_CALL();
    IF (SOUND_FAILED == 0) { SOUND_FEATURES = ERROR; }
    IF ((BUFFER[0] == $4D) AND (BUFFER[1] == $49) AND (BUFFER[2] == $51) AND (BUFFER[3] == $31)) {
        IF ((SOUND_FEATURES AND 2) == 0) { STDERR_ON(); PRINT("sndplay: MIQ needs updated drvsnd",/); STDERR_OFF(); RETURN 2; }
        IF ((DATA_LENGTH < 16) OR (DATA_LENGTH > 4096)) { RETURN 2; }
        FORMAT = 0; PACKED = 0; DRUM_FLAG = 0; CRASH_FLAG = 0;
    } ELSE {
        IF ((SOUND_FEATURES AND 1) == 0) { STDERR_ON(); PRINT("sndplay: selected backend requires MIQ data",/); STDERR_OFF(); RETURN 2; }
        IF (VALID_MSQ() == 0) { STDERR_ON(); PRINT("sndplay: invalid MSQ data",/); STDERR_OFF(); RETURN 2; }
    }
    IF (((FORMAT_FEATURES AND 4) != 0) AND ((SOUND_FEATURES AND 64) == 0)) { PRINT("MIDI needs drvsnd -m",/); RETURN 3; }
    REFRESH_RESOURCES(); OLD_EXTRA = 255; OLD_THIRD = 255;
    IF (API_VERSION >= $0109) { OLD_EXTRA = RESOURCE_INFO[15]; }
    IF (API_VERSION >= $010A) { OLD_THIRD = RESOURCE_TAIL[0]; }
    SOUND_OP = 4; ERROR = SOUND_CALL();
    REPORT_RESOURCE_CHANGE();
    IF ((SOUND_FAILED != 0) OR (ERROR != DATA_LENGTH)) {
        STDERR_ON(); PRINT("sndplay: upload failed ",HEX4$(ERROR),/);
        SLPE_CODE=ERROR;SL_PLAY_ERROR();
        STDERR_OFF(); RETURN 3;
    }
    SOUND_OP = 5; ERROR = SOUND_CALL();
    IF (SOUND_FAILED != 0) { STDERR_ON(); PRINT("sndplay: start failed ",HEX4$(ERROR),/);SLPE_CODE=ERROR;SL_PLAY_ERROR(); STDERR_OFF(); RETURN 3; }
    RETURN 0;
}
PARSE_OPTIONS()
VAR WORD N;
VAR BYTE OPTION[];
{
    QUIET = 0; FILE_ARG = 0; ALLOW_VRAM = 0;
    IF ((ARGC < 1) OR (ARGC > 4)) { RETURN 0; }
    N = 1;
    WHILE N < ARGC {
        OPTION = ARGV[N];
        IF ((OPTION[0] == $2D) AND (OPTION[1] == $71) AND (OPTION[2] == 0)) {
            IF (QUIET != 0) { RETURN 0; } QUIET = 1;
        } ELSE IF ((OPTION[0] == $2D) AND (OPTION[1] == $2D) AND (OPTION[2] == $76) AND (OPTION[3] == $72) AND (OPTION[4] == $61) AND (OPTION[5] == $6D) AND (OPTION[6] == 0)) {
            IF (ALLOW_VRAM != 0) { RETURN 0; } ALLOW_VRAM = 1;
        } ELSE {
            IF ((OPTION[0] == $2D) OR (FILE_ARG != 0)) { RETURN 0; }
            FILE_ARG = N;
        }
        N = N + 1;
    }
    RETURN 1;
}
REPORT_RESOURCE_CHANGE()
{
    REFRESH_RESOURCES();
    IF ((QUIET != 0) OR (API_VERSION < $0109)) { RETURN; }
    NEW_THIRD = 255; IF (API_VERSION >= $010A) { NEW_THIRD = RESOURCE_TAIL[0]; }
    RESOURCE_CAPACITY = 8192;
    IF (RESOURCE_INFO[15] != 255) { RESOURCE_CAPACITY = RESOURCE_CAPACITY + 8192; }
    IF (NEW_THIRD != 255) { RESOURCE_CAPACITY = RESOURCE_CAPACITY + 8192; }
    IF (OLD_EXTRA != RESOURCE_INFO[15]) {
        IF (OLD_EXTRA != 255) { REPORT_PAGE(OLD_EXTRA, 1); }
        IF (RESOURCE_INFO[15] != 255) { REPORT_PAGE(RESOURCE_INFO[15], 0); }
    }
    IF (OLD_THIRD != NEW_THIRD) {
        IF (OLD_THIRD != 255) { REPORT_PAGE(OLD_THIRD, 1); }
        IF (NEW_THIRD != 255) { REPORT_PAGE(NEW_THIRD, 0); }
    }
}
REPORT_PAGE(BLOCK, RELEASED)
{
    PRINT("S-MUSIC: "); IF (RELEASED != 0) { PRINT("released "); }
    PRINT("additional music block ",HEX2$(BLOCK),"h (capacity ",RESOURCE_CAPACITY," bytes)",/);
}

REPORT_ERROR() { STDERR_ON(); PRINT("sndplay: IOCS read error ",HEX4$(ERROR),/); SLPE_CODE=ERROR;SL_PLAY_ERROR(); STDERR_OFF(); }
VALID_MSQ()
{
    IF ((DATA_LENGTH < 18) OR (BUFFER[0] != $4D) OR (BUFFER[1] != $53) OR (BUFFER[2] != $51) OR (BUFFER[3] != 0)) { RETURN 0; }
    PACKED = 1; FORMAT = 3+(BUFFER[4] AND 1); FORMAT_CHANNELS=BUFFER[4]/2; FORMAT_FEATURES = BUFFER[5]; DRUM_FLAG = FORMAT_FEATURES AND 3; CRASH_FLAG = 0;
    IF ((FORMAT_FEATURES > 15) OR ((FORMAT_FEATURES AND 12) == 0) OR (BUFFER[14] != 50) OR (BUFFER[15] != 0)) { RETURN 0; }
    IF ((DRUM_FLAG != 0) AND ((FORMAT_FEATURES AND 8) == 0)) { RETURN 0; }
    MIDI_PART = 0; MIDI_MESSAGES = 0;
    IF ((BUFFER[4]>15) OR (((FORMAT_FEATURES AND 8)==0) AND (FORMAT_CHANNELS!=0))) { RETURN 0; }
    RECORDS = BUFFER[6] + BUFFER[7] * 256;
    IF ((RECORDS == 0) OR (RECORDS > 12280) OR (BUFFER[12] + BUFFER[13] * 256 != DATA_LENGTH)) { RETURN 0; }
    HEADER = 16; LOOP_INDEX = BUFFER[8] + BUFFER[9] * 256; LOOP_AT = BUFFER[10] + BUFFER[11] * 256;
    IF ((FORMAT == 2) OR (FORMAT == 4)) {
        IF ((LOOP_INDEX == 0) OR (LOOP_INDEX >= RECORDS) OR (LOOP_AT <= HEADER) OR (LOOP_AT >= DATA_LENGTH)) { RETURN 0; }
    } ELSE { IF ((LOOP_INDEX != 0) OR (LOOP_AT != 0)) { RETURN 0; } }
    WRAP_LIMIT = 64;
    GROUP_COST = 0; PREFIX_COST = 0;
    I = HEADER; GROUP = 0; PREFIX_GROUP = 0; PREFIX_OPEN = 1; LOOP_UNITS = 0; SEEN_RECORDS = 0; FOUND_LOOP = 0;
    WHILE I < DATA_LENGTH {
        IF (PACK_RECORD() == 0) { RETURN 0; }
        IF (((WAIT_WHOLE != 0) OR (FRACTION != 0)) AND (MIDI_PART != 0)) { RETURN 0; }
        SEEN_RECORDS = SEEN_RECORDS + 1;
        IF (SEEN_RECORDS > RECORDS) { RETURN 0; }
        IF (WAIT_WHOLE != 0) {
            GROUP = 0; GROUP_COST = 0; MIDI_MESSAGES = 0;
            IF (((FORMAT == 2) OR (FORMAT == 4)) AND (I >= LOOP_AT)) { LOOP_UNITS = 625; PREFIX_OPEN = 0; }
        }
        GROUP = GROUP + 1;
        RECORD_COST = 2;
        IF ((REG >= $30) AND (REG < $9F) AND ((REG AND 3) != 3)) { RECORD_COST = 1; }
        GROUP_COST = GROUP_COST + RECORD_COST;
        IF ((GROUP > 64) OR (GROUP_COST > 80)) { RETURN 0; }
        IF ((FRACTION >= 625) OR ((WAIT_WHOLE == 65535) AND (FRACTION != 0))) { RETURN 0; }
        IF ((FORMAT == 2) OR (FORMAT == 4)) {
            IF (I >= LOOP_AT) {
                IF (LOOP_UNITS < 625) { LOOP_UNITS = LOOP_UNITS + FRACTION; }
                IF (PREFIX_OPEN != 0) { PREFIX_GROUP = PREFIX_GROUP + 1; PREFIX_COST = PREFIX_COST + RECORD_COST; }
            }
        } ELSE { IF (FRACTION != 0) { RETURN 0; } }
        IF ((REG >= $FD) AND (MIDI_PART != 0)) { RETURN 0; }
        IF (REG == $FF) { RETURN (((FORMAT == 1) OR (FORMAT == 3)) AND (NEXT_I == DATA_LENGTH) AND (SEEN_RECORDS == RECORDS) AND (VALUE == 0)); }
        IF (REG == $FE) { RETURN (((FORMAT == 2) OR (FORMAT == 4)) AND (NEXT_I == DATA_LENGTH) AND (SEEN_RECORDS == RECORDS) AND (FOUND_LOOP != 0) AND (VALUE == 0) AND (LOOP_UNITS >= 625) AND (GROUP_COST + PREFIX_COST <= 80) AND (((FORMAT == 2) AND (GROUP + PREFIX_GROUP <= WRAP_LIMIT)) OR ((FORMAT == 4) AND (GROUP + PREFIX_GROUP <= WRAP_LIMIT)))); }
        IF (NEXT_I == DATA_LENGTH) { RETURN 0; }
        IF (REG == $FD) {
            IF (((FORMAT != 2) AND (FORMAT != 4)) OR (NEXT_I != LOOP_AT) OR (VALUE != 0) OR (SEEN_RECORDS != LOOP_INDEX)) { RETURN 0; }
            FOUND_LOOP = 1;
        }
        ELSE IF ((REG >= $D8) AND (REG <= $DA)) {
            IF ((FORMAT_FEATURES AND 4) == 0) { RETURN 0; }
            IF (REG == $D8) {
                IF ((MIDI_PART != 0) OR (VALUE < $80) OR (VALUE >= $F0)) { RETURN 0; }
                MIDI_WANT = 3; IF ((VALUE AND $E0) == $C0) { MIDI_WANT = 2; } MIDI_PART = 1;
            } ELSE {
                IF ((MIDI_PART == 0) OR (REG != $D8 + MIDI_PART) OR (VALUE >= 128)) { RETURN 0; }
                MIDI_PART = MIDI_PART + 1;
                IF (MIDI_PART == MIDI_WANT) { MIDI_PART = 0; MIDI_MESSAGES = MIDI_MESSAGES + 1; IF (MIDI_MESSAGES > 16) { RETURN 0; } }
            }
        }
        ELSE IF (MIDI_PART != 0) { RETURN 0; }
        ELSE IF ((FORMAT_FEATURES AND 8) == 0) { RETURN 0; }
        ELSE IF (((DRUM_FLAG AND 2) != 0) AND ((REG >= $D4) AND (REG <= $D6))) {
            IF ((REG != $D4) AND (VALUE > 15)) { RETURN 0; }
        }
        ELSE IF (((DRUM_FLAG AND 1) != 0) AND ((REG >= $D0) AND (REG <= $D3))) {
            IF (REG >= $D2) { CRASH_FLAG = 1; IF (((REG == $D2) AND (VALUE > 1)) OR ((REG == $D3) AND (VALUE > 15))) { RETURN 0; } }
            IF (((REG == $D0) AND (VALUE > 4)) OR ((REG == $D1) AND (VALUE > 15))) { RETURN 0; }
        }
        ELSE { IF (VALID_MULTI_REG() == 0) { RETURN 0; } }
        I = NEXT_I;
    }
    RETURN 0;
}
PACK_RECORD()
{
    TOKEN = BUFFER[I]; TOKEN_BYTES = 2;
    IF ((TOKEN >= $E0) AND (TOKEN <= $E4)) {
        TOKEN_BYTES = 5;
        IF (TOKEN == $E0) { TOKEN_BYTES = 4; }
        IF (TOKEN == $E3) { TOKEN_BYTES = 6; }
        IF (TOKEN == $E4) { TOKEN_BYTES = 7; }
    } ELSE { IF ((TOKEN >= $E5) AND (TOKEN < $FD)) { RETURN 0; } }
    NEXT_I = I + TOKEN_BYTES; IF (NEXT_I > DATA_LENGTH) { RETURN 0; }
    AT = I + 1; WAIT_WHOLE = 0; FRACTION = 0; REG = TOKEN;
    IF ((TOKEN >= $E0) AND (TOKEN <= $E4)) {
        IF ((TOKEN == $E0) OR (TOKEN == $E3)) { WAIT_WHOLE = BUFFER[AT]; AT = AT + 1; }
        IF ((TOKEN == $E1) OR (TOKEN == $E4)) { WAIT_WHOLE = BUFFER[AT] + BUFFER[AT + 1] * 256; AT = AT + 2; }
        IF ((TOKEN == $E2) OR (TOKEN == $E3) OR (TOKEN == $E4)) { FRACTION = BUFFER[AT] + BUFFER[AT + 1] * 256; AT = AT + 2; }
        REG = BUFFER[AT]; AT = AT + 1;
    }
    VALUE = BUFFER[AT]; RETURN 1;
}

VALID_MULTI_REG()
VAR WORD CHANNEL_VALUE;
{
    CHANNEL_VALUE=REG AND 3; IF (REG==$28) { CHANNEL_VALUE=VALUE AND 3; }
    IF (CHANNEL_VALUE>2) { RETURN 0; }
    IF ((FORMAT_CHANNELS AND (1+CHANNEL_VALUE+CHANNEL_VALUE/2))==0) { RETURN 0; }
    IF (REG == $28) { RETURN ((VALUE AND 15) <= 2); }
    IF ((REG >= $B0) AND (REG <= $B2)) { RETURN (VALUE <= 63); }
    IF (((REG >= $A0) AND (REG <= $A2)) OR ((REG >= $A4) AND (REG <= $A6))) { RETURN 1; }
    RETURN ((REG >= $30) AND (REG <= $9E) AND ((REG AND 3) != 3));
}

SOUND_CALL()
{
    #ASM
    LD HL,0
    ADD HL,SP
    LD A,H
    CP 20H
    JR C,SF_STACK_OK
    CP 40H
    JR C,SF_STACK_BAD
    CP 80H
    JR C,SF_CODE_STACK
    CP 0E0H
    JR C,SF_STACK_BAD
    ; The SLANG command has a high stack. A4 must use window4, not
    ; window7. Its buffers are C000h or the embedded demo below8000h.
    LD A,(_V_SOUND_OP)
    CP 4
    JR NZ,SF_STACK_OK
    LD BC,(_V_DATA_LENGTH)
    LD A,B
    CP 20H
    JR C,SF_SMALL_SOURCE
    JR NZ,SF_LARGE_SOURCE
    LD A,C
    OR A
    JR Z,SF_SMALL_SOURCE
SF_LARGE_SOURCE:
    LD HL,(_V_DATA_ADDRESS)
    LD DE,8000H
    OR A
    SBC HL,DE
    JR NZ,SF_STACK_BAD
    JR SF_STACK_OK
SF_SMALL_SOURCE:
    LD HL,(_V_DATA_ADDRESS)
    LD A,H
    CP 0A0H
    JR NC,SF_STACK_OK
    LD BC,(_V_DATA_LENGTH)
    ADD HL,BC
    JR C,SF_STACK_BAD
    LD DE,8000H
    OR A
    SBC HL,DE
    JR C,SF_STACK_OK
    JR Z,SF_STACK_OK
    JR SF_STACK_BAD
    JR SF_STACK_OK
SF_CODE_STACK:
    ; Large uploads temporarily map4000h..7FFFh: never hide the stack.
    LD A,(_V_SOUND_OP)
    CP 4
    JR NZ,SF_STACK_OK
    LD HL,(_V_DATA_LENGTH)
    LD DE,2001H
    OR A
    SBC HL,DE
    JR NC,SF_STACK_BAD
SF_STACK_OK:
    LD DE,(_V_DATA_ADDRESS)
    LD BC,(_V_DATA_LENGTH)
    LD A,(_V_SOUND_OP)
    CALL SOUND_API
    LD (_HL),HL
    LD HL,0
    JR NC,SF_SAVE_RESULT
    ; API error is already saved in _HL. Do not replace it with zero.
    INC HL
    JR SF_SAVE_RESULT
SF_STACK_BAD:
    LD HL,$9001
    LD (_HL),HL
    LD HL,1
SF_SAVE_RESULT:
    LD (_V_SOUND_FAILED),HL
    #END
    RETURN ^HL;
}
SELECT_DEMO()
{
    #ASM
    LD HL,SF_DEMO
    LD (_V_DATA_ADDRESS),HL
    LD HL,SF_DEMO_END-SF_DEMO
    LD (_V_DATA_LENGTH),HL
    JP SF_EMBEDDED_END
SF_DEMO:
    INCLUDE "SCALE_SEQUENCE.inc"
SF_DEMO_END:
    INCLUDE "../../sound/API.INC"
SF_EMBEDDED_END:
    #END
}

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

STAGE_NAME(BYTE NAME[])
{
    ^HL = NAME;
    #ASM
    LD HL,(_HL)
    LD DE,0A01H
    LD B,64
DP_STAGE:
    LD A,(HL)
    LD (DE),A
    INC HL
    INC DE
    OR A
    JR Z,DP_STAGED
    DJNZ DP_STAGE
DP_STAGED:
    #END
}

CHECK_BUFFER()
{
    #ASM
    IN A,(0B4H)
    PUSH AF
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
    CP 0D8H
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
    POP AF
    OUT (0B4H),A
    JP DP_MAP_DATA_END
DP_CPU: DS 8
DP_MAP_DATA_END:
    #END
}
CHECK_BUFFER4()
{
    #ASM
    IN A,(0B4H)
    PUSH AF
    LD HL,DP4_CPU
    LD BC,08B5H
    XOR A
    OUT (0B4H),A
    INIR
    LD HL,0
    LD (_HL),HL
    LD A,(DP4_CPU+4)
    AND 3FH
    CP 30H
    JR NC,DP4_MAP_END
    LD D,A
    LD L,A
    LD H,0
    LD BC,0540H
    ADD HL,BC
    LD A,(HL)
    CP 0D8H
    JR NZ,DP4_MAP_END
    LD HL,DP4_CPU
    LD B,8
    LD C,0
DP4_MAP_SCAN:
    LD A,C
    CP 4
    JR Z,DP4_MAP_NEXT
    LD A,(HL)
    AND 3FH
    CP D
    JR Z,DP4_MAP_END
DP4_MAP_NEXT:
    INC HL
    INC C
    DJNZ DP4_MAP_SCAN
    LD HL,1
    LD (_HL),HL
DP4_MAP_END:
    POP AF
    OUT (0B4H),A
    JP DP4_MAP_DATA_END
DP4_CPU: DS 8
DP4_MAP_DATA_END:
    #END
}
CHECK_BUFFER5()
{
    #ASM
    IN A,(0B4H)
    PUSH AF
    LD HL,DP5_CPU
    LD BC,08B5H
    XOR A
    OUT (0B4H),A
    INIR
    LD HL,0
    LD (_HL),HL
    LD A,(DP5_CPU+5)
    AND 3FH
    CP 30H
    JR NC,DP5_MAP_END
    LD D,A
    LD L,A
    LD H,0
    LD BC,0540H
    ADD HL,BC
    LD A,(HL)
    CP 0D8H
    JR NZ,DP5_MAP_END
    LD HL,DP5_CPU
    LD B,8
    LD C,0
DP5_MAP_SCAN:
    LD A,C
    CP 5
    JR Z,DP5_MAP_NEXT
    LD A,(HL)
    AND 3FH
    CP D
    JR Z,DP5_MAP_END
DP5_MAP_NEXT:
    INC HL
    INC C
    DJNZ DP5_MAP_SCAN
    LD HL,1
    LD (_HL),HL
DP5_MAP_END:
    POP AF
    OUT (0B4H),A
    JP DP5_MAP_DATA_END
DP5_CPU: DS 8
DP5_MAP_DATA_END:
    #END
}
CHECK_BUFFER6()
{
    #ASM
    IN A,(0B4H)
    PUSH AF
    LD HL,DP6_CPU
    LD BC,08B5H
    XOR A
    OUT (0B4H),A
    INIR
    LD HL,0
    LD (_HL),HL
    LD A,(DP6_CPU+6)
    AND 3FH
    CP 30H
    JR NC,DP6_MAP_END
    LD D,A
    LD L,A
    LD H,0
    LD BC,0540H
    ADD HL,BC
    LD A,(HL)
    CP 0D8H
    JR NZ,DP6_MAP_END
    LD HL,DP6_CPU
    LD B,8
    LD C,0
DP6_MAP_SCAN:
    LD A,C
    CP 6
    JR Z,DP6_MAP_NEXT
    LD A,(HL)
    AND 3FH
    CP D
    JR Z,DP6_MAP_END
DP6_MAP_NEXT:
    INC HL
    INC C
    DJNZ DP6_MAP_SCAN
    LD HL,1
    LD (_HL),HL
DP6_MAP_END:
    POP AF
    OUT (0B4H),A
    JP DP6_MAP_DATA_END
DP6_CPU: DS 8
DP6_MAP_DATA_END:
    #END
}


PREPARE_INFO()
{
    #ASM
    LD HL,DP_INFO_OP
    LD (_HL),HL
    JP DP_INFO_END
DP_INFO_OP:
    CALL DP_DIR
    LD HL,(_V_COUNT)
    LD A,H
    OR A
    JR NZ,DP_INFO_CLEAN
    LD A,L
    CP 1
    JR NZ,DP_INFO_CLEAN
    LD HL,(_V_DIR_ENTRY)
    LD DE,_V_META
    LD BC,32
    LDIR
DP_INFO_CLEAN:
    RST 18H
    DB 43H
    RET
DP_DIR:
    CALL DP_NAME_LEN
    RST 18H
    DB 2CH
    XOR A
    RST 18H
    DB 39H
    LD HL,1000H
    LD DE,32
    LD B,64
    LD C,0
DP_DIR_COUNT:
    LD A,(HL)
    OR A
    JR Z,DP_DIR_NEXT
    LD (_V_DIR_ENTRY),HL
    INC C
DP_DIR_NEXT:
    ADD HL,DE
    DJNZ DP_DIR_COUNT
    LD L,C
    LD H,0
    LD (_V_COUNT),HL
    RET
DP_NAME_LEN:
    LD HL,0A01H
    LD DE,0A01H
    LD B,0
DP_LEN_LOOP:
    LD A,(HL)
    OR A
    RET Z
    INC HL
    INC B
    JR DP_LEN_LOOP
DP_INFO_END:
    #END
}


#include "QUEUE_STDIO.LIB"
MAIN()
{
    VAR WORD RESULT;
    IF (STD_START() == 0) { STD_CLOSE(); RETURN 1; }
    RESULT = COMMAND_MAIN();
    RETURN STD_FINISH(RESULT);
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
