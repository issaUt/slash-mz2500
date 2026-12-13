#include "slash/APP.LIB"
#include "SLASH_DRVMGR.LIB"
#include "SLASH_EMM.LIB"
MAIN()
VAR WORD R;
VAR BYTE P[];
{
 IF (ARGC!=2) { PRINT("usage: emreset 0|1|2 (main|extra|all)",/);RETURN 2; }
 P=ARGV[1];IF ((P[0]<48) OR (P[0]>50) OR (P[1]!=0)) { RETURN 2; } R=P[0]-48;
 IF (ER_FIND()!=0) { RETURN ER_STATUS; }
 ER_IN[0]=3;ER_IN[1]=R;ER_CALL(2);
 IF (ER_STATUS!=0) { PRINT("emreset: error ",HEX4$(ER_STATUS),/);RETURN ER_STATUS; }
 PRINT("EMM leases invalidated; data unchanged",/);RETURN 0;
}
