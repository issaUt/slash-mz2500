; Administrative recovery layer; requires FILE_TX_CLIENT.INC.
; Adopt a held typed job using the resident key, then STEP exactly that job.
; Never CLAIM, submit, abort or release implicitly. Caller decides recovery.
FTX_RESUME:
 CALL FTX_VIEW
 RET C
 LD A,(FTX_DIAG)
 SUB 2
 JP NZ,FTX_BAD
 LD A,(FTX_DIAG+1)
 DEC A
 CP 2
 JP NC,FTX_BAD
 LD A,(FTX_DIAG+2)
 LD HL,FTX_DIAG+3
 OR (HL)
 JP Z,FTX_BAD
 LD HL,FTX_PACKET
 LD (HL),2
 INC HL
 LD (HL),0
 LD DE,FTX_PACKET+2
 LD BC,3
 LDIR
 LD HL,FTX_DIAG+12
 LD DE,FTX_PACKET+5
 LD BC,16
 LDIR
 LD HL,FTX_RESULT
 LD (FTX_PACKET+21),HL
 LD B,23
 JP FTX_WAIT
FTX_BAD:
 LD HL,$9001
 SCF
 RET
; Recover the held local job before any new native request can overwrite receipt.
FTX_RECOVER_LOCAL:
 CALL FTX_VIEW
 RET C
 LD A,(FTX_DIAG)
 CP 2
 JP NZ,FTX_BAD
 LD A,(FTX_DIAG+1)
 OR A
 RET Z
 LD A,(FTX_DIAG+2)
 LD HL,FTX_DIAG+3
 OR (HL)
 JR Z,FTX_RECOVER_CAPTURE
 CALL FTX_RESUME
 RET C
FTX_RECOVER_CAPTURE:
 CALL FTX_VIEW
 RET C
 LD A,(FTX_DIAG+1)
 CP 1
 RET NZ
 LD A,2
 CALL FTX_LOCAL
 JR NC,FTX_RECOVER_VIEW
 ; Safe only when CLAIM never allocated any native request ID.
 LD A,4
 CALL FTX_LOCAL
 RET C
FTX_RECOVER_VIEW:
 JP FTX_VIEW
FTX_RECOVERY_END:
