; Shared exact-length transfer from the resident FILE reader.
; HL=destination, BC=0..256. Caller binds DEST/COUNT/BOUNCE and SHORT_ERROR.
; Success: CF=0, HL=0, DE=destination+count. Failure leaves destination untouched.
; The bounce buffer must not overlap the client request/reply/token region.
SLSRC_READ_EXACT:
 LD (SLSRC_X_DEST),HL
 LD (SLSRC_X_COUNT),BC
 LD HL,SLSRC_X_BOUNCE
 CALL SLFR_READ
 CALL SLSRC_X_WAIT
 RET C
 LD HL,(SLFR_REPLY+2)
 LD DE,(SLSRC_X_COUNT)
 OR A
 SBC HL,DE
 JR NZ,SLSRC_X_SHORT
 LD BC,(SLSRC_X_COUNT)
 LD DE,(SLSRC_X_DEST)
 LD A,B
 OR C
 JR Z,SLSRC_X_OK
 LD HL,SLSRC_X_BOUNCE
 LDIR
SLSRC_X_OK:
 LD HL,0
 OR A
 RET
SLSRC_X_SHORT:
 LD HL,SLSRC_X_SHORT_ERROR
 SCF
 RET
SLSRC_X_WAIT:
 RET NC
 LD A,H
 CP $96
 RET NZ
 LD A,L
 CP 1
 RET NZ
 JP SLFR_WAIT
