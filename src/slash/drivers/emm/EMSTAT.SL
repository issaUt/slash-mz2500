#include "slash/APP.LIB"
#include "SLASH_DRVMGR.LIB"
#include "SLASH_EMM.LIB"
MAIN()
VAR WORD I,N,T;
{
 IF (ER_FIND()!=0) { PRINT("emstat: error ",HEX4$(ER_STATUS),/);RETURN ER_STATUS; }
 ER_IN[0]=0;IF (ER_CALL(1)!=0) { RETURN ER_STATUS; }
 PRINT("EMM declared:",ER_OUT[1]*64," KiB; active:",ER_OUT[2],/);
 FOR I=0 TO 2 {
  N=8+I*8;T=ER_OUT[N+2]+ER_OUT[N+3]*256;
  PRINT("region ",I,": ");
  IF ((I!=0) AND (ER_OUT[1]!=16)) { PRINT("unavailable",/);CONTINUE; }
  IF (ER_OUT[N]!=0) { PRINT("owner ",ER_OUT[N+1]," token ",T,/); } ELSE { PRINT("free",/); }
 }
 RETURN 0;
}
