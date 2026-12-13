; 曲は最大3ページ。物理番号は非連続でもよい。
; 180Fh=2ページ目、18FBh=3ページ目。未確保はFFh。
; 再生API/IRQ中だけ8000h～DFFFhへ連続配置し、必ず呼出元へ復元する。
; 登録元も8000h～DFFFhなので、コピー先は4000hの1窓だけを順に切替える。
; 呼出元コードは一時的に隠れるが、ドライバと共通ゲートは見えたまま。
; スタックは低位共通RAMまたはE000h以降。割込み禁止・非再入が前提。
L_OLD_SECOND: DB 0
L_OLD_THIRD: DB 0
L_COPY_INDEX: DB 0
L_COPY_MAP: DB 0
; 他の常駐領域を誤って返却しない。A=候補ページ、AF/HL以外を保持。
L_CHECK_PAGE:
    CP 32
    JR NC,L_PAGE_BAD
    LD H,A
    LD A,($3E06)
    CP H
    JR Z,L_PAGE_BAD
    LD A,($3E07)
    CP H
    JR Z,L_PAGE_BAD
    LD A,H
    ADD A,$40
    LD L,A
    LD H,5
    LD A,(HL)
    CP $D8
    JR NZ,L_PAGE_BAD
    OR A
    RET
L_PAGE_BAD:
    SCF
    RET
L_CHECK_ALL:
    LD A,($3E0F)
    CP $FF
    JR NZ,L_CHECK_TWO
    LD A,($3E10)
    CP $FF
    JR NZ,L_PAGE_BAD
    OR A
    RET
L_CHECK_TWO:
    CALL L_CHECK_PAGE
    RET C
    LD A,($3E10)
    CP $FF
    JR Z,L_CHECK_OK
    LD H,A
    LD A,($3E0F)
    CP H
    JR Z,L_PAGE_BAD
    LD A,H
    JP L_CHECK_PAGE
L_CHECK_OK:
    OR A
    RET
L_RETURN_PAGE:
    CP $FF
    RET Z
    ADD A,$40
    LD L,A
    LD H,5
    LD (HL),$40
    RET
L_FREE:
    PUSH AF
    PUSH HL
    CALL L_CHECK_ALL
    JR C,L_FREE_BAD
    LD A,($3E10)
    CALL L_RETURN_PAGE
    LD A,($3E0F)
    CALL L_RETURN_PAGE
    LD A,$FF
    LD ($3E0F),A
    LD ($3E10),A
    POP HL
    POP AF
    OR A
    RET
L_FREE_BAD:
    POP HL
    POP AF
    SCF
    RET
L_FREE_THIRD:
    CALL L_CHECK_ALL
    RET C
    LD A,($3E10)
    CALL L_RETURN_PAGE
    LD A,$FF
    LD ($3E10),A
    OR A
    RET
; 1ページ曲の高速経路は従来どおり。追加ページがあるときだけ窓を増やす。
L_ALLOCATE:
    LD D,0
L_FIND:
    LD H,5
    LD A,D
    ADD A,$40
    LD L,A
    LD A,(HL)
    CP $40
    JR NZ,L_NEXT
    PUSH HL
    LD HL,POOL_CPU
    LD B,8
L_CPU:
    LD A,(HL)
    AND $3F
    CP D
    JR Z,L_REFERRED
    INC HL
    DJNZ L_CPU
    LD HL,$0570
    LD B,24
L_SOFT:
    LD A,(HL)
    AND $3F
    CP D
    JR Z,L_REFERRED
    INC HL
    DJNZ L_SOFT
    POP HL
    LD (HL),$D8
    LD A,D
    OR A
    RET
L_REFERRED:
    POP HL
L_NEXT:
    INC D
    LD A,D
    CP 32
    JR C,L_FIND
    SCF
    RET
L_CODE_END:
