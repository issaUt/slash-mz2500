; Bounded pure-memory helpers for the optional FILE transaction lease prototype.
; Called with the driver at8000h and manager at4000h. Never perform I/O or wait.
KFS_TX_VIEW:
 PUSH DE
 PUSH HL
 OR A
 JR Z,KTV_EMPTY
 LD (HL),2
 INC HL
 LD (HL),A
 INC HL
 LD E,(IX+0)
 LD D,(IX+1)
 LD A,(DE)
 LD (HL),A
 INC HL
 LD E,(IX+2)
 LD D,(IX+3)
 LD A,(DE)
 LD (HL),A
 INC HL
 EX DE,HL
 LD L,(IX+4)
 LD H,(IX+5)
 LD BC,4
 LDIR
 LD L,(IX+6)
 LD H,(IX+7)
 LD C,4
 LDIR
 EX DE,HL
 LD C,16
 ADD HL,BC
 EX DE,HL
 LD L,(IX+8)
 LD H,(IX+9)
 LD C,2
 LDIR
 LD L,(IX+10)
 LD H,(IX+11)
 LD A,(HL)
 LD (DE),A
 INC DE
 LD L,(IX+12)
 LD H,(IX+13)
 LD A,(HL)
 LD (DE),A
 POP HL
 POP DE
 LD C,32
 LDIR
 LD HL,0
 RET
KTV_EMPTY:
 POP HL
 POP HL
 LD (HL),2
 INC HL
 LD (HL),0
 LD D,H
 LD E,L
 INC DE
 LD BC,30
 LDIR
 LD HL,0
 RET
; Only 256-byte SOURCE contexts are staged. Their +32..159 bytes are
; reserved scratch, stable across the A000h mapping. The input pointer is
; restored by FS_RETURN on success and failure; legacy 32-byte contexts skip it.
FS_STAGE_TARGET:
 PUSH HL
 LD HL,(FS_CONTEXT)
 LD DE,32
 ADD HL,DE
 LD (FS_PATH),HL
 EX DE,HL
 POP HL
 RET
TX_VIEW_SLOT_END:
