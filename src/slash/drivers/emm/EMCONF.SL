#include "slash/APP.LIB"
#include "SLASH_DRVMGR.LIB"
EM_EQ(BYTE L[],BYTE R[])
VAR WORD I;
{ I=0;WHILE L[I]==R[I] { IF (L[I]==0) { RETURN 1; } I=I+1; } RETURN 0; }
MAIN()
VAR WORD CAP;
{
 IF (ARGC!=2) { PRINT("usage: emconf --640k|--1m",/);RETURN 2; }
 CAP=0;IF (EM_EQ(ARGV[1],"--640k")) { CAP=10; } IF (EM_EQ(ARGV[1],"--1m")) { CAP=16; }
 IF (CAP==0) { PRINT("usage: emconf --640k|--1m",/);RETURN 2; }
 IF (DM_AVAILABLE()==0) { PRINT("emconf: kernel unavailable",/);RETURN 2; }
 DM_LEN=CAP;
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
 PRINT("EMM declared: ",CAP*64," KiB",/);RETURN 0;
}
