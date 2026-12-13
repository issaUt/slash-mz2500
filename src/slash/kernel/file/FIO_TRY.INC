FIO_TRY:
; function IOCS_TRY
    LD (IT_OP),HL
    LD A,I
    PUSH AF
    POP HL
    LD (0FE44H),HL
    DI
    ; FDF0 is part of the caller's guarded resident image. Borrow it only
    ; during the protected IOCS call, including its exceptional exit.
    LD HL,$FDF0
    LD DE,FIO_STUB_SAVE
    LD BC,FIO_ERROR_STUB_END-FIO_ERROR_STUB
    LDIR
    LD HL,FIO_ERROR_STUB
    LD DE,$FDF0
    LD BC,FIO_ERROR_STUB_END-FIO_ERROR_STUB
    LDIR
    LD (0FE38H),SP
    LD (0FE3AH),IY
    LD (0FE3CH),IX
    LD HL,(059EH)
    LD (0FE3EH),HL
    LD HL,IT_RECOVER
    LD (0FE42H),HL
    LD HL,0
    LD (0FE40H),HL
    LD HL,0FE30H
    LD BC,08B5H
    XOR A
    OUT (0B4H),A
    INIR
    LD HL,0570H
    LD DE,0FE48H
    LD BC,24
    LDIR
    ; IOCSのエラー共通出口はコールバック前に0570hへCPUマップを戻す。
    ; 捕捉中は固定部と呼出元をその既定マップにも残す。
    LD HL,0FE30H
    LD DE,0570H
    LD BC,8
    LDIR
    LD HL,0FDF0H
    LD (059EH),HL
    EI
    CALL IT_CALL
    JR IT_FINISH
IT_RECOVER:
    ; 共通出口のERCVR/ERRXを通過した後にコールバックが来るため、二重回復しない。
IT_FINISH:
    DI
    LD HL,(0FE3EH)
    LD (059EH),HL
    LD HL,FIO_STUB_SAVE
    LD DE,$FDF0
    LD BC,FIO_ERROR_STUB_END-FIO_ERROR_STUB
    LDIR
    LD HL,0FE48H
    LD DE,0570H
    LD BC,24
    LDIR
    LD HL,0FE30H
    LD BC,08B5H
    XOR A
    OUT (0B4H),A
    OTIR
    LD IY,(0FE3AH)
    LD IX,(0FE3CH)
    LD A,(0FE40H)
    LD L,A
    LD H,0
    LD (FIO_STATUS),HL
    LD HL,(0FE44H)
    PUSH HL
    POP AF
    JP PO,IT_END
    EI
    JP IT_END
IT_CALL:
    LD HL,(IT_OP)
    JP (HL)
IT_OP: DW 0
IT_END:
 LD HL,(FIO_STATUS)
    

 RET

FIO_STUB_SAVE: DS FIO_ERROR_STUB_END-FIO_ERROR_STUB,0
FIO_TRY_END:
