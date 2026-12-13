; Diagnostic tune removed. Shared status and OPN transport retained.
ACTIVE: DB 0
ERROR_CODE: DB 0
STOP:
    XOR A
    LD (ACTIVE),A
    LD A,$28
    LD E,0
    CALL OPN_WRITE
    JR C,FAILED
    CALL OPN_IRQ_FINISH
    JR C,FAILED
    OR A
    RET
FAILED:
    LD A,1
    LD (ERROR_CODE),A
    XOR A
    LD (ACTIVE),A
    ; Best-effort immediate keyoff; persistent hardware failure is reported.
    LD A,$28
    LD E,0
    CALL OPN_WRITE
    CALL OPN_IRQ_FINISH
    SCF
    RET
INCLUDE "MONITOR_OPN.inc"
DRIVER_END:
