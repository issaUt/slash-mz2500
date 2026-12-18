#INCLUDE "../../lib/STDIO.SL"
#INCLUDE "../../lib/ARGS.SL"
MAIN()
{ VAR I; VAR BYTE P[];
 IF (INIT_ARGS()==0) { STDERR_ON(); PRINT("bad arguments",/); STDERR_OFF(); RETURN(1); }
 PRINT("original SLANG stdout",/);
 FOR I=1 TO ARGC-1 { P=ARGV[I]; PRINT(MSX$(P),/); }
 STDERR_ON(); PRINT("original diagnostic",/); STDERR_OFF();
}
