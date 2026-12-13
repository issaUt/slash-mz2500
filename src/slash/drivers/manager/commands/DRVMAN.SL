#include "slash/APP.LIB"
#include "SLASH_DRVMGR.LIB"
DM_EQ(BYTE L[],BYTE R[])
VAR WORD I;
{ I=0;WHILE L[I]==R[I] { IF (L[I]==0) { RETURN 1; } I=I+1; } RETURN 0; }
MAIN()
VAR WORD CAP;
{
 IF (DM_AVAILABLE()==0) { PRINT("drvman: kernel unavailable; restart SLASH",/);RETURN 2; }
 IF (ARGC==1) { PRINT("kernel active (2 blocks)",/);RETURN 0; }
 IF (ARGC!=2) { PRINT("usage: drvman [--1m|--640k|-r]",/);RETURN 2; }
 IF (DM_EQ(ARGV[1],"-r")) { PRINT("drvman: kernel is permanent",/);RETURN 2; }
 CAP=0;IF (DM_EQ(ARGV[1],"--1m")) { CAP=16; } IF (DM_EQ(ARGV[1],"--640k")) { CAP=10; }
 IF (CAP==0) { PRINT("use emconf --1m or --640k",/);RETURN 2; }
 DM_LEN=CAP;
 #ASM
 PUSH IX
 LD HL,(_V_DM_LEN)
 LD A,SLDM_DEF_KIND_EMM
 LD DE,0
 SLDM SLDM_INSTALL_SERVICE
 LD (_V_DM_STATUS),HL
 POP IX
 #END
 IF (DM_STATUS!=0) { SLERR_API_DIAG(2,"drvman",DM_STATUS);RETURN DM_STATUS; }
 PRINT("EMM configured",/);RETURN 0;
}
