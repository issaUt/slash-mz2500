; SOURCE18: guarded literal IOCS file removal. Called with FILE worker mapped.
; The manager tail has space; sound gates and existing FILE buffers do not move.
KFS_DELETE:
 LD A,(FIO_WIDE)
 OR A
 JP NZ,FIO_BAD
 LD HL,(FIO_OWNER)
 LD DE,(RW_OWNER)
 LD A,H
 OR L
 OR D
 OR E
 JP NZ,FIO_STATE
 CALL FR_NORMALIZE
 LD A,H
 OR L
 RET NZ
 LD A,(FH_BACKEND)
 OR A
 JP NZ,FIO_UNAVAILABLE
 LD HL,(FIO_CONTEXT)
 LD DE,10
 ADD HL,DE
 BIT 0,(HL)
 JP NZ,FIO_BAD
 ; Exact single entry and kinds1..4 only. Directories are never removed here.
 CALL FR_GET_INFO
 LD A,H
 OR L
 RET NZ
 LD HL,KFD_DELETE_OP
 JP FIO_TRY
KFD_DELETE_OP:

 ; slash用：2Dhは内部で2Chのパス解析を行う。先にFI_SELECTで解析すると
 ; 0A01hからデバイス指定が消え、再解析でカレント側を削除対象にしてしまう。
 ; カレントの基準だけ用意し、元の完全な指定を2Dhへ一度だけ渡す。
 CALL FI_CURRENT
 CALL FR_STAGE_PATH

 LD HL,$0A01
 LD DE,$0A01
 LD B,0
KFD_LENGTH:
 LD A,(HL)
 OR A
 JR Z,KFD_NAME_READY
 INC HL
 INC B
 JR KFD_LENGTH
KFD_NAME_READY:
 RST $18
 DB $2D
 OR A
 RST $18
 DB $3D
 RST $18
 DB $43
 RET
