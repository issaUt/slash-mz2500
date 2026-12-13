// slash A4 packet at 2F00h; pointers remain valid until application return.
VAR ARGC=0;
ARRAY ARGV[8];
INIT_ARGS()
{ VAR I,N,P,LAST,LIMIT; VAR BYTE H[],BYTE S[];
 ARGC=0; FOR I=0 TO 8 { ARGV[I]=0; }
 H=$2F00;
 IF ((H[0]!=$41) OR (H[1]!=$34)) { RETURN(0); }
 N=H[2]; IF ((N<1) OR (N>8) OR (H[3]>128)) { RETURN(0); }
 LAST=$2F20; LIMIT=LAST+H[3];
 FOR I=0 TO N-1 {
  P=H[4+I*2]+H[5+I*2]*256;
  IF ((P!=LAST) OR (P>=LIMIT)) { RETURN(0); }
  S=P;
  WHILE LAST<LIMIT { IF (S[LAST-P]==0) { EXIT; } LAST=LAST+1; }
  IF (LAST>=LIMIT) { RETURN(0); }
  ARGV[I]=P; LAST=LAST+1;
 }
 IF (LAST!=LIMIT) { RETURN(0); }
 ARGC=N;
 IF ((H[20]==$53) AND (H[21]==1)) { IF (N<3) { ARGC=0; RETURN(0); } ARGC=N-2; }
 RETURN(1);
}
