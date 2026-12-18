#INCLUDE "../../lib/FILEIO.SL"
ARRAY BYTE RW_BUFFER[255];
MAIN()
{ VAR E,N,I,C; VAR BYTE S[];
 IOCS_IO_INIT($4000);
 E=IOCS_OPEN_WRITE("RWTEST.TXT");
 PRINT("create=",HEX2$(E),/);
 IF (E==0) {
  // Construct raw CR text explicitly; no implicit line-ending conversion.
  S="SLANG FILE IO"; N=0;
  WHILE S[N]!=0 { RW_BUFFER[N]=S[N]; N=N+1; }
  RW_BUFFER[N]=13; N=N+1;
  E=IOCS_WRITE(RW_BUFFER,N); C=IOCS_IO_COUNT;
  IF (E!=0) { IOCS_ABORT(); PRINT("write error=",HEX2$(E),/); RETURN(E); }
  E=IOCS_CLOSE(); PRINT("written=",C," close=",HEX2$(E),/);
  IF (E!=0) { RETURN(E); }
 } ELSE { IF (E!=$F4) { RETURN(E); } PRINT("existing file preserved",/); }
 E=IOCS_OPEN_READ("RWTEST.TXT");
 IF (E!=0) { PRINT("open error=",HEX2$(E),/); RETURN(E); }
 N=0;
 WHILE IOCS_IO_EOF==0 {
  E=IOCS_READ(RW_BUFFER,256);
  IF (E!=0) { IOCS_ABORT(); PRINT("read error=",HEX2$(E),/); RETURN(E); }
  C=IOCS_IO_COUNT;
  IF (C!=0) { FOR I=0 TO C-1 { PRINT(STR$(RW_BUFFER[I],1)); } }
  N=N+C;
 }
 E=IOCS_CLOSE(); PRINT("read=",N," close=",HEX2$(E),/);
 RETURN(E);
}
