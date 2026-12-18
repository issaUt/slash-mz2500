; 独立起動・40KBアプリ用の実験ブリッジ。FIX版は変更しない。
; 標準ローダーが用意した低位スタックを維持する。
ORG 02000H
    JP BOOT_START
    DB 'slashBT5'
    DB 1 ; 親なし
    JP LARGE_ENTRY
    DB 'MAP4'
    JP LARGE_REPORT
BOOT_START:
    DI
    XOR A
    OUT (0B4H),A
    OUT (0B5H),A
    LD SP,1F00H
    LD (BOOT_SP),SP
    LD HL,NEW_CPU
    LD BC,08B5H
    XOR A
    OUT (0B4H),A
    OTIR
    CALL 07800H
    LD A,2
    OUT (0B4H),A
    LD A,6
    OUT (0B5H),A
    CALL 04000H
    LD HL,0542H
    LD (HL),0D0H
    INC HL
    LD (HL),0D0H ; 03h reserved for graphics extensions
    INC HL
    LD (HL),40H
    INC HL
    LD (HL),40H
    LD A,0D0H
    LD (0547H),A
    LD A,2
    OUT (0B4H),A
    LD A,7
    OUT (0B5H),A
    XOR A
    LD (04FFFH),A ; foreground pool in 07h
    LD HL,3C00H
    LD DE,5400H
    LD BC,0400H
    LDIR
    ; Copy the cursor and partition check modules from the end of the shell slot into bank 07.
    LD HL,9600H
    LD DE,4000H
    LD BC,0400H
    LDIR
    LD DE,5A00H
    LD BC,0600H
    LDIR
    LD A,31H
    LD (5409H),A
    LD A,2
    OUT (0B4H),A
    OUT (0B5H),A
    LD HL,2800H
    LD DE,4000H
    LD BC,1400H
    LDIR
    LD HL,0468H
    LD DE,5B00H
    LD BC,3
    LDIR
    CALL COMPAT_INSTALL
    CALL 0A000H
    LD HL,NEW_CPU+1
    LD B,7
IPL_MARK:
    LD E,(HL)
    LD D,0
    PUSH HL
    LD HL,0540H
    ADD HL,DE
    LD (HL),0D9H
    POP HL
    INC HL
    DJNZ IPL_MARK
    LD HL,NEW_CPU
    LD DE,0570H
    LD BC,8
    LDIR
    LD HL,NEW_CPU
    LD DE,0578H
    LD BC,8
    LDIR
    LD HL,NEW_CPU
    LD DE,0580H
    LD BC,8
    LDIR
    ; 自分が確保した6000h..FFFFhだけを初期化。コード/スタックは範囲外。
    LD HL,(BOOT_SP)
    LD (0592H),HL
    LD HL,BOOT_RETURN
    LD (059CH),HL
    EI
    XOR A
    SCF
    RST 18H
    DB 64H
    ; Establish a 640x200, 16-color screen before ALGO can draw.
    LD A,90H
    OR A
    RST 18H
    DB 51H
    ; FS06 has no IPL linked file records. Provide an empty list.
    LD HL,27FFH
    LD (HL),0
    LD (0596H),HL
    LD A,1
    LD (READY),A
START_SLASH:
    LD HL,BOOT_ERROR
    LD (059EH),HL
    CALL 04000H
BOOT_RETURN:
    LD SP,(BOOT_SP)
    EI
    LD DE,RETURN_TEXT
    RST 18H
    DB 05H
WAIT_COMMAND:
    LD A,1
    RST 18H
    DB 0DH
    LD A,B
    CP 'r'
    JR Z,START_SLASH
    CP 'R'
    JR Z,START_SLASH
    JR WAIT_COMMAND
BAD_IMAGE:
    RST 18H
    DB 43H
    LD DE,IMAGE_ERROR
    JR BOOT_FAIL
BOOT_ERROR:
    LD (LAST_ERROR),A
    DI
    LD SP,(BOOT_SP)
    LD A,(READY)
    OR A
    JR Z,LOAD_FAILED
    EI
    LD DE,APP_ERROR
    RST 18H
    DB 05H
    LD A,(LAST_ERROR)
    CALL HEX_BYTE
    JP BOOT_RETURN
LOAD_FAILED:
    LD DE,IO_ERROR
BOOT_FAIL:
    PUSH DE
    DI
    LD HL,OLD_CPU
    LD BC,08B5H
    XOR A
    OUT (0B4H),A
    OTIR
    LD HL,OLD_SOFT
    LD DE,0570H
    LD BC,24
    LDIR
    LD A,(OWNED)
    OR A
    JR Z,FAILED_CLEAN
    LD B,A
    LD IX,PAGES
FREE_PAGE:
    LD A,(IX+0)
    INC IX
    LD H,5
    ADD A,40H
    LD L,A
    LD (HL),40H
    DJNZ FREE_PAGE
FAILED_CLEAN:
    POP DE
    EI
    RST 18H
    DB 05H
STOP:
    HALT
    JR STOP
BAD_STACK:
    EI
    LD DE,STACK_ERROR
    RST 18H
    DB 05H
    JR STOP
REFERENCED:
    LD A,(HL)
    AND 3FH
    CP D
    RET Z
    INC HL
    DJNZ REFERENCED
    LD A,1
    OR A
    RET
HEX_BYTE:
    PUSH AF
    RRCA
    RRCA
    RRCA
    RRCA
    CALL HEX_NIBBLE
    POP AF
HEX_NIBBLE:
    AND 0FH
    ADD A,'0'
    CP ':'
    JR C,HEX_OUTPUT
    ADD A,7
HEX_OUTPUT:
    RST 18H
    DB 03H
    RET
DIAG_TEXT: DB 13,10,'BOOT SP=',0
MAP_TEXT: DB ' CPU=',0
FILE_NAME: DB 'SLASH',0
RETURN_TEXT: DB 13,10,'slash returned to boot bridge; R to restart',13,10,0
NO_MEMORY: DB 'boot: no RAM',13,10,0
IO_ERROR: DB 'boot: IOCS load error',13,10,0
IMAGE_ERROR: DB 'boot: invalid slash image',13,10,0
STACK_ERROR: DB 'boot: low stack / block0 required',13,10,0
APP_ERROR: DB 'boot: uncaught IOCS error ',0
BOOT_SP: DW 0
LAST_ERROR: DB 0
OWNED: DB 0
READY: DB 0
PAGES: DS 6
OLD_CPU: DS 8
NEW_CPU: DB 0,14,8,9,10,11,12,13
OLD_SOFT: DS 24
    DB 0

; 6000h..FFFFhをアプリへ明け渡す間も、slot1の低位ブリッジは残す。
LARGE_ENTRY:
    LD (SAVED_SP),SP
    LD (SAVED_IX),IX
    LD (SAVED_IY),IY
    PUSH HL
    LD HL,(0592H)
    LD (SAVED_SP_HOOK),HL
    LD HL,(059CH)
    LD (SAVED_RETURN_HOOK),HL
    LD HL,(059EH)
    LD (SAVED_ERROR_HOOK),HL
    LD HL,0570H
    LD DE,SAVED_SOFT
    LD BC,24
    LDIR
    POP HL
    XOR A
    LD (LARGE_STATE),A
    DI
    LD DE,LARGE_NAME
    LD B,64
LARGE_COPY_NAME:
    LD A,(HL)
    LD (DE),A
    INC HL
    INC DE
    OR A
    JR Z,LARGE_NAME_READY
    DJNZ LARGE_COPY_NAME
LARGE_NAME_INVALID:
    LD A,4
    LD (LARGE_STATE),A
    JP RESTORE_SHELL_MAP
LARGE_NAME_READY:
    LD SP,(SAVED_SP)
    CALL ALLOC_APP
    JP NZ,APP_NO_MEMORY
    LD SP,(SAVED_SP)
    CALL LARGE_MAP
    LD HL,LARGE_ERROR
    LD (059EH),HL
    LD HL,LARGE_RETURN
    LD (059CH),HL
    LD HL,(SAVED_SP)
    LD (0592H),HL
    EI
    RST 18H
    DB 2AH
    LD A,B
    DEC A
    CP 254
    JP NC,LARGE_NAME_INVALID
    INC A
    LD (CWD_LENGTH),A
    LD C,B
    LD B,0
    EX DE,HL
    LD DE,3400H
    LDIR
    ; DEVNM must receive a directory path, including a slash after FD1:.
    DEC DE
    LD A,(DE)
    INC DE
    CP '/'
    JR Z,LARGE_CWD_TERMINATE
    LD A,'/'
    LD (DE),A
    INC DE
    LD HL,CWD_LENGTH
    INC (HL)
LARGE_CWD_TERMINATE:
    XOR A
    LD (DE),A
    LD HL,LARGE_NAME
    CALL 030BFH
    JP Z,LARGE_HOST
    LD HL,LARGE_NAME
    LD DE,0A01H
    LD BC,64
    LDIR
    LD DE,0A01H
    LD B,0
    LD HL,LARGE_NAME
LARGE_LENGTH:
    LD A,(HL)
    OR A
    JR Z,LARGE_OPEN
    INC HL
    INC B
    JR LARGE_LENGTH
LARGE_OPEN:
    RST 18H
    DB 2DH
    RST 18H
    DB 2FH
    LD A,(0800H)
    CP 1
    JP NZ,LARGE_BAD_IMAGE
    LD HL,(0816H)
    LD (APP_ENTRY),HL
    LD A,(084BH)
    CP 79
    JR NZ,BR_LOCAL
    LD A,H
    CP 40H
    JP NZ,LARGE_BAD_IMAGE
    LD HL,0A01H
    LD DE,LARGE_NAME
    LD BC,66
    LDIR
    JP LARGE_HOST
BR_LOCAL:
    LD DE,04000H
    OR A
    SBC HL,DE
    JR Z,LARGE_ADDRESS_OK
    LD HL,(APP_ENTRY)
    LD DE,06000H
    OR A
    SBC HL,DE
    JP NZ,LARGE_BAD_IMAGE
LARGE_ADDRESS_OK:
    LD HL,(0818H)
    OR A
    SBC HL,DE
    JP NZ,LARGE_BAD_IMAGE
    LD HL,(0814H)
    LD A,(02EFFH)
    OR A
    JR Z,LARGE_RAW_SIZE
    LD DE,17
    OR A
    SBC HL,DE
    JP C,LARGE_BAD_IMAGE
    LD HL,(0814H)
LARGE_RAW_SIZE:
    LD A,H
    OR L
    JP Z,LARGE_BAD_IMAGE
    LD DE,(APP_ENTRY)
    ADD HL,DE
    JR NC,LARGE_SIZE_OK
    LD A,H
    OR L
    JP NZ,LARGE_BAD_IMAGE
LARGE_SIZE_OK:
    LD DE,LARGE_START_TEXT
    RST 18H
    DB 05H
    LD B,2
    RST 18H
    DB 23H
    DI
    LD HL,04000H
    LD DE,04001H
    LD BC,0BFFFH
    LD (HL),0
    LDIR
    EI
    JP LOAD_LOCAL
    NOP
    NOP
LARGE_VALIDATE:
    LD SP,(SAVED_SP)
    LD HL,(APP_ENTRY)
    LD BC,(0814H)
    CALL 03000H
    JP C,LARGE_BAD_IMAGE
    LD HL,(APP_ENTRY)
    CALL LARGE_CALL
    JP LARGE_RETURN
LARGE_CALL:
    JP (HL)
LARGE_RETURN:
    LD (LARGE_RESULT),HL
    LD A,1
    LD (LARGE_STATE),A
    DI
    LD SP,(SAVED_SP)
    CALL LARGE_MAP
    EI
    LD DE,LARGE_RETURN_TEXT
    RST 18H
    DB 05H
    JP LARGE_RESTART
LARGE_BAD_IMAGE:
    LD A,3
    LD (LARGE_STATE),A
    RST 18H
    DB 43H
    LD DE,LARGE_IMAGE_TEXT
    JP LARGE_FAIL_TEXT
; HOST APP streams use the shell's reserved slot7 for context+buffer while all
; six application pages are populated through a temporary C000h target window.
LARGE_HOST:
    LD B,2
    RST 18H
    DB 23H
    DI
    CALL LARGE_CLEAR
    LD A,7
    OUT (0B4H),A
    LD A,(NEW_CPU+7)
    OUT (0B5H),A
    EI
    LD HL,LARGE_NAME
    CALL 030B0H
    LD A,H
    OR L
    JR NZ,LARGE_HOST_DONE
    LD A,D
    CP 40H
    LD HL,10
    JR NZ,LARGE_HOST_CLOSE
    LD HL,APP_CPU+2
    CALL 030B3H
LARGE_HOST_CLOSE:
    CALL 030BCH
LARGE_HOST_DONE:
    PUSH HL
    DI
    CALL LARGE_MAP
    EI
    POP HL
    LD A,H
    OR L
    JR NZ,LARGE_HOST_FAIL
    LD HL,4000H
    LD (APP_ENTRY),HL
    LD HL,(03590H)
    LD (0814H),HL
    JP LARGE_VALIDATE
LARGE_HOST_FAIL:
    LD (LARGE_RESULT),HL
    LD A,6
    LD (LARGE_STATE),A
    JP LARGE_RESTART
LARGE_CLEAR:
    LD HL,04000H
    LD DE,04001H
    LD BC,0BFFFH
    LD (HL),0
    LDIR
    RET
LARGE_ERROR:
    LD (LAST_ERROR),A
    LD A,2
    LD (LARGE_STATE),A
    DI
    LD SP,(SAVED_SP)
    CALL LARGE_MAP
    EI
    LD DE,LARGE_ERROR_TEXT
    RST 18H
    DB 05H
    LD A,(LAST_ERROR)
    CALL HEX_BYTE
    LD A,13
    RST 18H
    DB 03H
    JP LARGE_RESTART
LARGE_FAIL_TEXT:
    LD SP,(SAVED_SP)
    EI
    RST 18H
    DB 05H
LARGE_RESTART:
    JP RESTORE_SHELL
LARGE_MAP:
    LD HL,APP_CPU
    LD BC,08B5H
    XOR A
    OUT (0B4H),A
    OTIR
    LD HL,APP_CPU
    LD DE,0570H
    LD BC,8
    LDIR
    LD HL,APP_CPU
    LD DE,0578H
    LD BC,8
    LDIR
    LD HL,APP_CPU
    LD DE,0580H
    LD BC,8
    LDIR
    RET
ROOT_NAME: DB 'FD1:',0
LARGE_NAME: DS 66
LARGE_BAD_NAME: DB 'run: name too long',13,0
LARGE_IMAGE_TEXT: DB 'exec: unsupported image (legacy: use run)',13,0
LARGE_ERROR_TEXT: DB 'run: IOCS error ',0
LARGE_START_TEXT: DB 'exec: starting',13,0
LARGE_RETURN_TEXT: DB 'exec: restoring',13,0
; CLSで結果が消えないよう、シェル画面初期化後に呼ぶ。
LARGE_REPORT:
    LD A,(LARGE_STATE)
    OR A
    RET Z
    CP 1
    JR Z,LARGE_REPORT_RETURN
    CP 2
    JR Z,LARGE_REPORT_ERROR
    CP 6
    JR Z,LARGE_REPORT_HOST
    CP 5
    LD DE,APP_MEMORY_TEXT
    JR Z,LARGE_REPORT_TEXT
    LD DE,LARGE_IMAGE_TEXT
    CP 3
    JR Z,LARGE_REPORT_TEXT
    LD DE,LARGE_BAD_NAME
LARGE_REPORT_TEXT:
    RST 18H
    DB 05H
    JR LARGE_REPORT_DONE
LARGE_REPORT_ERROR:
    LD DE,LARGE_ERROR_TEXT
    RST 18H
    DB 05H
    LD A,(LAST_ERROR)
    CALL HEX_BYTE
    JR LARGE_REPORT_NEWLINE
LARGE_REPORT_HOST:
    LD DE,LARGE_HOST_TEXT
    JR LARGE_REPORT_RESULT
LARGE_REPORT_RETURN:
    LD DE,LARGE_RESULT_TEXT
LARGE_REPORT_RESULT:
    RST 18H
    DB 05H
    LD A,(LARGE_RESULT+1)
    CALL HEX_BYTE
    LD A,(LARGE_RESULT)
    CALL HEX_BYTE
LARGE_REPORT_NEWLINE:
    LD A,13
    RST 18H
    DB 03H
LARGE_REPORT_DONE:
    XOR A
    LD (LARGE_STATE),A
    RET
LARGE_HOST_TEXT: DB 'exec: HOST error ',0
LARGE_RESULT_TEXT: DB 'run: returned HL=',0
LARGE_STATE: DB 0
LARGE_RESULT: DW 0
; Shell and application pages coexist. All switching code runs below 2800h.
ALLOC_APP:
    XOR A
    LD (APP_OWNED),A
    LD HL,NEW_CPU
    LD DE,APP_CPU
    LD BC,8
    LDIR
    LD D,0
    LD IX,APP_CPU+2
    CALL 03080H
    RET NZ
APP_SEARCH:
    LD D,0
    LD E,40H
    LD C,20H
    LD A,(02EFFH)
    AND 2
    JR Z,APP_FIND
    LD A,(APP_OWNED)
    CP 2
    JR C,APP_FIND
    CP 5
    JR NC,APP_FIND
    ; CPU windows4/5/6 are scratch. Only explicit --vram may use GFREE.
    LD D,20H
    LD E,20H
    LD C,30H
APP_FIND:
    LD H,5
    LD A,D
    ADD A,40H
    LD L,A
    LD A,(HL)
    CP E
    JR NZ,APP_NEXT
    PUSH HL
    LD HL,NEW_CPU
    LD B,8
    CALL REFERENCED
    JR Z,APP_REFERENCED
    LD HL,SAVED_SOFT
    LD B,24
    CALL REFERENCED
APP_REFERENCED:
    POP HL
    JR Z,APP_NEXT
    LD (HL),0D8H
    LD (IX+0),D
    INC IX
    LD A,(APP_OWNED)
    INC A
    LD (APP_OWNED),A
    CP 6
    RET Z
    JR APP_SEARCH
APP_NEXT:
    INC D
    LD A,D
    CP C
    JR C,APP_FIND
    LD A,1
    OR A
    RET
APP_NO_MEMORY:
    LD A,5
    LD (LARGE_STATE),A
    JP RESTORE_SHELL_MAP
RESTORE_SHELL:
    DI
    LD SP,(SAVED_SP)
    CALL LARGE_MAP
    EI
    LD B,2
    RST 18H
    DB 23H
    LD B,0
    RST 18H
    DB 23H
    ; The error hook is changed before restoring CWD: failure still returns to shell.
    LD HL,CWD_ERROR
    LD (059EH),HL
    ; IOCS maps out slot 1: stage the saved CWD in common block 0.
    LD A,(CWD_LENGTH)
    LD C,A
    LD B,0
    INC BC
    PUSH AF
    LD HL,3400H
    LD DE,0A01H
    LDIR
    POP AF
    LD B,A
    LD DE,0A01H
    RST 18H
    DB 2CH
    RST 18H
    DB 3AH
    RST 18H
    DB 43H
CWD_ERROR:
RESTORE_SHELL_MAP:
    DI
    LD SP,(SAVED_SP)
    LD HL,NEW_CPU
    LD BC,08B5H
    XOR A
    OUT (0B4H),A
    OTIR
    LD HL,SAVED_SOFT
    LD DE,0570H
    LD BC,24
    LDIR
    LD HL,(SAVED_SP_HOOK)
    LD (0592H),HL
    LD HL,(SAVED_RETURN_HOOK)
    LD (059CH),HL
    LD HL,(SAVED_ERROR_HOOK)
    LD (059EH),HL
    LD A,(APP_OWNED)
    OR A
    JR Z,APP_FREED
    LD B,A
    LD IX,APP_CPU+2
APP_FREE:
    LD A,(IX+0)
    INC IX
    LD C,40H
    CP 20H
    JR C,APP_FREE_KIND
    LD C,20H
APP_FREE_KIND:
    ADD A,40H
    LD L,A
    LD H,5
    LD (HL),C
    DJNZ APP_FREE
APP_FREED:
    XOR A
    LD (APP_OWNED),A
    LD IX,(SAVED_IX)
    LD IY,(SAVED_IY)
    LD SP,(SAVED_SP)
    EI
    RET
APP_ENTRY: DW 0
APP_OWNED: DB 0
APP_CPU: DS 8
SAVED_SOFT: DS 24
SAVED_SP: DW 0
SAVED_IX: DW 0
SAVED_IY: DW 0
SAVED_SP_HOOK: DW 0
SAVED_RETURN_HOOK: DW 0
SAVED_ERROR_HOOK: DW 0
CWD_LENGTH: DB 0
APP_MEMORY_TEXT: DB "run: no RAM",13,0


LOAD_LOCAL:
    ; FS06 uses 4000h-7FFFh during the IOCS call. Stage a sector
    ; below that window and copy it only after the app map returns.
    LD HL,(APP_ENTRY)
    LD (LOAD_TO),HL
    LD BC,(081EH)
    LD DE,(0814H)
LOAD_NEXT:
    PUSH BC
    PUSH DE
    LD HL,1000H
    LD DE,256
    LD A,1
    RST 18H
    DB 42H
    POP HL
    POP BC
    INC BC
    PUSH BC
    LD BC,256
    LD A,H
    OR A
    JR NZ,LOAD_FULL
    LD B,H
    LD C,L
LOAD_FULL:
    OR A
    SBC HL,BC
    PUSH HL
    LD HL,1000H
    LD DE,(LOAD_TO)
    LDIR
    LD (LOAD_TO),DE
    POP DE
    POP BC
    LD A,D
    OR E
    JR NZ,LOAD_NEXT
    JP LARGE_VALIDATE
LOAD_TO: DW 0

; Save IPL service 78h in bank 02 before replacing its vector.
COMPAT_INSTALL:
    LD HL,5760H
    LD (031BH),HL
    LD HL,5400H
    LD (0468H),HL
    LD L,03H ; H=54h
    LD (046EH),HL
    LD A,7
    LD (031DH),A
    LD (046AH),A
    LD (0470H),A
    LD HL,GFX_IDS
    ; 49h at 5A90h identifies the XOR-capable LINE wrapper.
    LD DE,5A80H
GFX_REGISTER:
    ; Reserve 02:5B00..5B02 for the IPL 78h vector.
    LD A,E
    OR A
    JR NZ,GFX_SPACE
    LD E,8
GFX_SPACE:
    LD A,(HL)
    OR A
    RET Z
    INC HL
    PUSH HL
    LD L,A
    LD H,0
    LD B,H
    LD C,L
    ADD HL,HL
    ADD HL,BC
    LD BC,0300H
    ADD HL,BC
    LD (HL),E
    INC HL
    LD (HL),D
    INC HL
    LD (HL),2
    LD (GFX_PARAM),A
    LD HL,GFX_STUB
    LD BC,GFX_IDS-GFX_STUB
    LDIR
    POP HL
    JR GFX_REGISTER
GFX_STUB:
    PUSH BC
    DB 0EH
GFX_PARAM: DB 0
    CALL 4000H
    POP BC
    RET
GFX_IDS: DB 45H,48H,49H,4BH,4CH,4DH,51H,52H,53H,54H,5DH,47H,4AH,55H,56H,58H,59H,5AH,0
