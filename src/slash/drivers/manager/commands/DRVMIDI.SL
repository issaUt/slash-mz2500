#include "slash/APP.LIB"
#include "SLASH_DRVMGR.LIB"
DM_ADD()
{
 #ASM
 PUSH IX
 LD HL,DM_MODULE
 LD DE,DM_MODULE_END-DM_MODULE
 LD A,1
 SLDM SLDM_INSTALL
 LD (_V_DM_STATUS),HL
 LD (_V_DM_SLOT),A
 PUSH IX
 POP DE
 LD (_V_DM_GEN),DE
 POP IX
 #END
 RETURN DM_STATUS;
}

// slash用：登録・解放は共通診断のみを参照し、midctlの一覧・設定を取り込まない。
#include "DEVICE_REPORT.LIB"
DRV_INSTALL()
{
 DM_KIND=1;
 IF (DM_FIND()==0) { PRINT("already registered",/);RETURN 2; }
 IF (DM_STATUS!=$9204) { SLERR_API_DIAG(2,"drvmidi",DM_STATUS);RETURN DM_STATUS; }
 DCL_STATUS=SLC_CONNECT();IF (DCL_STATUS!=0) { RETURN DCL_REPORT(); }
 DM_STATUS=DM_ADD();
 IF (DM_STATUS!=0) { DCL_RESULT=DM_STATUS;DCL_CLEANUP=SLC_TEMP_END();SLERR_API_DIAG(2,"drvmidi",DCL_RESULT);RETURN DCL_RESULT; }
 SLC_KEEP();
 PRINT("MIDI registered: slot ",DM_SLOT," generation ",DM_GEN,/);RETURN 0;
}

DRV_REMOVE()
{
 DM_KIND=1;DM_STATUS=DM_REMOVE();
 IF (DM_STATUS!=0) { SLERR_API_DIAG(2,"drvmidi",DM_STATUS);RETURN DM_STATUS; }
 PRINT("MIDI released",/);DCL_STATUS=SLC_DISCONNECT();IF (DCL_STATUS!=0) { RETURN DCL_REPORT(); }RETURN 0;
}

DRV_EQ(BYTE L[],BYTE R[]) VAR WORD I; { I=0;WHILE L[I]==R[I] { IF (L[I]==0) { RETURN 1; } I=I+1; } RETURN 0; }
MAIN()
{
 IF (ARGC==1) { RETURN DRV_INSTALL(); }
 IF (ARGC==2) {
  IF (DRV_EQ(ARGV[1],"-r")!=0) { RETURN DRV_REMOVE(); }
  IF (DRV_EQ(ARGV[1],"-h")!=0) { PRINT("drvmidi [-r]; settings/diagnostics: midctl -h",/);RETURN 0; }
 }
 PRINT("usage: drvmidi [-r]; midctl -h for settings",/);RETURN 2;
}

#ASM
DM_MODULE:
 INCLUDE "midi-transport.drv",B ; @data
DM_MODULE_END:
#END
