#include "slash/APP.LIB"
// IOCS02: 0CEDh=画面モード、0D5Ah=描画ページ、0D5Ch=プレーン、0D19h=VIEW。
VAR WORD ERROR, RESTORE_ERROR, GC_PAGE, GC_PLANES, GC_COUNT, GC_INDEX;
VAR BYTE GC_VIEW[11], BYTE GC_OPTION[];
VAR WORD GC_PALETTE;
MAIN()
{
    GC_PALETTE=0;
    IF (ARGC==2) {
        GC_OPTION=ARGV[1];
        IF ((GC_OPTION[0]==45) AND (GC_OPTION[1]==112) AND (GC_OPTION[2]==0)) { GC_PALETTE=1; }
        ELSE { PRINT("usage: gcls [-p]",/); RETURN 2; }
    } ELSE IF (ARGC!=1) { PRINT("usage: gcls [-p]",/); RETURN 2; }
    #ASM
    LD A,(0D5AH)
    LD (_V_GC_PAGE),A
    LD A,(0D5CH)
    LD (_V_GC_PLANES),A
    LD HL,0D19H
    LD DE,_V_GC_VIEW+4
    LD BC,8
    LDIR
    LD A,(0CEDH)
    LD L,1
    BIT 6,A
    JR NZ,GC_COUNT_READY
    INC L
    AND 0A0H
    JR NZ,GC_COUNT_READY
    LD L,4
GC_COUNT_READY:
    LD H,0
    LD (_V_GC_COUNT),HL
    LD HL,GC_CLEAR
    LD (_HL),HL
    JP GC_READY
GC_CLEAR:
    LD A,(0CEDH)
    AND 0F0H
    CP 20H
    JR NZ,GC_NORMAL
    ; 256色は両ページを消す。各面は250バイト×32回、末尾192バイトは保持。
    LD A,20H
GC_PLANE:
    LD C,32
    LD HL,0A000H
GC_CHUNK:
    ; 250バイトごとに窓5と割り込み状態を戻す。描画ページとVIEWは変更しない。
    LD D,A
    LD A,I
    PUSH AF
    DI
    IN A,(0B4H)
    PUSH AF
    LD A,5
    OUT (0B4H),A
    IN A,(0B5H)
    PUSH AF
    LD A,5
    OUT (0B4H),A
    LD A,D
    OUT (0B5H),A
    LD B,250
    XOR A
GC_ZERO:
    LD (HL),A
    INC HL
    DJNZ GC_ZERO
    LD A,5
    OUT (0B4H),A
    POP AF
    OUT (0B5H),A
    POP AF
    OUT (0B4H),A
    POP AF
    JP PO,GC_MAPPED_BACK
    EI
GC_MAPPED_BACK:
    LD A,D
    DEC C
    JR NZ,GC_CHUNK
    INC A
    CP 30H
    JR C,GC_PLANE
    JR GC_PALETTE_INIT
GC_NORMAL:
    ; 全プレーン、画面全体を対象にする。表示ページは切り替えない。
    LD HL,00FFH
    LD A,2
    RST 18H
    DB 53H
    SCF
    RST 18H
    DB 52H
    LD HL,0
    LD (_V_GC_INDEX),HL
GC_NEXT:
    LD HL,(_V_GC_INDEX)
    XOR A
    RST 18H
    DB 53H
    XOR A
    RST 18H
    DB 45H
    LD HL,(_V_GC_INDEX)
    INC HL
    LD (_V_GC_INDEX),HL
    LD DE,(_V_GC_COUNT)
    OR A
    SBC HL,DE
    JR C,GC_NEXT
GC_PALETTE_INIT:
    LD A,(_V_GC_PALETTE)
    OR A
    RET Z
    ; COLOR/Cy=1 initializes palettes through IOCS without a caller table.
    ; Keep screen mode, display page and the selected 256-colour CBLOCK.
    XOR A
    SCF
    RST 18H
    DB 54H
    LD A,1
    SCF
    RST 18H
    DB 54H
    RET
GC_READY:
    #END
    GC_TRY(); ERROR = ^HL;
    #ASM
    LD HL,GC_RESTORE
    LD (_HL),HL
    JP GC_RESTORE_READY
GC_RESTORE:
    LD A,(0CEDH)
    AND 0F0H
    CP 20H
    RET Z
    ; VIEW maps the upper address space to IOCS banks. Stage its 12-byte
    ; descriptor in common block 0, as for the ZBASIC graphics descriptors.
    LD HL,_V_GC_VIEW
    LD DE,0CC0H
    LD BC,12
    LDIR
    LD HL,0CC0H
    OR A
    RST 18H
    DB 52H
    LD HL,(_V_GC_PLANES)
    LD A,2
    RST 18H
    DB 53H
    LD HL,(_V_GC_PAGE)
    XOR A
    RST 18H
    DB 53H
    RET
GC_RESTORE_READY:
    #END
    GC_TRY(); RESTORE_ERROR = ^HL;
    IF (ERROR == 0) { ERROR = RESTORE_ERROR; }
    IF (ERROR != 0) { SLERR_API_DIAG(0,"gcls",ERROR); RETURN 1; }
    RETURN 0;
}

// Graphics IOCS maps the top RAM window: neither SP=0 nor the fixed command
// stack may be used while it runs. No directory receive is active in gcls;
// borrow the upper part of its common 1000h..1FFFh scratch area temporarily.
GC_TRY()
{
    #ASM
    LD (GC_SAVED_SP),SP
    LD SP,01FF0H
    CALL IOCS_TRY
    LD SP,(GC_SAVED_SP)
    JP GC_TRY_END
GC_SAVED_SP: DW 0
GC_TRY_END:
    #END
}
