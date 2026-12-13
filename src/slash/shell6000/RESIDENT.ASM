; 6000h窓の切替中も残す実証用固定部。一般的なOS ABIではない。
ORG 0FC00H
BR_ENTER:
    LD (BR_SHELL_SP),SP
    LD (BR_SHELL_IY),IY
    LD (BR_SHELL_IX),IX
    LD HL,(059EH)
    LD (0FECAH),HL
    LD A,I
    PUSH AF
    POP HL
    LD (BR_IFF),HL
    DI
    LD SP,0
    ; CPUマップを基に3種類のソフトマップをアプリ用にする。
    LD HL,BR_CPU
    LD DE,0570H
    LD BC,8
    LDIR
    LD HL,BR_CPU
    LD DE,0578H
    LD BC,8
    LDIR
    LD HL,BR_CPU
    LD DE,0580H
    LD BC,8
    LDIR
    LD A,(BR_PAGE)
    LD (0573H),A
    LD (057BH),A
    LD (0583H),A
    LD A,(BR_PAGE2)
    LD (0574H),A
    LD (057CH),A
    LD (0584H),A
    LD A,3
    OUT (0B4H),A
    LD A,(BR_PAGE)
    OUT (0B5H),A
    LD A,(BR_PAGE2)
    OUT (0B5H),A
    LD A,(0FED0H)
    CP 0FFH
    JR Z,BR_IO_READY
    LD (0575H),A
    LD (057DH),A
    LD (0585H),A
    PUSH AF
    LD A,5
    OUT (0B4H),A
    POP AF
    OUT (0B5H),A
BR_IO_READY:
    ; private IO window is now active.
    EI
    NOP
    DI
    LD SP,0FBF0H
    LD HL,BR_APP_RETURN
    PUSH HL
    LD A,(0FECCH)
    OR A
    JR Z,BR_START
    LD HL,0FDF3H
    LD (059EH),HL
BR_START:
    EI
    JP 06000H
BR_APP_RETURN:
    DI
    LD (BR_EXIT),HL
    LD (BR_APP_SP),SP
    LD SP,0
    LD HL,(0FECAH)
    LD (059EH),HL
    EI
    NOP
    DI
    LD HL,BR_CPU
    LD BC,08B5H
    XOR A
    OUT (0B4H),A
    OTIR
    LD HL,BR_SOFT
    LD DE,0570H
    LD BC,24
    LDIR
    LD IX,(BR_SHELL_IX)
    LD IY,(BR_SHELL_IY)
    LD SP,(BR_SHELL_SP)
    LD HL,(BR_IFF)
    PUSH HL
    POP AF
    RET PO
    EI
    RET
BR_RAW_ERROR:
    LD L,A
    LD H,0
    LD (0FECEH),HL
    LD SP,0FBF0H
    JP BR_APP_RETURN
; 059Ehエラーコールバックから到達。IOCSが隠した窓とスタックを戻して捕捉元へ移る。
BR_IOCS_ERROR:
    DI
    LD (0FE40H),A
    LD A,(0FE41H)
    INC A
    LD (0FE41H),A
    LD SP,0
    LD HL,0FE30H
    LD BC,08B5H
    XOR A
    OUT (0B4H),A
    OTIR
    LD IY,(0FE3AH)
    LD IX,(0FE3CH)
    LD SP,(0FE38H)
    LD HL,(0FE42H)
    EI
    JP (HL)
BR_RESIDENT_CODE_END:
    DS 0FD90H-$,0
BR_COPY:
    DI
    PUSH AF
    LD A,5
    OUT (0B4H),A
    POP AF
    OUT (0B5H),A
    LD DE,0A000H
    LDIR
    LD A,5
    OUT (0B4H),A
    LD A,(BR_CPU+5)
    OUT (0B5H),A
    RET
    DS 0FDF0H-$,0
BR_IOCS_ERROR_ENTRY:
    JP BR_IOCS_ERROR
BR_RAW_ERROR_ENTRY:
    JP BR_RAW_ERROR
    DS 0FE00H-$,0
BR_MAGIC: DW 0D05AH
BR_PAGE: DB 0
BR_PAGE2: DB 0
BR_SHELL_SP: DW 0
BR_SHELL_IY: DW 0
BR_SHELL_IX: DW 0
BR_IFF: DW 0
BR_EXIT: DW 0
BR_APP_SP: DW 0
BR_CPU: DS 8,0
BR_SOFT: DS 24,0
    DS 0FF00H-$,0
; 先頭16バイトをガード、残り240バイトをOSスタック候補とする。
BR_OS_GUARD: DS 15,0A5H
    DB 0A5H
BR_OS_STACK: DS 239,0A5H
    DB 0A5H
BR_RESIDENT_END:
