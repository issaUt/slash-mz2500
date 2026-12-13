; 圧縮MSQの同時刻レコードを直接処理する。待ち/制御トークンは従来経路。
; ファイル形式を変えず、毎回の先読み・待ち0検査・汎用復号を省く。
; レコード残数、入力末尾、更新件数、レジスタ検査、出力予算は省略しない。
C_AFTER_WRITE:
    DEC B
    LD HL,(S_LEFT)
    LD A,H
    OR L
    JP Z,S_FAILED
    LD HL,(S_POINTER)
    ; 全トークンは最低2バイト。先に2バイト分の境界を検査。
    PUSH HL
    LD DE,(C_END)
    INC HL
    INC HL
    OR A
    SBC HL,DE
    POP HL
    JR C,C_AFTER_SIZE_OK
    JP NZ,S_FAILED
C_AFTER_SIZE_OK:
    LD A,(HL)
    CP $E0
    JR NC,C_AFTER_SLOW
    LD C,A
    LD A,B
    OR A
    JP Z,S_FAILED
    LD A,C
    INC HL
    LD E,(HL)
    INC HL
    LD (S_POINTER),HL
    LD HL,(S_LEFT)
    DEC HL
    LD (S_LEFT),HL
    ; FMオペレータ設定は、同じ検査を短い経路で実行する。
    CP $30
    JR C,C_AFTER_GENERIC
    CP $9F
    JR NC,C_AFTER_GENERIC
    AND 3
    CP 3
    JP Z,S_FAILED
    LD A,(C_KIND)
    CP 2
    JR NC,C_AFTER_OPERATOR
    LD A,C
    AND 3
    JP NZ,S_FAILED
C_AFTER_OPERATOR:
    LD A,(C_COST)
    OR A
    JP Z,S_FAILED
    DEC A
    LD (C_COST),A
    LD A,C
    CALL FRAME_WRITE
    JP C,S_FAILED
    JP C_AFTER_WRITE
C_AFTER_GENERIC:
    LD A,C
    CALL C_CHARGE
    JP C,S_FAILED
    JP C_RECORD_MIX_DISPATCH
C_AFTER_SLOW:
    CALL S_LOAD_WAIT
    RET C
    LD A,B
    OR A
    JP NZ,S_NEXT_RECORD
    LD HL,(S_WAIT_LEFT)
    LD A,H
    OR L
    JP Z,S_FAILED
    JP S_FINISH_IRQ

; 1更新は最大64レコード、負荷80点。短縮オペレータ設定1点、その他2点。
; ループ境界でも残予算を引き継ぎ、壊れた列も処理量を超えて走らせない。
C_COST: DB 0
C_CHARGE:
    PUSH AF
    CP $30
    JR C,C_CHARGE_SLOW
    CP $9F
    JR NC,C_CHARGE_SLOW
    AND 3
    CP 3
    JR Z,C_CHARGE_SLOW
    LD A,1
    JR C_CHARGE_ADD
C_CHARGE_SLOW:
    LD A,2
C_CHARGE_ADD:
    LD D,A
    LD A,(C_COST)
    SUB D
    JR C,C_CHARGE_BAD
    LD (C_COST),A
    POP AF
    OR A
    RET
C_CHARGE_BAD:
    POP AF
    SCF
    RET
