// slash用：16KBを越えた位置のコードから、引数と標準出力を使用する。
WORK $9C00
#include "SLASH_COMMAND.LIB"

MAIN()
VAR BYTE ARG[];
{
 #ASM
 JP LARGE_TAIL
 DS 16384,0
LARGE_TAIL:
 #END
 IF (ARGC!=2) { RETURN 2; }
 ARG=ARGV[1];
 IF ((ARG[0]!=120) OR (ARG[1]!=0)) { RETURN 3; }
 PRINT("LARGE APP PASS",/);
 RETURN 0;
}
