; Foreground HOST enumeration, same opaque256 context as reader.
; B=3 resolve,4 enum OPEN,5 next(full HOST path to ptr+2),6 close.
; +9 backend,+10 path flags,+6 count,+8 flags(kind high nibble/EOF bit2).
FH_AUX:
 LD A,(FIO_MODE)
 CP 3
 JP Z,FH_NORMALIZE
 CP 4
 JP Z,FH_ENUM_OPEN
 CP 7
 JP NC,FIO_BAD
 CP 5
 LD A,4
 JR Z,FH_ENUM_MODE
 LD A,2
FH_ENUM_MODE:
 LD (FH_MODE),A
 LD A,8
 LD (FH_LOCAL_OP),A
 JP FH_ENUM_COMMAND
FH_ENUM_OPEN:
 CALL FH_NORMALIZE
 LD A,H
 OR L
 RET NZ
 LD A,(FH_BACKEND)
 CP 1
 JP NZ,FIO_UNAVAILABLE
 XOR A
 LD (FH_MODE),A
 LD A,8
 LD (FH_LOCAL_OP),A
 JP FH_OPEN_REQUEST
; Close only a slot whose OPEN was attempted by this service, retaining the first error.
FH_IOCS_OPEN_RECOVER:
 PUSH HL
 LD A,(FIO_TOUCHED)
 OR A
 JR Z,FH_OPEN_RECOVER_DONE
 LD HL,FIO_CLOSE_OP
 CALL FIO_TRY
FH_OPEN_RECOVER_DONE:
 POP HL
 RET
FIO_TOUCHED: DB 0
FH_AUX_END:
