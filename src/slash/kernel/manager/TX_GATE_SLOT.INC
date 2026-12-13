; A=lease state, HL=&source pointer, DE=owned stream scratch, BC=validated length.
KFS_TX_COPY:
 OR A
 RET Z
 PUSH HL
 PUSH DE
 LD A,(HL)
 INC HL
 LD H,(HL)
 LD L,A
 LDIR
 POP DE
 POP HL
 LD (HL),E
 INC HL
 LD (HL),D
 RET
TX_REPLY_TAIL:
 INC HL
 LD (HL),C
 INC HL
 INC HL
 INC HL
 LD (HL),2
 LD B,14
 LD HL,0
 OR A
 RET
TX_GATE_SLOT_END:
