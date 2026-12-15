; slash IOCS port. Copyright 2026. GPL-2.0-or-later.
; Public core I/O interface retains its original register/flag contracts.
N_ENTRY:
    LD (N_PARENT_SP),SP
    LD HL,0A401H
    OR A
    SBC HL,BC
    JP NZ,N_BAD_ABI
    LD HL,02F00H
    OR A
    SBC HL,DE
    JP NZ,N_BAD_ABI
    LD HL,(02F00H)
    LD DE,03441H
    OR A
    SBC HL,DE
    JP NZ,N_BAD_ABI
    LD SP,0F800H
    LD HL,N_USAGE
    LD A,(02F02H)
    CP 2
    JP C,N_FAIL
    LD (N_ARGC),A
    LD A,1
    LD (N_ARGI),A
N_ARGS:
    CALL N_NEXT_ARG
    JR Z,N_ARGS_DONE
    LD A,(HL)
    CP '-'
    JR NZ,N_SOURCE_ARG
    INC HL
    LD A,(HL)
    INC HL
    LD B,(HL)
    INC B
    DEC B
    JP NZ,N_USAGE_FAIL
    CP 'l'
    JR Z,N_LIST_OPTION
    CP 'q'
    JR Z,N_QUIET_OPTION
    CP 'o'
    JP NZ,N_USAGE_FAIL
    CALL N_NEXT_ARG
    JP Z,N_USAGE_FAIL
    LD DE,N_OUTPUT
    CALL N_COPY_NAME
    JR N_ARGS
N_LIST_OPTION:
    LD A,1
    LD (N_WANT_LIST),A
    JR N_ARGS
N_QUIET_OPTION:
    LD (QFLAG),A
    JR N_ARGS
N_SOURCE_ARG:
    LD A,(N_SOURCE)
    OR A
    JP NZ,N_USAGE_FAIL
    LD DE,N_SOURCE
    CALL N_COPY_NAME
    JR N_ARGS
N_ARGS_DONE:
    LD A,(N_SOURCE)
    OR A
    JP Z,N_USAGE_FAIL
    LD HL,N_SOURCE
    LD DE,N_DEFAULT_AS
    CALL N_ADD_EXTENSION
    LD A,(N_OUTPUT)
    OR A
    JR NZ,N_OUTPUT_READY
    LD HL,N_SOURCE
    LD DE,N_OUTPUT
    CALL N_COPY_NAME
    LD HL,N_OUTPUT
    LD DE,N_DEFAULT_BIN
    CALL N_REPLACE_EXTENSION
N_OUTPUT_READY:
    LD HL,N_SOURCE
    LD DE,N_LIST_NAME
    CALL N_COPY_NAME
    LD HL,N_LIST_NAME
    LD DE,N_DEFAULT_LST
    CALL N_REPLACE_EXTENSION
    ; Symbol/dynamic heap excludes 2 KB of top-of-memory stack reserve.
    LD HL,MEMORY_BEGIN
    LD (SYMTBL),HL
    LD (SYMPTR),HL
    LD (HL),0
    LD HL,0EFFFH
    LD (MAXMEM),HL
    LD (DSPTR),HL
    LD (HL),0
    LD A,'Z'
    LD (LFLAG),A
    LD A,'@'
    LD (OFLAG),A
    XOR A
    LD (UMODE),A
    LD HL,10
    LD (RADIX),HL
    LD HL,N_CHECK_CHANNELS
    CALL N_TRY
    CALL N_IO_CHECK
    LD A,(N_BUSY)
    OR A
    LD HL,N_BUSY_MSG
    JP NZ,N_FAIL
    ; Check both outputs before creating either of them.
    LD HL,N_OUTPUT_ID
    LD (N_CURRENT_ID),HL
    LD HL,N_OUTPUT
    CALL N_CHECK_NEW
    LD A,(N_WANT_LIST)
    OR A
    JR Z,N_PREFLIGHT_DONE
    LD HL,N_LIST_ID
    LD (N_CURRENT_ID),HL
    LD HL,N_LIST_NAME
    CALL N_CHECK_NEW
    CALL N_PROTECT_OUTPUT_NAMES
N_PREFLIGHT_DONE:
    CALL N_OPEN_SOURCE
    LD A,(N_WANT_LIST)
    OR A
    JR Z,N_START_CORE
    LD A,'@'
    LD (LFLAG),A
N_START_CORE:
    LD HL,N_SIGNON
    CALL CLINE
    CALL Z80ASM
    LD HL,(ERRCNT)
    LD A,H
    OR L
    JR Z,N_GOOD
    LD A,1
    LD (N_STATUS),A
    JP N_CLEANUP
N_GOOD:
    LD HL,N_DONE
    CALL CLINE
    JP N_CLEANUP
N_USAGE_FAIL:
    LD HL,N_USAGE
N_FAIL:
    CALL CLINE
    LD A,1
    LD (N_STATUS),A
    LD SP,0F800H
    JP N_CLEANUP
N_BAD_ABI:
    LD HL,N_ABI_MSG
    CALL CLINE
    LD HL,2
    LD SP,(N_PARENT_SP)
    RET
N_NEXT_ARG:
    LD A,(N_ARGI)
    LD B,A
    LD A,(N_ARGC)
    CP B
    RET Z
    LD A,B
    INC A
    LD (N_ARGI),A
    LD L,B
    LD H,0
    ADD HL,HL
    LD DE,02F04H
    ADD HL,DE
    LD E,(HL)
    INC HL
    LD D,(HL)
    EX DE,HL
    OR 1
    RET
N_COPY_NAME:
    LD B,64
N_COPY_LOOP:
    LD A,(HL)
    CP '*'
    JP Z,N_NAME_FAIL
    CP '?'
    JP Z,N_NAME_FAIL
    LD (DE),A
    INC HL
    INC DE
    OR A
    RET Z
    DJNZ N_COPY_LOOP
N_NAME_FAIL:
    LD HL,N_NAME_MSG
    JP N_FAIL
; Add a default extension only if the basename has none.
N_ADD_EXTENSION:
    PUSH DE
    CALL N_FIND_EXTENSION
    POP DE
    LD A,B
    OR C
    RET NZ
    JP N_APPEND_EXTENSION
N_REPLACE_EXTENSION:
    PUSH DE
    CALL N_FIND_EXTENSION
    POP DE
    LD A,B
    OR C
    JR Z,N_APPEND_EXTENSION
    LD H,B
    LD L,C
N_APPEND_EXTENSION:
    EX DE,HL
    JP N_COPY_NAME
N_FIND_EXTENSION:
    LD BC,0
N_FIND_LOOP:
    LD A,(HL)
    OR A
    RET Z
    CP '/'
    JR Z,N_FIND_RESET
    CP ':'
    JR Z,N_FIND_RESET
    CP '.'
    JR NZ,N_FIND_NEXT
    LD B,H
    LD C,L
    JR N_FIND_NEXT
N_FIND_RESET:
    LD BC,0
N_FIND_NEXT:
    INC HL
    JR N_FIND_LOOP
UCASE:
    CP 'a'
    RET C
    CP 'z'+1
    RET NC
    AND 05FH
    RET
; Console calls preserve the registers used by the assembler core.
CLINE:
    PUSH AF
    PUSH HL
N_CONSOLE_NEXT:
    LD A,(HL)
    INC HL
    OR A
    JR Z,N_CONSOLE_END
    CALL N_CHAR
    JR N_CONSOLE_NEXT
N_CONSOLE_END:
    LD A,13
    CALL N_CHAR
    POP HL
    POP AF
    RET
N_CHAR:
    CP 10
    RET Z
    PUSH IX
    PUSH IY
    RST 18H
    DB 03H
    POP IY
    POP IX
    RET
WLINE:
    PUSH AF
    PUSH HL
N_LIST_NEXT:
    LD A,(HL)
    INC HL
    OR A
    JR Z,N_LIST_END
    CALL WNB
    JR N_LIST_NEXT
N_LIST_END:
    LD A,13
    CALL WNB
    POP HL
    POP AF
    RET
; Text output for listing file #7; buffered in 256-byte chunks.
WNB:
    CP 10
    RET Z
    PUSH HL
    PUSH DE
    PUSH BC
    LD E,A
    LD A,(N_WANT_LIST)
    OR A
    JR Z,N_LIST_SKIP
    LD A,(N_LIST_CREATED)
    OR A
    JR Z,N_LIST_SKIP
    LD HL,(N_LIST_COUNT)
    LD BC,N_LIST_BUFFER
    ADD HL,BC
    LD (HL),E
    LD HL,(N_LIST_COUNT)
    INC HL
    LD (N_LIST_COUNT),HL
    LD A,H
    OR A
    CALL NZ,N_FLUSH_LIST
N_LIST_SKIP:
    POP BC
    POP DE
    POP HL
    OR A
    RET
N_FLUSH_LIST:
    LD HL,N_LIST_WRITE_OP
    CALL N_TRY
    CALL N_IO_CHECK
    LD HL,0
    LD (N_LIST_COUNT),HL
    RET
N_LIST_WRITE_OP:
    LD A,7
    RST 18H
    DB 2EH
    LD HL,N_LIST_BUFFER
    LD BC,(N_LIST_COUNT)
N_LIST_WRITE:
    LD A,B
    OR C
    RET Z
    LD A,(HL)
    RST 18H
    DB 26H
    INC HL
    DEC BC
    JR N_LIST_WRITE
CLOSE1:
    LD A,(N_LIST_CREATED)
    OR A
    RET Z
    CALL N_FLUSH_LIST
    LD A,7
    LD (N_CHANNEL),A
    LD HL,N_CLOSE_OP
    CALL N_TRY
    JP N_IO_CHECK
; Main source and up to five nested INCLUDEs use file numbers 1..6.
N_OPEN_SOURCE:
    XOR A
    LD (INCLVL),A
    LD HL,N_SOURCE
    CALL N_STAGE_NAME
    LD A,1
    LD (N_CHANNEL),A
    CALL N_OPEN_INPUT
    RET
N_OPEN_INPUT:
    ; Keep each source's path so nested INCLUDE is relative to its parent.
    LD A,(INCLVL)
    LD L,A
    LD H,0
    ADD HL,HL
    ADD HL,HL
    ADD HL,HL
    ADD HL,HL
    ADD HL,HL
    ADD HL,HL
    LD DE,N_INPUT_PATHS
    ADD HL,DE
    EX DE,HL
    LD HL,0A01H
    CALL N_COPY_NAME
    LD A,(N_OUTPUT_ID)
    LD B,A
    LD A,(N_LIST_ID)
    OR B
    JR Z,N_INPUT_PROBED
    LD HL,0A01H
    LD DE,N_PROBE_NAME
    CALL N_COPY_NAME
    LD HL,N_INPUT_PROBE_OP
    CALL N_TRY
    CALL N_IO_CHECK
    LD HL,N_PROBE_NAME
    CALL N_STAGE_NAME
N_INPUT_PROBED:
    LD HL,N_INPUT_OPEN_OP
    CALL N_TRY
    CALL N_IO_CHECK
    CALL N_CONTEXT
    LD (IX+0),0
    LD (IX+1),0
    LD (IX+2),0
    LD (IX+3),0
    LD A,(INCLVL)
    LD E,A
    LD D,0
    LD HL,N_CR_FLAGS
    ADD HL,DE
    LD (HL),0
    RET
N_CONTEXT:
    LD A,(INCLVL)
    LD L,A
    LD H,0
    ADD HL,HL
    ADD HL,HL
    LD DE,N_CONTEXTS
    ADD HL,DE
    PUSH HL
    POP IX
    LD D,A
    LD E,0
    LD HL,N_INPUT_BUFFERS
    ADD HL,DE
    RET
GNB:
    PUSH BC
    PUSH DE
    PUSH HL
    PUSH IX
    PUSH IY
N_INPUT_RAW:
    CALL N_CONTEXT
    PUSH HL
    LD L,(IX+0)
    LD H,(IX+1)
    LD E,(IX+2)
    LD D,(IX+3)
    OR A
    SBC HL,DE
    POP HL
    JR NZ,N_INPUT_HAVE
    LD (N_READ_POINTER),HL
    LD HL,N_READ_OP
    CALL N_TRY
    CALL N_IO_CHECK
    CALL N_POLL
    CALL N_CONTEXT
    LD DE,(N_READ_LENGTH)
    LD (IX+2),E
    LD (IX+3),D
    LD (IX+0),0
    LD (IX+1),0
    LD A,D
    OR E
    LD A,EOF
    JR Z,N_INPUT_DONE
N_INPUT_HAVE:
    LD E,(IX+0)
    LD D,(IX+1)
    ADD HL,DE
    LD A,(HL)
    INC DE
    LD (IX+0),E
    LD (IX+1),D
    AND 07FH
    ; Upstream consumes LF and skips CR. MZ text normally uses CR alone.
    LD C,A
    LD A,(INCLVL)
    LD E,A
    LD D,0
    LD HL,N_CR_FLAGS
    ADD HL,DE
    LD A,C
    CP 13
    JR Z,N_INPUT_CR
    CP 10
    JR NZ,N_INPUT_OTHER
    LD A,(HL)
    LD (HL),0
    OR A
    JR NZ,N_INPUT_RAW
    LD A,10
    JR N_INPUT_DONE
N_INPUT_CR:
    LD (HL),1
    LD A,10
    JR N_INPUT_DONE
N_INPUT_OTHER:
    LD (HL),0
N_INPUT_DONE:
    AND 07FH
    POP IY
    POP IX
    POP HL
    POP DE
    POP BC
    RET
N_READ_OP:
    LD A,(INCLVL)
    INC A
    RST 18H
    DB 2EH
    LD HL,(N_READ_POINTER)
    LD B,0
    LD DE,0
N_READ_LOOP:
    RST 18H
    DB 27H
    JR C,N_READ_FINISH
    LD (HL),A
    INC HL
    INC DE
    DJNZ N_READ_LOOP
N_READ_FINISH:
    LD (N_READ_LENGTH),DE
    RET
N_POLL:
    PUSH BC
    PUSH DE
    PUSH HL
    PUSH IX
    PUSH IY
    EXX
    PUSH BC
    PUSH DE
    PUSH HL
    EXX
    EX AF,AF'
    PUSH AF
    EX AF,AF'
    LD A,4
    RST 18H
    DB 0DH
    LD A,0
    JR Z,N_KEY_GOT
    LD A,B
N_KEY_GOT:
    LD (N_KEY),A
    EX AF,AF'
    POP AF
    EX AF,AF'
    EXX
    POP HL
    POP DE
    POP BC
    EXX
    POP IY
    POP IX
    POP HL
    POP DE
    POP BC
    LD A,(N_KEY)
    CP 093H
    JR Z,N_BREAK
    CP 095H
    RET NZ
N_BREAK:
    LD HL,N_BREAK_MSG
    JP N_FAIL
OPNLIB:
    LD A,(INCLVL)
    CP 5
    JR NC,N_INCLUDE_BAD
    LD DE,N_INCLUDE_NAME
    LD B,63
    LD A,(HL)
    CP '"'
    JR Z,N_INCLUDE_QUOTED
    CP 39
    JR Z,N_INCLUDE_QUOTED
    XOR A
    JR N_INCLUDE_DELIMITER
N_INCLUDE_QUOTED:
    INC HL
N_INCLUDE_DELIMITER:
    LD C,A
N_INCLUDE_COPY:
    LD A,(HL)
    OR A
    JR Z,N_INCLUDE_END
    CP C
    JR Z,N_INCLUDE_END
    LD A,C
    OR A
    JR NZ,N_INCLUDE_CHARACTER
    LD A,(HL)
    CP 32
    JR Z,N_INCLUDE_END
    CP 9
    JR Z,N_INCLUDE_END
    CP ';'
    JR Z,N_INCLUDE_END
N_INCLUDE_CHARACTER:
    LD A,(HL)
    CP '*'
    JR Z,N_INCLUDE_BAD
    CP '?'
    JR Z,N_INCLUDE_BAD
    LD (DE),A
    INC HL
    INC DE
    DJNZ N_INCLUDE_COPY
    JR N_INCLUDE_BAD
N_INCLUDE_END:
    XOR A
    LD (DE),A
    LD A,C
    OR A
    JR Z,N_INCLUDE_NO_QUOTE
    INC HL
N_INCLUDE_NO_QUOTE:
    PUSH HL
    CALL N_INCLUDE_RESOLVE
    CALL N_STAGE_NAME
    LD HL,INCLVL
    INC (HL)
    LD A,(HL)
    INC A
    LD (N_CHANNEL),A
    CALL N_OPEN_INPUT
    POP HL
    OR A
    RET
N_INCLUDE_BAD:
    LD A,'V'
    LD (ERRFLG),A
    SCF
    RET
N_INCLUDE_RESOLVE:
    LD HL,N_INCLUDE_NAME
    LD A,(HL)
    CP '/'
    RET Z
    ; Scan with DE, preserving the name start in HL.
    LD DE,N_INCLUDE_NAME
N_INCLUDE_COLON:
    LD A,(DE)
    CP ':'
    RET Z
    OR A
    JR Z,N_INCLUDE_RELATIVE
    INC DE
    JR N_INCLUDE_COLON
N_INCLUDE_RELATIVE:
    LD A,(INCLVL)
    LD L,A
    LD H,0
    ADD HL,HL
    ADD HL,HL
    ADD HL,HL
    ADD HL,HL
    ADD HL,HL
    ADD HL,HL
    LD DE,N_INPUT_PATHS
    ADD HL,DE
    PUSH HL
    LD B,0
    LD C,0
N_INCLUDE_DIR_SCAN:
    LD A,(HL)
    OR A
    JR Z,N_INCLUDE_DIR_END
    INC HL
    INC B
    CP '/'
    JR Z,N_INCLUDE_DIR_MARK
    CP ':'
    JR NZ,N_INCLUDE_DIR_SCAN
N_INCLUDE_DIR_MARK:
    LD C,B
    JR N_INCLUDE_DIR_SCAN
N_INCLUDE_DIR_END:
    POP HL
    LD DE,N_RESOLVED_NAME
    LD B,0
    LD A,C
    OR A
    JR Z,N_INCLUDE_APPEND
    LDIR
N_INCLUDE_APPEND:
    LD HL,N_INCLUDE_NAME
    ; Prefix length is <=63. Bound the combined path, not just its suffix.
    PUSH DE
    LD HL,N_RESOLVED_NAME
    EX DE,HL
    OR A
    SBC HL,DE
    LD A,63
    SUB L
    LD B,A
    POP DE
    LD HL,N_INCLUDE_NAME
N_INCLUDE_APPEND_LOOP:
    LD A,(HL)
    OR A
    JR Z,N_INCLUDE_RESOLVED
    INC B
    DEC B
    JP Z,N_NAME_FAIL
    LD (DE),A
    INC DE
    INC HL
    DJNZ N_INCLUDE_APPEND_LOOP
    LD A,(HL)
    OR A
    JP NZ,N_NAME_FAIL
N_INCLUDE_RESOLVED:
    LD (DE),A
    LD HL,N_RESOLVED_NAME
    RET
CLSLIB:
    LD A,(INCLVL)
    OR A
    RET Z
    INC A
    LD (N_CHANNEL),A
    LD HL,N_CLOSE_OP
    CALL N_TRY
    CALL N_IO_CHECK
    LD HL,INCLVL
    DEC (HL)
    OR 1
    RET
CLSINP:
    LD A,(INCLVL)
    OR A
    JR Z,N_CLOSE_MAIN
    CALL CLSLIB
    JR CLSINP
N_CLOSE_MAIN:
    LD A,1
    LD (N_CHANNEL),A
    LD HL,N_CLOSE_OP
    CALL N_TRY
    JP N_IO_CHECK
REWIND:
    CALL CLSINP
    ; First pass has established the complete span. Allocate an OBJ, then
    ; stream second-pass bytes to its physical records through DEFNC.
    LD A,(N_CREATED)
    OR A
    JP NZ,N_REOPEN
    LD HL,(ERRCNT)
    LD A,H
    OR L
    LD HL,N_PASS_MSG
    JP NZ,N_FAIL
    LD HL,(N_ORIGIN)
    LD A,H
    AND L
    INC A
    LD HL,N_ORG_MSG
    JP Z,N_FAIL
    LD HL,(PC)
    LD DE,(N_ORIGIN)
    OR A
    SBC HL,DE
    JP C,N_RANGE_FAIL
    LD A,H
    OR L
    JP Z,N_RANGE_FAIL
    LD (N_LENGTH),HL
    LD HL,(N_ORIGIN)
    LD (N_EXEC),HL
    LD A,(ENDMARK)
    OR A
    JR Z,N_ENTRY_READY
    LD A,(ENDMOD)
    AND SEGMASK|EXTSYM|UNDEF
    JP NZ,N_RELOC_FAIL
    LD HL,(ENDADR)
    LD (N_EXEC),HL
N_ENTRY_READY:
    LD A,(N_OUTPUT_ID)
    OR A
    JR Z,N_OLD_OUTPUT_REMOVED
    LD HL,N_OUTPUT
    CALL N_STAGE_NAME
    LD HL,N_DELETE_OP
    CALL N_TRY
    CALL N_IO_CHECK
N_OLD_OUTPUT_REMOVED:
    LD HL,N_ALLOCATE_OP
    CALL N_TRY
    CALL N_IO_CHECK
    LD A,(N_WANT_LIST)
    OR A
    JR Z,N_REOPEN
    LD A,(N_LIST_ID)
    OR A
    JR Z,N_OLD_LIST_REMOVED
    LD HL,N_LIST_NAME
    CALL N_STAGE_NAME
    LD HL,N_DELETE_OP
    CALL N_TRY
    CALL N_IO_CHECK
N_OLD_LIST_REMOVED:
    LD HL,N_LIST_NAME
    CALL N_STAGE_NAME
    LD A,7
    LD (N_CHANNEL),A
    LD HL,N_CREATE_LIST_OP
    CALL N_TRY
    CALL N_IO_CHECK
N_REOPEN:
    JP N_OPEN_SOURCE
INCMEM:
    SCF
    RET
; Raw absolute object emitter. Relocatable objects require a linker and are
; deliberately rejected instead of silently flattening relocations.
INIOBJ:
WDFENT:
    RET
N_ORG:
    PUSH AF
    PUSH HL
    LD A,(PASSNO)
    OR A
    JR NZ,N_ORG_DONE
    LD HL,(N_ORIGIN)
    LD A,H
    AND L
    INC A
    JR NZ,N_ORG_DONE
    LD HL,(PC)
    LD (N_ORIGIN),HL
N_ORG_DONE:
    POP HL
    POP AF
    RET
WOBJ16:
    LD A,C
    OR A
    JP NZ,N_RELOC_FAIL
    PUSH HL
    LD A,L
    CALL WOBJ
    POP HL
    LD A,H
    JP WOBJ
WOBJ:
    PUSH HL
    PUSH DE
    PUSH BC
    LD E,A
    LD HL,(N_WRITTEN)
    LD BC,(N_LENGTH)
    OR A
    SBC HL,BC
    JP NC,N_RANGE_FAIL
    LD HL,(N_OUTPUT_COUNT)
    LD BC,N_OUTPUT_BUFFER
    ADD HL,BC
    LD (HL),E
    LD HL,(N_WRITTEN)
    INC HL
    LD (N_WRITTEN),HL
    LD HL,(N_OUTPUT_COUNT)
    INC HL
    LD (N_OUTPUT_COUNT),HL
    LD A,H
    OR A
    CALL NZ,N_FLUSH_OBJECT
    POP BC
    POP DE
    POP HL
    RET
WLOC:
    LD A,E
    OR A
    JP NZ,N_RELOC_FAIL
    LD DE,(N_ORIGIN)
    OR A
    SBC HL,DE
    LD DE,(N_WRITTEN)
    OR A
    SBC HL,DE
    JP C,N_RANGE_FAIL
    LD B,H
    LD C,L
N_PAD_LOOP:
    LD A,B
    OR C
    RET Z
    PUSH BC
    XOR A
    CALL WOBJ
    POP BC
    DEC BC
    JR N_PAD_LOOP
CLOSE2:
CLSOBJ:
    LD HL,(N_OUTPUT_COUNT)
    LD A,H
    OR L
    CALL NZ,N_FLUSH_OBJECT
    RET
N_FLUSH_OBJECT:
    LD HL,N_WRITE_OBJECT_OP
    CALL N_TRY
    CALL N_IO_CHECK
    LD HL,0
    LD (N_OUTPUT_COUNT),HL
    LD HL,N_OUTPUT_BUFFER
    LD DE,N_OUTPUT_BUFFER+1
    LD BC,255
    LD (HL),0
    LDIR
    RET
N_RELOC_FAIL:
    LD HL,N_RELOC_MSG
    JP N_FAIL
N_RANGE_FAIL:
    LD HL,N_RANGE_MSG
    JP N_FAIL
; I/O helpers. All path descriptors are copied to common block 0.
N_STAGE_NAME:
    LD DE,0A01H
    LD B,0
N_STAGE_LOOP:
    LD A,(HL)
    LD (DE),A
    INC HL
    INC DE
    OR A
    RET Z
    INC B
    JR N_STAGE_LOOP
N_NAME_ARGS:
    LD HL,0A01H
    LD DE,0A01H
    LD B,0
N_NAME_LENGTH:
    LD A,(HL)
    OR A
    RET Z
    INC HL
    INC B
    JR N_NAME_LENGTH
N_CHECK_NEW:
    LD (N_CHECK_PATH),HL
    CALL N_STAGE_NAME
    LD HL,N_EXISTS_OP
    CALL N_TRY
    CALL N_IO_CHECK
    LD A,(N_EXISTS)
    OR A
    RET Z
    LD HL,N_OVERWRITE_MSG
    CALL N_PRINT
    LD HL,(N_CHECK_PATH)
    CALL N_PRINT
    LD HL,N_CONFIRM_MSG
    CALL N_PRINT
N_CONFIRM_WAIT:
    LD A,4
    RST 18H
    DB 0DH
    JR Z,N_CONFIRM_WAIT
    LD A,B
    OR A
    JR Z,N_CONFIRM_WAIT
    BIT 7,C
    JR NZ,N_CONFIRM_NO
    OR 20H
    CP 'y'
    JR NZ,N_CONFIRM_NO
    LD HL,N_YES_MSG
    JP CLINE
N_CONFIRM_NO:
    LD A,13
    CALL N_CHAR
    LD HL,N_CANCEL_MSG
    JP N_FAIL
N_PRINT:
    PUSH AF
    PUSH HL
N_PRINT_NEXT:
    LD A,(HL)
    OR A
    JR Z,N_PRINT_END
    CALL N_CHAR
    INC HL
    JR N_PRINT_NEXT
N_PRINT_END:
    POP HL
    POP AF
    RET
N_EXISTS_OP:
    CALL N_NAME_ARGS
    RST 18H
    DB 2CH
    PUSH HL
    LD HL,(N_CURRENT_ID)
    LD (HL),0
    INC HL
    LD DE,(0844H)
    LD (HL),E
    INC HL
    LD (HL),D
    INC HL
    LD A,(0846H)
    LD (HL),A
    INC HL
    LD DE,(0847H)
    LD (HL),E
    INC HL
    LD (HL),D
    INC HL
    LD (HL),0
    INC HL
    LD (HL),0
    INC HL
    EX DE,HL
    POP HL
    PUSH HL
    LD B,17
N_ID_COPY_NAME:
    LD A,(HL)
    LD (DE),A
    OR A
    JR Z,N_ID_NAME_END
    INC HL
    INC DE
    DJNZ N_ID_COPY_NAME
N_ID_NAME_END:
    XOR A
    LD (DE),A
    POP HL
    XOR A
    RST 18H
    DB 39H
    LD HL,1000H
    LD DE,32
    LD B,64
    XOR A
    LD (N_EXISTS),A
N_EXISTS_LOOP:
    LD A,(HL)
    OR A
    JR Z,N_EXISTS_NEXT
    LD A,1
    LD (N_EXISTS),A
    LD A,(HL)
    CP 15
    JR NZ,N_ID_FILE
    LD A,0F5H
    JP N_TRY_ERROR
N_ID_FILE:
    PUSH HL
    LD DE,30
    ADD HL,DE
    LD E,(HL)
    INC HL
    LD D,(HL)
    LD HL,(N_CURRENT_ID)
    LD (HL),1
    LD BC,6
    ADD HL,BC
    LD (HL),E
    INC HL
    LD (HL),D
    POP HL
    JR N_EXISTS_DONE
N_EXISTS_NEXT:
    ADD HL,DE
    DJNZ N_EXISTS_LOOP
N_EXISTS_DONE:
    RST 18H
    DB 43H
    RET
N_INPUT_OPEN_OP:
    CALL N_NAME_ARGS
    RST 18H
    DB 2DH
    CALL N_MARK_OWNED
    LD A,(N_CHANNEL)
    LD D,1
    LD E,0
    RST 18H
    DB 33H
    LD A,(N_CHANNEL)
    RST 18H
    DB 2EH
    LD A,(0800H)
    CP 3
    RET Z
    LD A,0F3H
    JP N_TRY_ERROR
; Identity includes device/unit/parent/first record, so path aliases are safe.
N_PROTECT_INPUT:
    LD HL,N_OUTPUT_ID
    CALL N_COMPARE_INPUT
    LD HL,N_LIST_ID
    JP N_COMPARE_INPUT
; Read the directory entry before RWOPEN: its live channel header changes
; 081EH while traversing a BSD chain, so that field is not an identity.
N_INPUT_PROBE_OP:
    CALL N_NAME_ARGS
    RST 18H
    DB 2CH
    PUSH HL
    LD HL,(0844H)
    LD (N_INPUT_ID),HL
    LD A,(0846H)
    LD (N_INPUT_ID+2),A
    LD HL,(0847H)
    LD (N_INPUT_ID+3),HL
    POP HL
    XOR A
    RST 18H
    DB 39H
    LD HL,1000H
    LD DE,32
    LD B,64
N_INPUT_FIND:
    LD A,(HL)
    OR A
    JR NZ,N_INPUT_FOUND
    ADD HL,DE
    DJNZ N_INPUT_FIND
    RST 18H
    DB 43H
    RET
N_INPUT_FOUND:
    LD DE,30
    ADD HL,DE
    LD E,(HL)
    INC HL
    LD D,(HL)
    EX DE,HL
    LD (N_INPUT_ID+5),HL
    RST 18H
    DB 43H
    JP N_PROTECT_INPUT
N_COMPARE_INPUT:
    LD A,(HL)
    OR A
    RET Z
    INC HL
    LD DE,N_INPUT_ID
    LD B,7
N_COMPARE_INPUT_BYTE:
    LD A,(DE)
    CP (HL)
    RET NZ
    INC HL
    INC DE
    DJNZ N_COMPARE_INPUT_BYTE
    LD A,0F6H
    JP N_TRY_ERROR
N_PROTECT_OUTPUT_NAMES:
    LD HL,N_OUTPUT_ID+1
    LD DE,N_LIST_ID+1
    LD B,5
    CALL N_COMPARE_NAMES
    RET NZ
    LD HL,N_OUTPUT_ID+8
    LD DE,N_LIST_ID+8
    LD B,18
    CALL N_COMPARE_NAMES
    RET NZ
    LD HL,N_ALIAS_MSG
    JP N_FAIL
N_COMPARE_NAMES:
    LD A,(DE)
    CP (HL)
    RET NZ
    INC HL
    INC DE
    DJNZ N_COMPARE_NAMES
    XOR A
    RET
N_CREATE_LIST_OP:
    CALL N_NAME_ARGS
    RST 18H
    DB 2DH
    LD A,3
    LD (0800H),A
    CALL N_MARK_OWNED
    LD A,1
    LD (N_LIST_CREATED),A
    LD A,7
    LD D,2
    LD E,0
    RST 18H
    DB 33H
    RET
N_MARK_OWNED:
    LD A,(N_CHANNEL)
    LD E,A
    LD D,0
    LD HL,N_OWNED
    ADD HL,DE
    LD (HL),1
    RET
N_CLOSE_OP:
    LD A,(N_CHANNEL)
    LD E,A
    LD D,0
    LD HL,N_OWNED
    ADD HL,DE
    LD A,(HL)
    OR A
    RET Z
    PUSH HL
    LD A,(N_CHANNEL)
    LD B,1
    RST 18H
    DB 38H
    POP HL
    LD (HL),0
    RET
N_ALLOCATE_OP:
    LD HL,N_OUTPUT
    CALL N_STAGE_NAME
    CALL N_NAME_ARGS
    RST 18H
    DB 2DH
    LD A,1
    LD (0800H),A
    LD HL,0
    LD (0812H),HL
    LD (081EH),HL
    LD HL,(N_LENGTH)
    LD (0814H),HL
    LD HL,(N_ORIGIN)
    LD (0816H),HL
    LD HL,(N_EXEC)
    LD (0818H),HL
    LD HL,N_TRY_CPU
    LD DE,0578H
    LD BC,8
    LDIR
    ; 2026-12-15 slash standalone IOCS: reserve OBJ records for DEFNC writes.
    LD DE,0F600H
    XOR A
    RST 18H
    DB 31H
    LD A,1
    LD (N_CREATED),A
    LD HL,N_OUTPUT
    CALL N_STAGE_NAME
    CALL N_NAME_ARGS
    RST 18H
    DB 2CH
    XOR A
    RST 18H
    DB 39H
    LD HL,1000H
    LD DE,32
    LD B,64
N_FIND_RECORD:
    LD A,(HL)
    OR A
    JR NZ,N_FOUND_RECORD
    ADD HL,DE
    DJNZ N_FIND_RECORD
    LD A,0F4H
    JP N_TRY_ERROR
N_FOUND_RECORD:
    LD DE,30
    ADD HL,DE
    LD E,(HL)
    INC HL
    LD D,(HL)
    LD (N_OUTPUT_RECORD),DE
    RST 18H
    DB 43H
    RET
N_WRITE_OBJECT_OP:
    LD HL,N_OUTPUT
    CALL N_STAGE_NAME
    CALL N_NAME_ARGS
    RST 18H
    DB 2CH
    LD HL,N_TRY_CPU
    LD DE,0578H
    LD BC,8
    LDIR
    LD BC,(N_OUTPUT_RECORD)
    LD DE,256
    LD HL,N_OUTPUT_BUFFER
    LD A,2
    RST 18H
    DB 42H
    LD HL,(N_OUTPUT_RECORD)
    INC HL
    LD (N_OUTPUT_RECORD),HL
    RET
N_DELETE_OP:
    CALL N_NAME_ARGS
    RST 18H
    DB 2DH
    OR A
    RST 18H
    DB 3DH
    RET
N_CHECK_CHANNELS:
    DI
    LD A,1
    OUT (0B4H),A
    LD A,(0588H)
    OUT (0B5H),A
    LD HL,(0596H)
    LD B,32
N_CHANNEL_SCAN:
    LD A,(HL)
    OR A
    JR Z,N_CHANNEL_RESTORE
    CP 8
    JR NC,N_CHANNEL_NEXT
    LD A,1
    LD (N_BUSY),A
    JR N_CHANNEL_RESTORE
N_CHANNEL_NEXT:
    INC HL
    LD E,(HL)
    INC HL
    LD D,(HL)
    INC HL
    ADD HL,DE
    DJNZ N_CHANNEL_SCAN
    LD A,1
    LD (N_BUSY),A
N_CHANNEL_RESTORE:
    LD A,1
    OUT (0B4H),A
    LD A,(N_TRY_CPU+1)
    OUT (0B5H),A
    EI
    RET
N_IO_CHECK:
    OR A
    RET Z
    LD (N_LAST_ERROR),A
    CP 0F6H
    LD HL,N_ALIAS_MSG
    JP Z,N_FAIL
    LD HL,N_IO_MSG
    JP N_FAIL
N_CLEANUP:
    LD A,1
    LD (N_CHANNEL),A
N_CLEANUP_LOOP:
    LD HL,N_CLOSE_OP
    CALL N_TRY
    LD A,(N_CHANNEL)
    INC A
    LD (N_CHANNEL),A
    CP 8
    JR C,N_CLEANUP_LOOP
    LD A,(N_STATUS)
    OR A
    JR Z,N_EXIT
    LD A,(N_CREATED)
    OR A
    JR Z,N_DELETE_LIST
    LD HL,N_OUTPUT
    CALL N_STAGE_NAME
    LD HL,N_DELETE_OP
    CALL N_TRY
N_DELETE_LIST:
    LD A,(N_LIST_CREATED)
    OR A
    JR Z,N_EXIT
    LD HL,N_LIST_NAME
    CALL N_STAGE_NAME
    LD HL,N_DELETE_OP
    CALL N_TRY
N_EXIT:
    LD A,(N_STATUS)
    LD L,A
    LD H,0
    LD SP,(N_PARENT_SP)
    RET
; IOCS error isolation; never invokes a CP/M jump vector or BDOS service.
N_TRY:
    LD (N_TRY_OP),HL
    PUSH IX
    PUSH IY
    EXX
    PUSH BC
    PUSH DE
    PUSH HL
    EXX
    EX AF,AF'
    PUSH AF
    EX AF,AF'
    LD A,I
    PUSH AF
    POP HL
    LD (N_TRY_IFF),HL
    DI
    LD (N_TRY_SP),SP
    LD HL,(059EH)
    LD (N_TRY_VECTOR),HL
    LD HL,N_TRY_CPU
    LD BC,08B5H
    XOR A
    OUT (0B4H),A
    INIR
    LD HL,0570H
    LD DE,N_TRY_MAPS
    LD BC,24
    LDIR
    LD HL,N_TRY_CPU
    LD DE,0570H
    LD BC,8
    LDIR
    LD HL,N_TRY_ERROR
    LD (059EH),HL
    XOR A
    LD (N_TRY_CODE),A
    EI
    CALL N_TRY_CALL
    JR N_TRY_FINISH
N_TRY_ERROR:
    LD (N_TRY_CODE),A
N_TRY_FINISH:
    DI
    LD SP,(N_TRY_SP)
    LD HL,(N_TRY_VECTOR)
    LD (059EH),HL
    LD HL,N_TRY_MAPS
    LD DE,0570H
    LD BC,24
    LDIR
    LD HL,N_TRY_CPU
    LD BC,08B5H
    XOR A
    OUT (0B4H),A
    OTIR
    EX AF,AF'
    POP AF
    EX AF,AF'
    EXX
    POP HL
    POP DE
    POP BC
    EXX
    POP IY
    POP IX
    LD A,(N_TRY_IFF)
    AND 4
    JR Z,N_TRY_OFF
    EI
N_TRY_OFF:
    LD A,(N_TRY_CODE)
    OR A
    RET
N_TRY_CALL:
    LD HL,(N_TRY_OP)
    JP (HL)
N_PARENT_SP: DW 0
N_STATUS: DB 0
N_ARGC: DB 0
N_ARGI: DB 0
N_WANT_LIST: DB 0
N_CREATED: DB 0
N_LIST_CREATED: DB 0
N_BUSY: DB 0
N_EXISTS: DB 0
N_CURRENT_ID: DW 0
N_CHECK_PATH: DW 0
N_OUTPUT_ID: DS 26
N_LIST_ID: DS 26
N_INPUT_ID: DS 7
N_PROBE_NAME: DS 64
N_CHANNEL: DB 0
N_LAST_ERROR: DB 0
N_KEY: DB 0
N_SUCCESS: DW 0
LASTEXTSYM: DW 0
N_ORIGIN: DW 0FFFFH
N_LENGTH: DW 0
N_EXEC: DW 0
N_WRITTEN: DW 0
N_OUTPUT_COUNT: DW 0
N_OUTPUT_RECORD: DW 0
N_LIST_COUNT: DW 0
N_READ_POINTER: DW 0
N_READ_LENGTH: DW 0
INCLVL: DB 0
N_OWNED: DS 8
N_CONTEXTS: DS 24
N_CR_FLAGS: DS 6
N_SOURCE: DS 68
N_OUTPUT: DS 68
N_LIST_NAME: DS 68
N_INCLUDE_NAME: DS 64
N_INPUT_PATHS: DS 384
N_RESOLVED_NAME: DS 64
N_OUTPUT_BUFFER: DS 256
N_LIST_BUFFER: DS 256
N_INPUT_BUFFERS: DS 1536
N_TRY_OP: DW 0
N_TRY_SP: DW 0
N_TRY_VECTOR: DW 0
N_TRY_IFF: DW 0
N_TRY_CODE: DB 0
N_TRY_CPU: DS 8
N_TRY_MAPS: DS 24
N_DEFAULT_AS: DB '.AS',0
N_DEFAULT_BIN: DB '.BIN',0
N_DEFAULT_LST: DB '.LST',0
N_SIGNON: DB 'Z80AS 4.8 / slash port 0.2 (absolute OBJ)',0
N_USAGE: DB 'usage: z80as [-l] [-q] [-o output] source',0
N_DONE: DB 'z80as: done',0
N_IO_MSG: DB 'z80as: IOCS I/O error',0
N_BUSY_MSG: DB 'z80as: file channel 1..7 already in use',0
N_ABI_MSG: DB 'z80as: native slashAPP/A4 required',0
N_NAME_MSG: DB 'z80as: path too long',0
N_OVERWRITE_MSG: DB 'z80as: overwrite ',0
N_CONFIRM_MSG: DB '? [y/N] ',0
N_YES_MSG: DB 'yes',0
N_CANCEL_MSG: DB 'z80as: cancelled; existing outputs preserved',0
N_ALIAS_MSG: DB 'z80as: output aliases an input or another output',0
N_PASS_MSG: DB 'z80as: first pass failed; existing outputs preserved',0
N_ORG_MSG: DB 'z80as: ORG required for absolute output',0
N_RELOC_MSG: DB 'z80as: relocation requires a linker',0
N_RANGE_MSG: DB 'z80as: invalid/backward/wrapped output range',0
N_BREAK_MSG: DB 'z80as: interrupted',0
