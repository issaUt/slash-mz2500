; 07h の末尾を窓3に割り当てて呼ぶ。入力は共通RAMの区画表と装置番号。
; 検査のみ。異常時はキャリーを立てて06h側で管理情報を復元する。
ORG 07E00H
 LD HL,1000H
 LD DE,SIG
 LD B,16
 CALL MATCH8
 JP NZ,INVALID
 ; D:E:B is the first legal LAD after the preceding extent.
 LD DE,0
 LD C,E
 LD B,33
PARTLOOP:
 LD A,(HL)
 OR A
 JR Z,PARTDONE
 AND 7FH
 DEC A
 CP C
 JP NZ,INVALID
 INC HL
 LD A,(HL)
 INC HL
 CP 255
 JR NZ,PTLEN
 LD A,(HL)
 OR A
 JP NZ,INVALID
 DEC A
PTLEN:
 OR (HL)
 JR Z,INVALID
 INC HL
 LD A,(HL)
 DEC A
 JR NZ,INVALID
 INC HL
 OR (HL)
 JR NZ,INVALID
 ; Compare the full start, allowing gaps but never overlap.
 INC HL
 LD A,(HL)
 CP D
 JR C,INVALID
 LD D,A
 INC HL
 LD A,(HL)
 JR NZ,PTHIGH
 CP E
 JR C,INVALID
PTHIGH:
 LD E,A
 INC HL
 LD A,(HL)
 JR NZ,PTLOW
 CP B
 JR C,INVALID
PTLOW:
 ; Add both length bytes, propagating carry through the bank.
 LD B,A
 LD A,L
 SUB 5
 LD L,A
 LD A,B
 ADD A,(HL)
 LD B,A
 DEC HL
 LD A,E
 ADC A,(HL)
 LD E,A
 JR NC,NOEXT
 INC D
 JR Z,INVALID
NOEXT:
 LD A,L
 ADD A,15
 LD L,A
 INC C
 LD A,C
 CP 4
 JR NZ,PARTLOOP
PARTDONE:
 LD A,(0846H)
 CP C
 JR NC,INVALID
 OR A
 RET
INVALID:
 SCF
 RET
MATCH8:
 LD A,(DE)
 CP (HL)
 RET NZ
 INC DE
 INC HL
 DJNZ MATCH8
 RET
SIG: DB "EHSASI 20220510",0
