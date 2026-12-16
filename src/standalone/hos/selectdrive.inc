; IOCS 2Ch needs the drive name in common RAM. Confirm both descriptor and unit.
USEL:
 LD (USELDEV),DE
 EX DE,HL
 LD DE,0A01H
 LD BC,4
 LDIR
 LD DE,0A01H
 LD B,4
 RST 18H
 DB 2CH
 LD HL,(USELDEV)
 LD DE,084AH
 LD A,(DE)
 CP (HL)
 JP NZ,FAIL
 INC DE
 INC HL
 LD A,(DE)
 CP (HL)
 JP NZ,FAIL
 INC HL
 #IF SYS_UPDATE == 1
 ; 0846h は装置ごとのユニット番号。HD5..8 は 0..3。
 LD A,(HL)
 SUB 49
 AND 3
 LD HL,0846H
 #ELSE
 LD A,(0846H)
 ADD A,49
 #ENDIF
 CP (HL)
 JP NZ,FAIL
 RET
USELDEV: DW 0
