#INCLUDE "../slang/lib/GRAPH.SL"
VAR RH,KEYVAL,MX,MY,BL,BR,FAIL;
VAR OLDL,OLDR,MODE,SX,SY,INK,TX,TY,OX,OY,PREV,LX,LY,GHOST;
// Save IX/IY, OR A, RST 18h MOUSE, return carry as A.
ARRAY BYTE MDRV[14]={$DD,$E5,$FD,$E5,$B7,$DF,$7A,$3E,0,$17,$FD,$E1,$DD,$E1,$C9};
PROBE(N,V)
{
 ^HL=320; ^BC=0; ^DE=V; ^A=N;
 CALL(MDRV); RH=^HL; RETURN(^A);
}
READY(N)
{ VAR P; P=$300+3*N;
 IF ((MEMW[P]==$3B) OR (MEMW[P]==0)) {PRINT("Missing IOCS ",N,/); RETURN(0);}
 RETURN(1);
}
RADIUS()
{
 VAR DX,DY,R,I,S;
 IF (MX>SX) {DX=MX-SX;} ELSE {DX=SX-MX;}
 IF (MY>SY) {DY=MY-SY;} ELSE {DY=SY-MY;}
 // S = DX^2 + I^2 - R^2. No 16-bit square overflow.
 R=DX;S=0;I=0;
 WHILE I<DY {
  I=I+1;S=S+I+I-1;
  IF (S>=R+R+1) {S=S-R-R-1;R=R+1;}
 }
 IF (R>SX) {R=SX;}
 IF (R>639-SX) {R=639-SX;}
 IF (R>SY-48) {R=SY-48;}
 IF (R>399-SY) {R=399-SY;}
 RETURN(R);
}
MARK(C,B)
{ VAR X;
 X=C*40;
 RETURN(IOCS_BOX(X+1,17,X+38,45,B,0));
}
TOOLS()
{ VAR I,X;
 LOCATE(0,0);
 PRINT("MDRAW   L: LINE x2    R: CIRCLE drag    SPACE: cancel    L+R: clear    Q: quit");
 FOR I=0 TO 15 DO {
  X=I*40;
  IF (IOCS_BOX(X+4,20,X+35,42,I,2)!=0) {RETURN(1);}
  IF (MARK(I,8)!=0) {RETURN(1);}
 } NEXT;
 RETURN(MARK(INK,15));
}
RUBBER()
{ G_LINEBUF(SX,SY,LX,LY,$84,0);RETURN(IOCS_GRAPH_CALL(6,0)); }
DRAWSTEP()
{ VAR C,R;
 KEYVAL=INKEY(2);
 IF ((KEYVAL==27) OR (KEYVAL==$93) OR (KEYVAL==81) OR (KEYVAL==113)) {RETURN(2);}
 IF (KEYVAL==32) {MODE=0;}
 IF (PROBE($80,0)!=0) {RETURN(1);} MX=RH;
 IF (PROBE($81,0)!=0) {RETURN(1);} MY=RH;
 IF (PROBE($82,0)!=0) {RETURN(1);} BL=RH;
 IF (PROBE($82,1)!=0) {RETURN(1);} BR=RH;
 IF (MX>639) {MX=639;} IF (MY>399) {MY=399;}
 // Restore the last XOR stroke before changing the canvas or origin.
 IF (LY!=0) {
  IF ((MX!=LX) OR (MY!=LY) OR (MODE!=1) OR (BL!=OLDL) OR (BR!=OLDR)) {
   IF (RUBBER()!=0) {RETURN(1);}
   LY=0;
  }
 }
 IF ((BL!=0) AND (BR!=0) AND (MODE!=3)) {

  MODE=3;
  IF (IOCS_BOX(0,48,639,399,0,2)!=0) {RETURN(1);}
 }
 IF (MODE==3) {
  IF ((BL==0) AND (BR==0)) {MODE=0;}
 } ELSE IF (MODE==2) {
  IF (BR==0) {
   MODE=0;
   IF (MY>=48) {
    R=RADIUS();
    IF (R>0) {IF (IOCS_CIRCLE(SX,SY,R,INK)!=0) {RETURN(1);}}
   }
  }
 } ELSE {
  IF ((BR!=0) AND (OLDR==0) AND (MY>=48)) {SX=MX;SY=MY;MODE=2;}
  ELSE IF ((BL!=0) AND (OLDL==0) AND (BR==0)) {
   IF (MY<48) {
    IF ((MY>=17) AND (MY<=45)) {
     C=MX/40;
     IF (MARK(INK,8)!=0) {RETURN(1);}
     INK=C;IF (MARK(INK,15)!=0) {RETURN(1);}
    }
   } ELSE IF (MODE==0) {SX=MX;SY=MY;MODE=1;}
   ELSE {
    IF (IOCS_LINE(SX,SY,MX,MY,INK)!=0) {RETURN(1);}
    MODE=0;
   }
  }
 }
 IF ((MODE==1) AND GHOST AND (LY==0) AND (MY>=48)) {
  LX=MX;LY=MY;
  IF (RUBBER()!=0) {RETURN(1);}
 }
 OLDL=BL;OLDR=BR;

 TX=MX/8;TY=MY/16;
 IF ((TX==79) AND (TY==24)) {TX=78;}
 IF (TY==0) {TY=1;}
 IF ((TX!=OX) OR (TY!=OY) OR (PREV!=MODE)) {
  IF (OX<80) {LOCATE(OX,OY);PRINT(STR$(32,1));}
  LOCATE(TX,TY);
  IF (MODE==0) {PRINT(STR$(43,1));}
  IF (MODE==1) {PRINT(STR$(88,1));}
  IF (MODE==2) {PRINT(STR$(79,1));}
  OX=TX;OY=TY;PREV=MODE;
 }
 RETURN(0);
}
MAIN()
{
 IF ((READY($7A)==0) OR (READY($51)==0) OR (READY($45)==0) OR (READY($49)==0) OR (READY($4B)==0) OR (READY($4D)==0)) {RETURN(1);}
 IF (IOCS_GINIT(640,400,16)!=0) {RETURN(1);}
 IF (IOCS_CLS(0)!=0) {RETURN(1);}
 PRINT(STR$(12,1));INK=15;MODE=0;OLDL=0;OLDR=0;OX=80;OY=0;PREV=0;
 LY=0;GHOST=(MEM[$3DB]==$90) AND (MEM[$3DC]==$5A) AND (MEM[$3DD]==2);
 IF (TOOLS()!=0) {IOCS_CLS(0);RETURN(1);}
 IF (PROBE(0,0)!=0) {IOCS_CLS(0);RETURN(1);}
 FAIL=PROBE(1,200);
 WHILE FAIL==0 {FAIL=DRAWSTEP();}
 IF (PROBE(7,0)!=0) {FAIL=1;}
 IF (IOCS_CLS(0)!=0) {FAIL=1;}
 PRINT(STR$(12,1));
 IF (FAIL==2) {RETURN(0);}
 PRINT("MDRAW: IOCS error",/);RETURN(1);
}
