; Experimental low-level I/O. Not a public API or installed driver.
; Caller owns sound exclusively and has disabled interrupts.
; A=register, E=data; preserves BC/DE/HL/IX/IY and alternate registers.
; Carry=refused/timeout. Partial I/O possible on timeout; do not retry blindly.
; Never enables interrupts, changes maps, or calls IOCS.
OPN_WRITE:
    CP $0E
    JR Z,OPN_REJECT
    CP $0F
    JR Z,OPN_REJECT
    ; Prescaler address selection has side effects: dedicated init required.
    CP $2D
    JR C,OPN_CHECK_MIXER
    CP $30
    JR C,OPN_REJECT
OPN_CHECK_MIXER:
    CP $07
    JR NZ,OPN_VALID
    LD A,E
    AND $C0
    CP $40
    JR NZ,OPN_REJECT
    LD A,$07
OPN_VALID:
    PUSH AF
    CALL Z_CAPTURE
    CALL MON_WRITE
    CALL OPN_WAIT
    JR C,OPN_FAILED
    POP AF
    OUT ($C8),A
    CALL OPN_GUARD
    CALL OPN_WAIT
    RET C
    LD A,E
    OUT ($C9),A
    CALL OPN_GUARD
    JP OPN_WAIT
OPN_FAILED:
    POP AF
OPN_REJECT:
    SCF
    RET
OPN_WAIT:
    PUSH BC
    LD B,0
OPN_BUSY:
    IN A,($C8)
    AND $80
    JR Z,OPN_READY
    DJNZ OPN_BUSY
    POP BC
    SCF
    RET
OPN_READY:
    POP BC
    OR A
    RET
; Provisional conservative fixed delay in addition to BUSY polling.
; B loop is 203 T states, plus PUSH/POP/LD/RET. Target CPU is 6MHz.
; Hardware timing still needs validation. Not derived from emulator BUSY duration.
OPN_GUARD:
    PUSH BC
    LD B,16
OPN_DELAY:
    DJNZ OPN_DELAY
    POP BC
    RET
OPN_END:

; Investigated IOCS has unguarded reads of register0F (74FDh/7508h).
; Finish a driver IRQ by reselecting input port0F, WITHOUT writing its data.
; This is an IOCS compatibility condition, not generic latch restoration.
OPN_IRQ_FINISH:
    CALL OPN_WAIT
    RET C
    LD A,$0F
    OUT ($C8),A
    CALL OPN_GUARD
    JP OPN_WAIT
