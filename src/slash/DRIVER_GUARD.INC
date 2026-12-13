
; 前景1ページの所有権検証。CLOCK互換またはsDRV/ABI1/window4プロファイルだけを許可。
; 本格的な複数ページ/API/IRQ管理は別段階で拡張する。
DG_SNAPSHOT:
    LD A,I
    PUSH AF
    DI
    LD A,0
    LD (DG_PAGE),A
DG_SNAP_NEXT:
    CALL DG_VALIDATE
    LD A,(DG_PAGE)
    LD E,A
    LD D,0
    LD HL,DG_BEFORE
    ADD HL,DE
    LD (HL),0
    JR NZ,DG_SNAP_STORE
    INC (HL)
DG_SNAP_STORE:
    LD HL,DG_PAGE
    INC (HL)
    LD A,(HL)
    CP 32
    JR NZ,DG_SNAP_NEXT
    POP AF
    JP PO,DG_SNAP_DONE
    EI
DG_SNAP_DONE:
    RET
; HL=起動前の属性表。40<->D8のうち検証済みCLOCKだけを許可。
DG_ALLOWED:
    LD (DG_TABLE),HL
    XOR A
    LD (DG_PAGE),A
DG_CHECK_NEXT:
    LD A,(DG_PAGE)
    LD E,A
    LD D,0
    LD HL,(DG_TABLE)
    ADD HL,DE
    LD B,(HL)
    LD HL,$0540
    ADD HL,DE
    LD A,(HL)
    CP B
    JR Z,DG_CHECK_ADVANCE
    LD A,(DG_PAGE)
    CP 32
    JP NC,SG_DENIED
    LD A,B
    CP $40
    JR Z,DG_NEW
    CP $D8
    JP NZ,SG_DENIED
    LD A,(HL)
    CP $40
    JP NZ,SG_DENIED
    LD HL,DG_BEFORE
    ADD HL,DE
    LD A,(HL)
    CP 1
    JP NZ,SG_DENIED
    JR DG_CHECK_ADVANCE
DG_NEW:
    CALL DG_VALIDATE
    RET NZ
DG_CHECK_ADVANCE:
    LD HL,DG_PAGE
    INC (HL)
    LD A,(HL)
    CP 48
    JR NZ,DG_CHECK_NEXT
    XOR A
    RET
; C000h窓だけを一時差替え。シェル/コマンド実行窓は触らない。
; 成功Z。B4選択位置、CPUマップ、IFFを呼出前へ戻す。
DG_VALIDATE:
    LD A,(DG_PAGE)
    ADD A,$40
    LD L,A
    LD H,5
    LD A,(HL)
    CP $D8
    RET NZ
    LD A,I
    PUSH AF
    DI
    IN A,($B4)
    PUSH AF
    LD A,6
    OUT ($B4),A
    IN A,($B5)
    PUSH AF
    LD A,6
    OUT ($B4),A
    LD A,(DG_PAGE)
    OUT ($B5),A
    CALL DG_HEADER
    PUSH AF
    POP BC
    POP AF
    LD E,A
    LD A,6
    OUT ($B4),A
    LD A,E
    OUT ($B5),A
    POP AF
    OUT ($B4),A
    POP AF
    JP PO,DG_VALIDATE_NO_EI
    EI
DG_VALIDATE_NO_EI:
    PUSH BC
    POP AF
    RET
DG_HEADER:
    CALL DMG_VALIDATE
    RET Z
    LD HL,$DF80
    LD DE,DG_MAGIC
    LD B,12
DG_MAGIC_NEXT:
    LD A,(DE)
    CP (HL)
    RET NZ
    INC DE
    INC HL
    DJNZ DG_MAGIC_NEXT
    LD A,(DG_PAGE)
    CP (HL)
    RET NZ
    INC HL
    CPL
    CP (HL)
    RET NZ
    ; IDは1～8文字のASCII。NUL以降はゼロ埋めを要求する。
    LD HL,$DF90
    LD A,(HL)
    OR A
    JP Z,SG_DENIED
    LD B,8
DG_ID_ASCII:
    LD A,(HL)
    OR A
    JR Z,DG_ID_PADDING
    CP 33
    RET C
    CP 127
    JP NC,SG_DENIED
    INC HL
    DJNZ DG_ID_ASCII
    JR DG_ID_COUNT
DG_ID_PADDING:
    LD A,(HL)
    OR A
    RET NZ
    INC HL
    DJNZ DG_ID_PADDING
DG_ID_COUNT:
    LD A,(HL)
    CP 1
    RET NZ
    INC HL
    LD A,(DG_PAGE)
    CP (HL)
    RET NZ
    LD HL,$DFA1
    LD A,(HL)
    INC HL
    OR (HL)
    RET NZ
    LD HL,($DFA4)
    LD DE,8
    OR A
    SBC HL,DE
    RET C
    LD HL,($DFA4)
    LD DE,$1F81
    OR A
    SBC HL,DE
    JP NC,SG_DENIED
    LD A,($C000)
    CP $C3
    RET NZ
    LD A,($DFA3)
    OR A
    RET NZ
    LD HL,$DF9A
    LD B,7
DG_UNUSED_PAGES:
    LD A,(HL)
    CP $FF
    RET NZ
    INC HL
    DJNZ DG_UNUSED_PAGES
    LD HL,$C003
    LD DE,DG_CODE
    LD B,5
    CALL DG_COMPARE
    JR NZ,DG_GENERIC_PROFILE
    ; 旧CLOCKのID/未使用プロファイルを継続検証。
    LD HL,$DF90
    LD DE,DG_ID
    LD B,8
    CALL DG_COMPARE
    RET NZ
    LD HL,($DFA6)
    LD A,H
    OR L
    RET NZ
    JR DG_RESERVED
DG_GENERIC_PROFILE:
    LD HL,$C003
    LD DE,DG_GENERIC
    LD B,5
    CALL DG_COMPARE
    RET NZ
    LD HL,($DFA6)
    LD DE,$0401
    OR A
    SBC HL,DE
    RET NZ
DG_RESERVED:
    LD HL,$DFA8
    LD B,23
DG_RESERVED_NEXT:
    LD A,(HL)
    OR A
    RET NZ
    INC HL
    DJNZ DG_RESERVED_NEXT
    LD HL,$DF80
    LD B,64
    XOR A
DG_CHECKSUM:
    ADD A,(HL)
    INC HL
    DJNZ DG_CHECKSUM
    OR A
    RET
DG_COMPARE:
    LD A,(DE)
    CP (HL)
    RET NZ
    INC HL
    INC DE
    DJNZ DG_COMPARE
    XOR A
    RET
DG_GENERIC: DB "sDRV",1
DG_MAGIC: DB "slashDRV",1,64,1,1
DG_ID: DB "CLOCK",0,0,0,1
DG_CODE: DB "RCLK",1
DG_BEFORE: DS 32
DG_PAGE: DB 0
DG_TABLE: DW 0

INCLUDE "MANAGER_GUARD.INC"
