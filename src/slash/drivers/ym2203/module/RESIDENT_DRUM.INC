; ドラムはPSG-B、独立効果音はPSG-A。ノイズ周期だけは共有する。
D_ENABLED: DB 0
D_ACTIVE: DB 0
D_LEFT: DB 0
D_MODE: DB 0
D_VOLUME: DB 15
D_MIXER: DB $7F
D_TABLE: DW 0
D_INSTRUMENTS:
    DB 5,0
    DW D_KICK
    DB 5,1
    DW D_SNARE
    DB 2,1
    DW D_CLOSED
    DB 7,1
    DW D_OPEN
D_KICK: DW 500
    DB 15
    DW 700
    DB 13
    DW 1000
    DB 10
    DW 1400
    DB 7
    DW 1800
    DB 3
D_SNARE: DW 8
    DB 15
    DW 8
    DB 11
    DW 8
    DB 8
    DW 8
    DB 4
    DW 8
    DB 1
D_CLOSED: DW 1
    DB 13
    DW 1
    DB 5
D_OPEN: DW 1
    DB 13
    DW 1
    DB 11
    DW 1
    DB 8
    DW 1
    DB 6
    DW 1
    DB 4
    DW 1
    DB 2
    DW 1
    DB 1
; 仮想レジスタD0=打撃1..4、D1=PSG最大音量0..15。音源へ直接送らない。
D_REGISTER:
D_REGISTER_OLD:
    CP $D0
    JR Z,D_TRIGGER
    CP $D2
    JP Z,R_TRIGGER
    CP $D3
    JP Z,R_VOLUME_SET
    CP $D1
    JP NZ,S_MULTI_REGISTER
    LD A,E
    CP 16
    JP NC,S_FAILED
    LD (D_VOLUME),A
    JP S_AFTER_WRITE
D_TRIGGER:
    LD A,E
    OR A
    JR NZ,D_TRIGGER_NOTE
    LD (D_LEFT),A
    INC A
    LD (D_ACTIVE),A
    JP S_AFTER_WRITE
D_TRIGGER_NOTE:
    LD A,E
    DEC A
    CP 4
    JP NC,S_FAILED
    ADD A,A
    ADD A,A
    LD L,A
    LD H,0
    LD DE,D_INSTRUMENTS
    ADD HL,DE
    LD A,(HL)
    LD (D_LEFT),A
    INC HL
    LD A,(HL)
    LD (D_MODE),A
    INC HL
    LD E,(HL)
    INC HL
    LD D,(HL)
    LD (D_TABLE),DE
    LD A,1
    LD (D_ACTIVE),A
    JP S_AFTER_WRITE
; 既存PSG-A更新後にBのエンベロープを1段進める。
; PSG更新順はA効果音→B打楽器→Cクラッシュ。ノイズ発生器は全チャンネル共用。
; 正式版では停止時にだけ再消音する。周期的再設定のPSGTESTは未採用。
D_PSG_TICK:
    CALL D_EFFECT_TICK
    RET C
    LD A,(Z_PAUSED)
    OR A
    RET NZ
    CALL D_TICK
    JP C,S_FAILED
    CALL R_TICK
    JP C,S_FAILED
    RET
D_EFFECT_TICK:
    LD A,(P_ACTIVE)
    JP P_TICK+3
D_TICK:
    LD A,(D_ACTIVE)
    OR A
    RET Z
    LD A,(D_LEFT)
    OR A
    JP Z,D_STOP
    LD HL,D_LEFT
    DEC (HL)
    LD HL,(D_TABLE)
    LD E,(HL)
    INC HL
    LD D,(HL)
    INC HL
    LD C,(HL)
    INC HL
    LD (D_TABLE),HL
    LD A,(D_MODE)
    OR A
    JR NZ,D_NOISE
    LD A,2
    CALL OPN_WRITE
    RET C
    LD E,D
    LD A,3
    CALL OPN_WRITE
    RET C
    LD A,$7D
    JR D_LEVEL
D_NOISE:
    ; PSG-Aノイズ効果音を優先し、Bは消音したまま時間だけ進める。
    LD A,(P_MIXER)
    BIT 3,A
    JR Z,D_NOISE_SKIPPED
    LD A,6
    CALL OPN_WRITE
    RET C
D_NOISE_SKIPPED:
    LD A,$6F
D_LEVEL:
    LD (D_MIXER),A
    LD A,(D_VOLUME)
    CP C
    JR C,D_LIMITED
    LD A,C
D_LIMITED:
    LD E,A
    LD A,9
    CALL V_WRITE
    RET C
    CALL P_WRITE_MIXER
    RET C
    JP OPN_IRQ_FINISH
; B打楽器の終了。内部状態だけでなく音量R9と合成ミキサR7も更新する。
D_STOP:
    XOR A
    LD (D_ACTIVE),A
    LD (D_LEFT),A
    LD A,$7F
    LD (D_MIXER),A
    LD E,0
    LD A,9
    CALL V_WRITE
    RET C
    CALL P_WRITE_MIXER
    RET C
    JP OPN_IRQ_FINISH
D_KEYOFF:
    CALL M_RELEASE
    RET C
    CALL R_STOP
    RET C
    CALL D_STOP
    RET C
    LD A,(S_FORMAT)
    JP S_KEYOFF+3
; 呼出元P_ACTIVE/P_MODEは変更しない。AとBのミキサだけ合成する。
P_MIXER: DB $7F
; 各所有者のミキサをAND合成する。R7の1は無効、0は有効。
; Aのノイズ効果音が使用中はB/Cのノイズを抑制し、I/O方向ビットは保持する。
P_WRITE_MIXER:
    LD A,(D_MIXER)
    LD E,A
    LD A,(R_MIXER)
    AND E
    LD E,A
    LD A,(P_MIXER)
    BIT 3,A
    JR NZ,P_MIX_ALLOWED
    SET 4,E
    SET 5,E
P_MIX_ALLOWED:
    AND E
    LD E,A
    LD A,7
    JP OPN_WRITE
; PSG-CクラッシュはBの打撃と独立して減衰する。
; ノイズ周期の優先順位はA効果音 > Bスネア等 > Cクラッシュ。
R_ACTIVE: DB 0
R_LEFT: DB 0
R_VOLUME: DB 15
R_MIXER: DB $7F
R_POINTER: DW 0
R_LEVELS: DB 15,15,14,14,13,13,12,12,11,11,10,10,9,9,8,8
    DB 7,7,6,6,5,5,4,4,3,3,2,2,1,1,1,1
R_TRIGGER:
    LD A,E
    CP 2
    JP NC,S_FAILED
    OR A
    JR Z,R_CHOKE
    LD HL,R_LEVELS
    LD (R_POINTER),HL
    LD A,32
R_CHOKE:
    LD (R_LEFT),A
    LD A,1
    LD (R_ACTIVE),A
    JP S_AFTER_WRITE
R_VOLUME_SET:
    LD A,E
    CP 16
    JP NC,S_FAILED
    LD (R_VOLUME),A
    JP S_AFTER_WRITE
R_TICK:
    LD A,(R_ACTIVE)
    OR A
    RET Z
    LD A,(R_LEFT)
    OR A
    JP Z,R_STOP
    LD HL,R_LEFT
    DEC (HL)
    LD HL,(R_POINTER)
    LD C,(HL)
    INC HL
    LD (R_POINTER),HL
    LD A,(P_MIXER)
    BIT 3,A
    JR Z,R_NOISE_SHARED
    LD A,(D_MIXER)
    BIT 4,A
    JR Z,R_NOISE_SHARED
    LD A,6
    LD E,1
    CALL OPN_WRITE
    RET C
R_NOISE_SHARED:
    LD A,$5F
    LD (R_MIXER),A
    LD A,(R_VOLUME)
    CP C
    JR C,R_LEVEL_READY
    LD A,C
R_LEVEL_READY:
    LD E,A
    LD A,10
    CALL V_WRITE
    RET C
    CALL P_WRITE_MIXER
    RET C
    JP OPN_IRQ_FINISH
; Cクラッシュの終了。音量R10を0にして共有ミキサを再合成する。
R_STOP:
    XOR A
    LD (R_ACTIVE),A
    LD (R_LEFT),A
    LD A,$7F
    LD (R_MIXER),A
    LD E,0
    LD A,10
    CALL V_WRITE
    RET C
    CALL P_WRITE_MIXER
    RET C
    JP OPN_IRQ_FINISH
D_CODE_END: