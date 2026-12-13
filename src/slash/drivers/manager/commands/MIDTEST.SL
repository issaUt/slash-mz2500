#include "slash/APP.LIB"
#include "SLASH_DRVMGR.LIB"

// slash用：このコマンドが使う管理部の検査・一覧関数を追加する。
#include "SLASH_DRVMGR_DIAGNOSTICS.LIB"

#include "SLASH_MIDI.LIB"
MAIN()
{
 DM_KIND=1;
 IF (MIDI_FIND()!=0) { PRINT("MIDI provider unavailable",/);RETURN DM_STATUS; }

 DM_IN[0]=34;
 DM_IN[1]=0;
 DM_IN[2]=0;
 DM_IN[3]=0;
 DM_IN[4]=0;
 DM_IN[5]=0;
 DM_IN[6]=0;
 DM_IN[7]=0;
 DM_IN[8]=0;

 DM_STATUS=DM_TEST(9);
 IF (DM_STATUS==$9104) { DM_STATUS=0; }
 IF (DM_STATUS!=0) { SLERR_API_DIAG(2,"midtest",DM_STATUS);RETURN DM_STATUS; }
 PRINT("MIDI status OK; flags=",HEX2$(DM_OUT[14]),/);RETURN 0;
}
