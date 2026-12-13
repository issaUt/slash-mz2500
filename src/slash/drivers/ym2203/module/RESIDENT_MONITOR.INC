; 表示専用のレジスタ履歴。波形振幅ではなく設定・発音状態を返す。
; 割込み内の探索ループを避け、対象アドレスから直接ワーク位置を計算する。
MON_WRITE:
    PUSH HL
    CP $28
    JR NZ,MON_REGISTER
    LD A,E
    AND 3
    CP 3
    JR Z,MON_DONE
    CALL MON_ADDRESS
    LD A,E
    AND $F0
    LD (HL),A
    OR A
    JR Z,MON_DONE
    ; 同じ値の連続キーオンも数える。キーオフでは増やさない。
    LD A,E
    AND 3
    ADD A,A
    LD HL,MON_ATTACKS
    ADD A,L
    LD L,A
    JR NC,MON_ATTACK_AT
    INC H
MON_ATTACK_AT:
    INC (HL)
    JR NZ,MON_DONE
    INC HL
    INC (HL)
    JR MON_DONE
MON_REGISTER:
    CP $40
    JR C,MON_PSG
    CP $4F
    JR C,MON_TL
    CP $A0
    JR C,MON_DONE
    CP $A7
    JR NC,MON_DONE
    AND 7
    ADD A,20
    JR MON_STORE
MON_TL:
    AND 15
    ADD A,4
    JR MON_STORE
MON_PSG:
    CP 7
    JR C,MON_DONE
    CP 11
    JR NC,MON_DONE
    ADD A,21
MON_STORE:
    PUSH AF
    LD HL,MON_VALUES
    ADD A,L
    LD L,A
    JR NC,MON_STORE_AT
    INC H
MON_STORE_AT:
    LD (HL),E
    POP AF
    CP 28
    CALL NC,MON_PSG_CAPTURE
MON_DONE:
    POP HL
    RET
MON_ADDRESS:
    LD HL,MON_VALUES
    ADD A,L
    LD L,A
    RET NC
    INC H
    RET
; APIゲートが割込みを禁止するので、WORDも途中値にならない。
MON_READ:
    LD A,B
    OR A
    JP NZ,MON_BAD
    LD A,C
    CP 25
    JP Z,MON_TIME
    JR NC,MON_ATTACK_READ
    LD HL,MON_SELECTORS
    ADD HL,BC
    LD A,(HL)
    CALL MON_ADDRESS
    LD L,(HL)
    LD H,0
    XOR A
    RET
; 26～28: FM1～3の16bitキーオン回数。周回しても差分で検知可能。
MON_ATTACK_READ:
    CP 29
    JP NC,MON_PSG_PEAK_READ
    SUB 26
    CP 3
    JP NC,MON_BAD
    ADD A,A
    LD HL,MON_ATTACKS
    ADD A,L
    LD L,A
    JR NC,MON_ATTACK_WORD
    INC H
MON_ATTACK_WORD:
    LD A,(HL)
    INC HL
    LD H,(HL)
    LD L,A
    XOR A
    RET
MON_SELECTORS:
    DB 0,1,2,4,8,12,16,5,9,13,17,6,10,14,18
    DB 20,24,21,25,22,26,28,29,30,31
MON_VALUES: DS 32,0
MON_TICKS: DW 0
MON_ATTACKS: DW 0,0,0
MON_END:
