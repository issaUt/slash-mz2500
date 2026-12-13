; PSGの瞬時値とは別に、前回読取後の可聴設定ピークを保持する。
; 画面更新間に鳴って止まるドラムも捕捉する。波形振幅の測定ではない。
MON_PSG_CAPTURE:
    PUSH BC
    PUSH DE
    LD A,(MON_VALUES+28)
    LD C,A
    LD HL,MON_VALUES+29
    LD DE,MON_PSG_PEAKS
    LD B,3
MON_PSG_CAPTURE_NEXT:
    LD A,C
    AND 9
    CP 9
    JR Z,MON_PSG_CAPTURE_SKIP
    LD A,(HL)
    BIT 4,A
    JR Z,MON_PSG_FIXED
    LD A,15
    JR MON_PSG_LEVEL
MON_PSG_FIXED:
    AND 15
MON_PSG_LEVEL:
    PUSH HL
    LD L,A
    LD A,(DE)
    CP L
    JR NC,MON_PSG_CAPTURE_KEEP
    LD A,L
    LD (DE),A
MON_PSG_CAPTURE_KEEP:
    POP HL
MON_PSG_CAPTURE_SKIP:
    INC HL
    INC DE
    SRL C
    DJNZ MON_PSG_CAPTURE_NEXT
    POP DE
    POP BC
    RET

; 29..31: PSG A/B/Cの読取間ピーク（0..15）。読取後だけクリア。
MON_PSG_PEAK_READ:
    SUB 29
    CP 3
    JP NC,MON_BAD
    LD HL,MON_PSG_PEAKS
    CALL MON_PSG_PEAK_ADDRESS
    LD A,(HL)
    LD (HL),0
    LD L,A
    LD H,0
    OR A
    RET
MON_PSG_PEAK_ADDRESS:
    ADD A,L
    LD L,A
    RET NC
    INC H
    RET

MON_PSG_PEAKS: DS 3,0

MON_TIME:
    LD HL,(MON_TICKS)
    XOR A
    RET
MON_BAD:
    LD HL,0
    LD A,2
    SCF
    RET
