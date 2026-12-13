// Shared path resolution; guarded IOCS leaf operations are retained.
VAR BYTE CD_CONTEXT[255],BYTE CD_FULL[127];
VAR WORD HM_STATUS;
#include "SLASH_COMMON_PATH.LIB"
#include "SLASH_COMMON_HOST_DIRECTORY.LIB"
#include "COMMON_DIR_IOCS.LIB"
VAR BYTE CD_NORMAL[127];
MAIN()
{
 DIR_REMOVE=CD_REMOVE();
 IF (ARGC!=2) { DIR_USAGE();RETURN 2; }
 HM_STATUS=SLCP_RESOLVE(ARGV[1],CD_NORMAL,128,0);
 IF (HM_STATUS!=0) { PRINT("directory: invalid path ",HEX4$(HM_STATUS),/);RETURN 2; }
 IF (SLCP_BACKEND==0) { RETURN DIR_MAIN(); }
 IF (SLCP_BACKEND!=1) { PRINT("directory: device unavailable",/);RETURN 2; }
 DIR_N=0;WHILE CD_NORMAL[DIR_N]!=0 { DIR_N=DIR_N+1; }
 WHILE DIR_N!=0 { IF (CD_NORMAL[DIR_N-1]!=47) { EXIT; }DIR_N=DIR_N-1; }
 CD_NORMAL[DIR_N]=0;
 DIR_LEAF=0;DIR_I=0;WHILE DIR_I<DIR_N { IF (CD_NORMAL[DIR_I]==47) { DIR_LEAF=DIR_I+1; }DIR_I=DIR_I+1; }
 IF ((DIR_N==0) OR ((DIR_N-DIR_LEAF==1) AND (CD_NORMAL[DIR_LEAF]==46)) OR ((DIR_N-DIR_LEAF==2) AND (CD_NORMAL[DIR_LEAF]==46) AND (CD_NORMAL[DIR_LEAF+1]==46))) { PRINT("directory: root, dot and dot-dot refused",/);RETURN 2; }
 IF (DIR_N>114) { PRINT("directory: path too long",/);RETURN 2; }
 CD_FULL[0]=72;CD_FULL[1]=79;CD_FULL[2]=83;CD_FULL[3]=84;CD_FULL[4]=58;
 FOR DIR_I=0 TO DIR_N-1 { CD_FULL[DIR_I+5]=CD_NORMAL[DIR_I]; }CD_FULL[DIR_N+5]=0;
 HM_STATUS=SLHD_CHANGE(CD_CONTEXT,CD_FULL,DIR_REMOVE);
 IF ((HM_STATUS==$9604) OR (HM_STATUS==$9605) OR (HM_STATUS==$9606) OR (HM_STATUS==$9204)) { PRINT("directory: FILE result unknown; use diagnostics before retry",/); }
 IF (HM_STATUS!=0) {
  IF (HM_STATUS==$970C) { PRINT("directory: already exists",/); }
  ELSE IF (HM_STATUS==$9715) { PRINT("directory: not empty",/); }
  ELSE IF (HM_STATUS==$9705) { PRINT("directory: parent not found",/); }
  ELSE { PRINT("directory: error ",HEX4$(HM_STATUS),/); }RETURN 1;
 }
 IF (DIR_REMOVE==0) { PRINT("mkdir: created",/); }ELSE { PRINT("rmdir: removed",/); }RETURN 0;
}
