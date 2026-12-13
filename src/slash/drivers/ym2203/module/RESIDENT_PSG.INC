; ABI1.6: PSG-A one-shot tone/noise. Exclusive SSG ownership.
; 19 tone: BC=1..4095, D=1..255 starts, D=0 updates active tone; E=0..15.
; Update-only preserves P_LEFT and writes only R0/R1/R8, never mixer/noise/ENV.
; 20 noise: BC=1..31, D/E as above. 21 stop,22 status.
; Valid starts replace the previous PSG effect; invalid requests change nothing.
P_ACTIVE: DB 0
P_ERROR: DB 0
P_LEFT: DB 0
P_MODE: DB 0
P_PERIOD: DW 0
P_REQUEST: DB 0
P_VOLUME: DB 0
P_TONE:
    CALL M_CHECK
    RET C
    LD A,B
    AND $F0
    JP NZ,RES_BUSY
    LD A,B
    OR C
    JP Z,RES_BUSY
    XOR A
    JR P_CHECK
P_NOISE:
    CALL M_CHECK
    RET C
    LD A,B
    OR A
    JP NZ,RES_BUSY
    LD A,C
    OR A
    JP Z,RES_BUSY
    CP 32
    JP NC,RES_BUSY
    LD A,1
P_CHECK:
    LD H,A
    CALL P_DURATION_CHECK
    RET C
    LD A,E
    CP 16
    JP NC,RES_BUSY
    LD A,H
    LD (P_MODE),A
    LD (P_PERIOD),BC
    LD A,D
    LD (P_REQUEST),A
    LD A,E
    LD (P_VOLUME),A
    LD A,D
    OR A
    CALL NZ,P_STOP_RAW
    RET C
    XOR A
    LD (P_ERROR),A
    LD A,(P_MODE)
    OR A
    JR NZ,P_SET_NOISE
    LD A,(P_PERIOD)
    LD E,A
    XOR A
    CALL OPN_WRITE
    JP C,P_FAILED
    LD A,(P_PERIOD+1)
    LD E,A
    LD A,1
    CALL OPN_WRITE
    JP C,P_FAILED
    LD E,$7E
    JR P_SET_MIXER
P_SET_NOISE:
    LD A,(P_PERIOD)
    LD E,A
    LD A,6
    CALL OPN_WRITE
    JP C,P_FAILED
    LD E,$77
P_SET_MIXER:
    LD A,(P_REQUEST)
    OR A
    JR Z,P_SET_VOLUME
    LD A,E
    LD (P_MIXER),A
    CALL P_WRITE_MIXER
    JP C,P_FAILED
P_SET_VOLUME:
    LD A,(P_VOLUME)
    LD E,A
    LD A,8
    CALL OPN_WRITE
    JP C,P_FAILED
    CALL OPN_IRQ_FINISH
    JP C,P_FAILED
    LD A,(P_REQUEST)
    OR A
    JP Z,RES_SYNC
    LD (P_LEFT),A
    LD A,1
    LD (P_ACTIVE),A
    JP RES_SYNC
P_TICK:
    LD A,(P_ACTIVE)
    OR A
    RET Z
    LD HL,P_LEFT
    DEC (HL)
    RET NZ
    JP P_STOP_RAW
P_STOP:
    CALL M_CHECK
    RET C
    CALL P_STOP_RAW
    RET C
    JP RES_SYNC
P_STOP_RAW:
    XOR A
    LD (P_ACTIVE),A
    LD (P_LEFT),A
    LD E,0
    LD A,8
    CALL OPN_WRITE
    JP C,P_FAILED
    LD A,$7F
    LD (P_MIXER),A
    CALL P_WRITE_MIXER
    JP C,P_FAILED
    CALL OPN_IRQ_FINISH
    JP C,P_FAILED
    LD HL,0
    OR A
    RET
P_FAILED:
    LD A,1
    LD (P_ERROR),A
    XOR A
    LD (P_ACTIVE),A
    LD (P_LEFT),A
    LD E,0
    LD A,8
    CALL OPN_WRITE
    LD A,$7F
    LD (P_MIXER),A
    CALL P_WRITE_MIXER
    CALL OPN_IRQ_FINISH
    SCF
    RET
P_STATUS:
    LD A,(P_ACTIVE)
    LD L,A
    LD A,(P_ERROR)
    LD H,A
    XOR A
    RET
P_CODE_END:
