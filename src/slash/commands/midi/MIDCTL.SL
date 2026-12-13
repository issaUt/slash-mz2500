#include "slash/APP.LIB"
// MIDIサービス設定・診断。常駐ドライバ登録は行わない。
#include "DEVICE_LIST.LIB"
CTL_EQ(BYTE L[],BYTE R[]) VAR WORD I;
{ I=0;WHILE L[I]==R[I] { IF (L[I]==0) { RETURN 1; } I=I+1; } RETURN 0; }
MAIN()
{
 IF (ARGC==1) { RETURN DEVICE_MIDI_STATUS(); }
 IF (ARGC==2) {
  IF (CTL_EQ(ARGV[1],"-l")!=0) { RETURN DEVICE_MIDI_LIST(); }
  IF (CTL_EQ(ARGV[1],"--test")!=0) { RETURN DEVICE_MIDI_TEST(); }
  IF (CTL_EQ(ARGV[1],"--status")!=0) { RETURN DEVICE_MIDI_STATUS(); }
  IF (CTL_EQ(ARGV[1],"--reconnect")!=0) { RETURN DEVICE_MIDI_RECONNECT(); }
  IF (CTL_EQ(ARGV[1],"-h")!=0) {
   PRINT("midctl [-l|--status|--test|--reconnect]",/);
   PRINT("midctl [-p:N] [-d:MS] [--outlog|--nolog]",/);
   PRINT("Port/delay: stop playback before changing",/);RETURN 0;
  }
 }
 RETURN DEVICE_MIDI_OPTIONS();
}
