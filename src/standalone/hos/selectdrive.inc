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
 LD A,(0846H)
 ADD A,49
 CP (HL)
 JP NZ,FAIL
 RET
USELDEV: DW 0
