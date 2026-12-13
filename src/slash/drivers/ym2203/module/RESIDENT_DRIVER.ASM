; Resident page: code/state + backups; no application pointers retained.
SOUND_MONITOR EQU 1
ORG $2000
    ; v3 explicit execution profile1: 2000h window, no Pico endpoint.
    DB "sBLK",3,2
    DW RES_DISPATCH,RES_STATUS
    DB 0,0,$FF,2,1,0
    DB "SND2"
RES_SONG_PAGE: DB $FF
; 常駐ページ先頭からの操作振分け。公開ゲートだけを入口とし、未知操作はエラー。
; API番号と引数はAPI.INCおよびdocs/sound/API_DRAFT.mdを参照。
RES_DISPATCH:
    OR A
    JP Z,RES_VERSION
    CP 1
    JP Z,RES_STATUS
    CP 2
    JP Z,RES_STOP
    CP 3
    JP Z,RES_TEST
    CP 4
    JP Z,RES_LOAD
    CP 5
    JP Z,RES_PLAY
    CP 6
    JP Z,RES_RELEASE
    CP 7
    JP Z,FX_BEGIN
    CP 8
    JP Z,X_FX_APPEND
    CP 9
    JP Z,X_FX_COMMIT
    CP 10
    JP Z,X_FX_PLAY
    CP 11
    JP Z,X_FX_STOP
    CP 12
    JP Z,FX_RELEASE
    CP 13
    JP Z,FX_STATUS
    CP 14
    JP Z,B_REGISTER
    CP 15
    JP Z,B_APPEND
    CP 16
    JP Z,B_COMMIT
    CP 17
    JP Z,B_RELEASE
    CP 18
    JP Z,B_PLAY
    CP 19
    JP Z,P_TONE
    CP 20
    JP Z,P_NOISE
    CP 21
    JP Z,P_STOP
    CP 22
    JP Z,P_STATUS
    CP 23
    JP Z,MON_READ
    CP 24
    JP Z,CLOCK_READ
    CP $FA
    JP Z,C_MIX_FAILED
    CP $FB
    JP Z,C_BGM_STATUS
    CP 26
    JP Z,C_FORMAT_CAPS
    CP 30
    JP Z,C_FORMAT_READ
    CP 25
    JP Z,SOUND_RESOURCE
    CP 33
    JP Z,V_SET
    CP 34
    JP Z,V_GET
    CP 31
    JP Z,Z_PAUSE
    CP 32
    JP Z,Z_RESUME
    CP 35
    JP Z,B_INFO
    CP $F6
    JP Z,B_SELECT
    CP $F7
    JP Z,RES_PLAY_CURRENT
    CP $FF
    JP Z,RES_TICK
    LD A,2
    LD HL,0
    SCF
    RET
RES_VERSION:
    LD HL,$011A
    XOR A
    RET
RES_STATUS:
    LD A,(ACTIVE)
    LD L,A
    LD A,(ERROR_CODE)
    LD H,A
    XOR A
    RET
; 全停止。BGM・独立効果音・PSGを止める。データの保持と解放は別操作。
RES_STOP:
    XOR A
    LD (Z_PAUSED),A
    CALL P_STOP_RAW
    RET C
    CALL F_STOP
    RET C
    LD A,(SONG_MODE)
    OR A
    JR Z,RES_DIAG_STOP
    CALL S_STOP
    JP RES_SYNC
RES_DIAG_STOP:
    XOR A
    LD (FX_DIAG_BUSY),A
    CALL STOP
    LD HL,0
    RET
RES_TEST:
    LD HL,$9001
    SCF
    RET
INCLUDE "MONITOR_ENGINE.inc"
INCLUDE "RESIDENT_SONG.INC"
S_BOUNDARY:
    XOR A
    RET
INCLUDE "RESIDENT_EFFECT.inc"
INCLUDE "RESIDENT_EFFECT_API.INC"
SONG_MODE: DB 0
SONG_LOADED: DB 0
SONG_BYTES: DW 0
RES_BUSY:
    SCF
    RET
; 50Hz更新の入口。時計を更新し、出力予算を初期化して曲・効果音を進める。
; ディスクI/Oや画面表示は行わず、メモリ上の曲だけを処理する。
RES_TICK:
    CALL CLOCK_TICK
    LD HL,(MON_TICKS)
    INC HL
    LD (MON_TICKS),HL
    CALL RES_SET_BUDGET
    JP RES_ADVANCE
; 曲形式に対応した1更新の上限を設定する。MSQ5では件数と重み付きコストを併用。
; 上限は音色一括更新でもIRQを占有しすぎないための制約で、無制限にしない。
RES_SET_BUDGET:
    LD A,(S_ACTIVE)
    OR A
    JR Z,RES_BUDGET_LEGACY
    LD A,(C_PACKED)
    OR A
    JR Z,RES_BUDGET_LEGACY
    LD A,(C_FLAGS)
    OR A
    JR Z,RES_BUDGET_NORMAL
    LD A,88
    JR RES_BUDGET_SET
RES_BUDGET_LEGACY:
    LD A,(SONG_MODE)
    OR A
    JR Z,RES_BUDGET_NORMAL
    LD A,(S_ACTIVE)
    OR A
    JR Z,RES_BUDGET_NORMAL
    LD A,(S_FORMAT)
    OR A
    JR Z,RES_BUDGET_NORMAL
    BIT 1,A
    JR NZ,RES_BUDGET_MULTI
    LD A,56
    JR RES_BUDGET_SET
RES_BUDGET_MULTI:
    LD A,48
    JR RES_BUDGET_SET
RES_BUDGET_NORMAL:
    ; PSG expiry adds at most two writes; retain64 BGM slots after reserve.
    LD A,(P_ACTIVE)
    OR A
    LD A,64
    JR Z,RES_BUDGET_SET
    LD A,68
RES_BUDGET_SET:
    LD (RES_FRAME_LEFT),A
    LD A,(P_ACTIVE)
    OR A
    RET Z
    ; Reserve headroom for two PSG mute writes on this IRQ.
    LD HL,RES_FRAME_LEFT
    DEC (HL)
    DEC (HL)
    DEC (HL)
    DEC (HL)
    RET
RES_ADVANCE:
    LD A,(Z_PAUSED)
    OR A
    JP NZ,RES_EFFECT_TICK
    LD A,(SONG_MODE)
    OR A
    JR NZ,RES_SONG_TICK
    JR RES_EFFECT_TICK
RES_SONG_TICK:
    LD A,4
    CALL SONG_MAP
RES_SONG_NORMAL:
    CALL CLOCK_BGM_TICK
    CALL S_TICK
RES_SONG_DONE:
    CALL SONG_UNMAP
RES_EFFECT_TICK:
    LD A,(SONG_MODE)
    OR A
    JR NZ,RES_EFFECT_ADVANCE
    LD A,(FX_DIAG_BUSY)
    OR A
    JR NZ,RES_EFFECT_ADVANCE
    XOR A
    LD (ACTIVE),A
RES_EFFECT_ADVANCE:
    CALL X_F_TICK
    PUSH AF
    CALL P_TICK
    POP AF
RES_SYNC:
    PUSH AF
    LD A,(SONG_MODE)
    OR A
    JR NZ,RES_SYNC_SONG
    LD A,(FX_DIAG_BUSY)
    JR RES_SYNC_SET
RES_SYNC_SONG:
    LD A,(S_ACTIVE)
RES_SYNC_SET:
    LD (ACTIVE),A
RES_SYNC_EFFECT:
RES_SYNC_NOT_PENDING:
    LD A,(F_ACTIVE)
    LD HL,ACTIVE
    OR (HL)
    LD HL,P_ACTIVE
    OR (HL)
    LD (ACTIVE),A
    LD A,(SONG_MODE)
    OR A
    JR Z,RES_SYNC_DONE
    LD A,(S_ERROR_CODE)
    LD (ERROR_CODE),A
RES_SYNC_DONE:
    POP AF
    LD HL,0
    RET
; 保持済みの曲を開始する。曲の検証・PSG所有権・時計セッションは関連処理で初期化。
RES_PLAY:
    LD BC,0
    CALL B_SELECT
    RET C
RES_PLAY_CURRENT:
    LD A,1
    LD (SONG_MODE),A
    LD A,4
    CALL SONG_MAP
    CALL S_START
    CALL NC,CLOCK_BEGIN
    CALL SONG_UNMAP
    JP RES_SYNC
RES_RELEASE:
    LD BC,0
    JP B_RELEASE_DEFAULT
RES_LOAD:
    LD (B_LOAD_SOURCE),DE
    LD (B_LOAD_LEFT),BC
    LD A,D
    CP $40
    JP C,B_BAD
    PUSH DE
    POP HL
    ADD HL,BC
    JP C,B_BAD
    XOR A
    CALL B_BEGIN_ID
    RET C
    XOR A
    LD (B_CURRENT),A
B_LOAD_NEXT:
    LD BC,(B_LOAD_LEFT)
    LD A,B
    OR A
    JR NZ,B_LOAD_32
    LD A,C
    CP 33
    JR C,B_LOAD_PART
B_LOAD_32:
    LD BC,32
B_LOAD_PART:
    LD DE,(B_LOAD_SOURCE)
    CALL B_APPEND
    JR C,B_LOAD_FAIL
    LD BC,(B_NBYTES)
    LD HL,(B_LOAD_SOURCE)
    ADD HL,BC
    LD (B_LOAD_SOURCE),HL
    LD HL,(B_LOAD_LEFT)
    OR A
    SBC HL,BC
    LD (B_LOAD_LEFT),HL
    LD A,H
    OR L
    JR NZ,B_LOAD_NEXT
    CALL B_COMMIT
    RET C
    LD HL,(B_SIZE)
    OR A
    RET
B_LOAD_FAIL:
    LD A,$FF
    LD (B_STAGE),A
    SCF
    RET
RES_VALIDATE:
B_RELOC_0 EQU $+1
    LD HL,S_SEQUENCE
    LD DE,S_MAGIC
    LD B,4
RES_LOAD_MAGIC:
    LD A,(DE)
    CP (HL)
    JP NZ,RES_INVALID
    INC HL
    INC DE
    DJNZ RES_LOAD_MAGIC
    JP C_VALIDATE
RES_INVALID:
    LD HL,0
    SCF
    RET
; Mapping helpers preserve AF, BC, DE, HL and restore the selected index.
; API/IRQ calls are non-reentrant with interrupts disabled.
MAP_WINDOW: DB 0
MAP_INDEX: DB 0
MAP_OLD: DB 0
; 曲ページを一時的に参照するためのマップ操作。対応するUNMAPまでDIを維持する。
SONG_MAP:
    PUSH AF
    LD (MAP_WINDOW),A
    IN A,($B4)
    LD (MAP_INDEX),A
    LD A,(MAP_WINDOW)
    OUT ($B4),A
    IN A,($B5)
    LD (MAP_OLD),A
    LD A,(MAP_WINDOW)
    OUT ($B4),A
    LD A,(RES_SONG_PAGE)
    OUT ($B5),A
    CALL L_MAP_SECOND
    POP AF
    RET
; 曲参照前のCPUマップとB4選択位置を復元し、呼出元の配置へ戻す。
SONG_UNMAP:
    PUSH AF
    CALL L_UNMAP_SECOND
    LD A,(MAP_WINDOW)
    OUT ($B4),A
    LD A,(MAP_OLD)
    OUT ($B5),A
    LD A,(MAP_INDEX)
    OUT ($B4),A
    POP AF
    RET
; Monitor-enabled resident: at most64 normal writes; fractional limits unchanged.
; Error/stop key-offs bypass this budget so a rejected stream cannot stick on.
RES_FRAME_LEFT: DB 0
FRAME_WRITE:
    CALL RES_RESERVE_SLOT
    RET C
    JP V_WRITE
RES_RESERVE_SLOT:
    PUSH AF
    LD A,(RES_FRAME_LEFT)
    OR A
    JR Z,RES_FRAME_EXHAUSTED
    DEC A
    LD (RES_FRAME_LEFT),A
    POP AF
    OR A
    RET
RES_FRAME_EXHAUSTED:
    POP AF
    SCF
    RET
; PSG activity must not prevent loading/replaying a stopped BGM.
RES_FM_BUSY:
    LD A,(SONG_MODE)
    OR A
    JR Z,RES_FM_DIAG_BUSY
    LD A,(S_ACTIVE)
    JR RES_FM_CHECK_EFFECT
RES_FM_DIAG_BUSY:
    LD A,(FX_DIAG_BUSY)
RES_FM_CHECK_EFFECT:
    LD HL,F_ACTIVE
    OR (HL)
    RET
INCLUDE "RESIDENT_CLOCK.INC"
INCLUDE "RESIDENT_MELODY.INC"
RES_CODE_END:
INCLUDE "RESIDENT_PACKED.INC"
INCLUDE "BANK_STAGE.INC"
INCLUDE "VOLUME_SETGET.INC"
INCLUDE "PAUSE_DATA.INC"
INCLUDE "VOLUME_DATA.INC"
INCLUDE "PSG_UPDATE_CHECK.INC"
EXT_PRE_FX_END:
    DS $3000-$,0
FX_BUFFER EQU $8000
FX_BUFFER_END EQU $8400
INCLUDE "RESIDENT_FX_CONTROL.INC"
    DS $3400-$,0
INCLUDE "RESIDENT_BANK.INC"
RES_QUEUE_CODE_END:
INCLUDE "RESIDENT_PSG.INC"

INCLUDE "RESIDENT_LARGE.INC"
INCLUDE "RESIDENT_DRUM.INC"
INCLUDE "RESIDENT_MONITOR.INC"
INCLUDE "RESIDENT_CLOCK_READ.INC"
INCLUDE "VOLUME_CACHE.INC"
INCLUDE "BANK_TRUNCATE.INC"
EXT_PRE_DESCRIPTOR_END:
    DS $3E00-$,0
; 常駐解除時に戻す低位RAM等の退避領域。固定配置なのでコード拡張で移動しない。
; 旧1800h descriptorは共通管理部と競合するため、本体内へ移す。
; 物理ブロックは明示的に記録。自動スワップは行わない。
SOUND_DESCRIPTOR:
    DB "SNDC",1,0,$FF,$FF,0,0,0,0,$FF,0,0,$FF,$FF
SOUND_DESCRIPTOR_END:
; 操作25: BC=資源番号(0..4)、HL=物理ブロック番号、FFhは未確保。
; 呼出し側に本体内の配置を知らせず、番号だけを値として返す。
; 0=本体、1=現在の曲先頭、2=追加1、3=追加2、4=予約曲。
; 曲切替で先頭ブロックも変わるため、呼出し時の値を読む。
; バッファを渡さないので、管理部が4000hへ現れても書込み先が隠れない。
SOUND_RESOURCE:
    LD A,B
    OR A
    JR NZ,SOUND_RESOURCE_BAD
    LD A,C
    CP 5
    JR NC,SOUND_RESOURCE_BAD
    LD E,A
    LD D,0
    LD HL,SOUND_RESOURCE_OFFSETS
    ADD HL,DE
    LD E,(HL)
    LD HL,SOUND_DESCRIPTOR
    ADD HL,DE
    LD L,(HL)
    LD H,0
    XOR A
    RET
SOUND_RESOURCE_BAD:
    LD HL,$9001
    LD A,2
    SCF
    RET
SOUND_RESOURCE_OFFSETS: DB 6,7,15,16,12
INCLUDE "RESIDENT_FAST.INC"
INCLUDE "MONITOR_EXT.INC"
; 常駐イメージ終端。2000h～3FFFhの1ブロックに収まることをビルドで検査する。
INCLUDE "VOLUME_PROCESS.INC"

B_TRIM_PAGES:
    LD HL,(B_USED)
    LD DE,$3C01
    OR A
    SBC HL,DE
    JR NC,B_TRIM_SECOND
    LD A,($3E10)
    CALL L_RETURN_PAGE
    LD A,$FF
    LD ($3E10),A
B_TRIM_SECOND:
    LD HL,(B_USED)
    LD DE,$1C01
    OR A
    SBC HL,DE
    RET NC
    LD A,($3E0F)
    CALL L_RETURN_PAGE
    LD A,$FF
    LD ($3E0F),A
    OR A
    RET

RES_DRIVER_END:
