; SOURCE16,C=32: HL points to the existing KFE context (fields through27).
; Directory pointer26 is stable C000..EFFF, snapshot pointer10 must beA000.
; Save the real caller slot5 page via the foreground gate; never trust a page ID
; supplied by the application. Slot6 aliases it only during the2048-byte copy.
FSP_SNAPSHOT:
 LD A,(FIO_WIDE)
 CP 32
 JP NZ,FIO_BAD
 LD HL,(FIO_CONTEXT)
 LD DE,10
 ADD HL,DE
 LD A,(HL)
 OR A
 JP NZ,FIO_BAD
 INC HL
 LD A,(HL)
 CP $A0
 JP NZ,FIO_BAD
 LD DE,15
 ADD HL,DE
 LD E,(HL)
 INC HL
 LD D,(HL)
 EX DE,HL
 LD B,64
FSP_PATH_CHECK:
 LD A,H
 CP $C0
 JP C,FIO_BAD
 CP $F0
 JP NC,FIO_BAD
 LD A,(HL)
 OR A
 JR Z,FSP_PATH_OK
 INC HL
 DJNZ FSP_PATH_CHECK
 JP FIO_BAD
FSP_PATH_OK:
 LD A,(FS_CALLER_PAGE)
 ; Real MMU reads can include bit 7. Only bits 0..5 are the page ID.
 AND $3F
 LD (FS_CALLER_PAGE),A
 CP 32
 JP NC,FIO_BAD
 LD L,A
 LD H,5
 LD DE,$0040
 ADD HL,DE
 LD A,(HL)
 CP $D8
 JR Z,FSP_PAGE_OK
 CP $D9
 JP NZ,FIO_BAD
FSP_PAGE_OK:
 ; Reject aliases with another live CPU window, including manager and FILE.
 LD A,I
 PUSH AF
 DI
 IN A,($B4)
 PUSH AF
 XOR A
 OUT ($B4),A
 LD A,(FS_CALLER_PAGE)
 LD C,A
 LD B,8
 LD D,0
FSP_MAP_CHECK:
 IN A,($B5)
 AND $3F
 CP C
 JR NZ,FSP_MAP_NEXT
 INC D
FSP_MAP_NEXT:
 DJNZ FSP_MAP_CHECK
 POP AF
 OUT ($B4),A
 POP AF
 JP PO,FSP_IFF_READY
 EI
FSP_IFF_READY:
 LD A,D
 OR A
 JP NZ,FIO_BAD
 LD HL,FSP_WORK
 JP FIO_TRY
FSP_WORK:
 CALL FI_CURRENT
 LD HL,(FIO_CONTEXT)
 LD DE,26
 ADD HL,DE
 LD E,(HL)
 INC HL
 LD D,(HL)
 EX DE,HL
 LD A,(HL)
 OR A
 JR Z,FSP_ALL
 LD DE,$0A01
 LD B,0
FSP_STAGE:
 LD A,(HL)
 LD (DE),A
 OR A
 JR Z,FSP_NAME
 INC HL
 INC DE
 INC B
 JR FSP_STAGE
FSP_NAME:
 LD DE,$0A01
 RST $18
 DB $2C
 JR FSP_LIST
FSP_ALL:
 LD HL,$002A
 LD ($0A01),HL
 LD HL,$0A01
FSP_LIST:
 XOR A
 RST $18
 DB $39
 CALL FIO_ALIAS_CALLER
 LD HL,$1000
 LD DE,$C000
 LD BC,2048
 LDIR
 CALL FIO_ALIAS_END
 RST $18
 DB $43
 RET
