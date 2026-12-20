; Installed at 3000h before entering the low bridge. Never overlaps app RAM.
INCLUDE "SLASH_DRIVER_CALLS.INC"
ORG 03000H
    LD A,(02EFFH)
    OR A
    JR NZ,NATIVE_CHECK
    LD BC,0
    LD DE,0
    RET
NATIVE_CHECK:
    ; HL=image origin, BC=file length. Header bounds were checked by bridge.
    PUSH HL
    ADD HL,BC
    LD BC,-16
    ADD HL,BC
    LD DE,NATIVE_MAGIC
    LD B,9
NATIVE_COMPARE:
    LD A,(DE)
    CP (HL)
    JR NZ,NATIVE_BAD
    INC HL
    INC DE
    DJNZ NATIVE_COMPARE
    LD A,(HL)
    LD C,A
    AND 0F9H
    JR NZ,NATIVE_BAD
    LD A,(02EFFH)
    AND 2
    JR Z,NATIVE_NO_VRAM
    BIT 2,C
    JR Z,NATIVE_BAD
NATIVE_NO_VRAM:
    BIT 1,C
    JR NZ,NATIVE_FLAGS_OK
    LD A,(02F14H)
    CP 53H
    JR NZ,NATIVE_FLAGS_OK
    LD A,(02F15H)
    CP 1
    JR Z,NATIVE_BAD
NATIVE_FLAGS_OK:
    INC HL
    POP DE
    LD A,(HL)
    CP E
    JR NZ,NATIVE_REJECT
    INC HL
    LD A,(HL)
    CP D
    JR NZ,NATIVE_REJECT
    ; +12 は4000hからの連続RAM数。旧形式の0は全6ブロック。
    INC HL
    LD A,(HL)
    CP 7
    JR NC,NATIVE_REJECT
    LD B,3
NATIVE_RESERVED:
    INC HL
    LD A,(HL)
    OR A
    JR NZ,NATIVE_REJECT
    DJNZ NATIVE_RESERVED
    LD DE,02F00H
    LD BC,0A401H
    OR A
    RET
NATIVE_BAD:
    POP DE
NATIVE_REJECT:
    SCF
    RET
NATIVE_MAGIC: DB 'slashAPP',1

; Called while shell maps are still active, before clearing any GFREE buffer.
; Do not show scratch bytes as graphics; leave graphics disabled after use.
    DS 03080H-$,0
NATIVE_VRAM_HIDE:
    LD A,(02EFFH)
    AND 2
    RET Z
    PUSH BC
    PUSH DE
    PUSH HL
    PUSH IX
    PUSH IY
    LD A,1
    LD HL,0
    OR A
    RST 18H
    DB 53H
    POP IY
    POP IX
    POP HL
    POP DE
    POP BC
    JR C,NATIVE_VRAM_HIDE_BAD
    XOR A
    RET
NATIVE_VRAM_HIDE_BAD:
    LD A,1
    OR A
    RET

 INCLUDE "HOST_LOADER.INC"
