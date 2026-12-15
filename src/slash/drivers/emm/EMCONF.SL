#include "slash/APP.LIB"
#include "SLASH_DRVMGR.LIB"
VAR WORD DISK;
EM_EQ(BYTE L[],BYTE R[])
VAR WORD I;
{ I=0;WHILE L[I]==R[I] { IF (L[I]==0) { RETURN 1; } I=I+1; } RETURN 0; }
MAIN()
VAR WORD CAP;
{
 IF ((ARGC<2) OR (ARGC>3)) { PRINT("usage: emconf --640k|--1m [--disk=640k|--disk=1m]",/);RETURN 2; }
 CAP=0;IF (EM_EQ(ARGV[1],"--640k")) { CAP=10; } IF (EM_EQ(ARGV[1],"--1m")) { CAP=16; }
 IF (CAP==0) { PRINT("usage: emconf --640k|--1m [--disk=640k|--disk=1m]",/);RETURN 2; }
 IF (DM_AVAILABLE()==0) { PRINT("emconf: kernel unavailable",/);RETURN 2; }

 #ASM
 LD A,I
 PUSH AF
 DI
 IN A,($B4)
 PUSH AF
 LD A,5
 OUT ($B4),A
 IN A,($B5)
 PUSH AF
 LD A,5
 OUT ($B4),A
 LD A,6
 OUT ($B5),A
 LD HL,($A008)
 LD DE,$4D45
 OR A
 SBC HL,DE
 JR NZ,ECREADFAIL
 LD HL,($A00A)
 LD DE,$3144
 OR A
 SBC HL,DE
 JR NZ,ECREADFAIL
 LD A,($A00C)
 JR ECREADOK
ECREADFAIL:
 XOR A
ECREADOK:
 LD L,A
 LD H,0
 LD (_V_DISK),HL
 POP AF
 LD B,A
 LD A,5
 OUT ($B4),A
 LD A,B
 OUT ($B5),A
 POP AF
 OUT ($B4),A
 POP AF
 JP PO,ECREADEND
 EI
ECREADEND:
 #END

 IF (DISK==0) { PRINT("emconf: FS06 required",/);RETURN 1; }
 DISK=10;
 IF (ARGC==3) {
  IF (EM_EQ(ARGV[2],"--disk=1m")) { DISK=16; }
  ELSE { IF (EM_EQ(ARGV[2],"--disk=640k")==0) { PRINT("emconf: invalid disk size",/);RETURN 2; } }
 }
 IF (DISK>CAP) { PRINT("emconf: disk exceeds memory",/);RETURN 2; }
 DM_LEN=CAP; IF (DISK==16) { DM_LEN=17; }

 #ASM
 PUSH IX
 LD HL,(_V_DM_LEN)
 LD DE,0
 LD A,SLDM_DEF_KIND_EMM
 SLDM SLDM_INSTALL_SERVICE
 LD (_V_DM_STATUS),HL
 POP IX
 #END
 IF (DM_STATUS==$9203) { PRINT("emconf: EMM is in use; stop users first",/);RETURN 1; }
 IF (DM_STATUS!=0) { PRINT("emconf: error ",HEX4$(DM_STATUS),/);RETURN 1; }

 #ASM
 LD A,I
 PUSH AF
 DI
 IN A,($B4)
 PUSH AF
 LD A,5
 OUT ($B4),A
 IN A,($B5)
 PUSH AF
 LD A,5
 OUT ($B4),A
 LD A,6
 OUT ($B5),A
 LD HL,($A008)
 LD DE,$4D45
 OR A
 SBC HL,DE
 JR NZ,ECWRITEFAIL
 LD HL,($A00A)
 LD DE,$3144
 OR A
 SBC HL,DE
 JR NZ,ECWRITEFAIL
 LD A,(_V_DISK)
 LD ($A00C),A
 JR ECWRITEOK
ECWRITEFAIL:
 XOR A
ECWRITEOK:
 LD L,A
 LD H,0
 LD (_V_DISK),HL
 POP AF
 LD B,A
 LD A,5
 OUT ($B4),A
 LD A,B
 OUT ($B5),A
 POP AF
 OUT ($B4),A
 POP AF
 JP PO,ECWRITEEND
 EI
ECWRITEEND:
 #END
 PRINT("EMM ",CAP*64," KiB, disk ",DISK*64," KiB",/);RETURN 0;
}
