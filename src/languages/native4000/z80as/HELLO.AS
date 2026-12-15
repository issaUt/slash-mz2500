        ORG 4000H
        LD HL,MSG
LOOP:   LD A,(HL)
        OR A
        JR NZ,PUTCHAR
        LD HL,0
        RET
PUTCHAR:
        PUSH HL
        RST 18H
        DB 03H
        POP HL
        INC HL
        JR LOOP
MSG:    DB 'HELLO Z80AS',13,0
        DB 'slashAPP',1,0
        DW 4000H,0,0
        END
