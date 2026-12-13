; PSG-A旋律。MSQ5 feature bit1の曲だけが所有する。効果音は排他。
M_OWN: DB 0
; 再生開始時に前の単発効果音を消し、曲が必要ならAを予約する。
M_BEGIN:
    LD A,(C_FLAGS)
    AND 2
    LD (M_OWN),A
    RET Z
    CALL P_STOP_RAW
    RET C
    LD A,$7E
    LD (P_MIXER),A
    CALL P_WRITE_MIXER
    RET C
    JP OPN_IRQ_FINISH
; BGM停止・終了・異常終了で解放。ドラムB/Cのミキサは保持する。
M_RELEASE:
    LD A,(M_OWN)
    OR A
    RET Z
    XOR A
    LD (M_OWN),A
    JP P_STOP_RAW
; D4=周期下位、D5=周期上位、D6=固定音量。ハードウェアENV禁止。
M_REGISTER:
    CP $D4
    JP C,D_REGISTER_OLD
    CP $D7
    JP NC,S_MULTI_REGISTER
    LD D,A
    LD A,(M_OWN)
    OR A
    JP Z,S_FAILED
    LD A,D
    SUB $D4
    JR Z,M_WRITE
    LD A,E
    CP 16
    JP NC,S_FAILED
    LD A,D
    CP $D5
    LD A,1
    JR Z,M_WRITE
    LD A,8
M_WRITE:
    JP S_WRITE_RECORD
; Carry=1ならBGMが所有中。公開効果音APIは無変更で拒否する。
M_CHECK:
    LD A,(M_OWN)
    OR A
    RET Z
    SCF
    RET
M_CODE_END:
