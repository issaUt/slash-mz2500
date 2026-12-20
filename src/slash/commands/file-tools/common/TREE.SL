#include "SLASH_FILE_COMMAND.LIB"
#include "SLASH_COMMON_DIRECTORY.LIB"
VAR BYTE TREE_PATH[63];
VAR WORD TREE_COUNT;
TREE_WALK(DEPTH)
{ VAR WORD I,J,N,L,ERR,DIR; VAR BYTE P[];
 IF (DEPTH>=8) { PRINT("depth limit: ",MSX$(TREE_PATH),/); RETURN 1; }
 ERR=SLDIR_READ(TREE_PATH);
 IF (ERR!=0) { SLERR_DIAG(1,"tree",ERR); RETURN ERR; }
 L=0; WHILE TREE_PATH[L]!=0 { L=L+1; }
 FOR I=0 TO 63 {
  IF (TREE_BREAK()) { PRINT("tree: interrupted",/); RETURN 1; }
  P=$A000+I*32;
  IF ((P[0]!=0) AND ((P[0] AND $80)==0)) {
   N=0; WHILE ((N<17) AND (P[N+1]!=0) AND (P[N+1]!=13)) { N=N+1; }
   IF ((N!=0) AND ((P[1]!=$2E) OR (N>2) OR ((N==2) AND (P[2]!=$2E)))) {
    DIR=P[0]==15;
    IF ((L+N+DIR)>63) { PRINT("path too long",/); RETURN 1; }
    FOR J=0 TO N-1 { TREE_PATH[L+J]=P[J+1]; }
    TREE_PATH[L+N]=0;
    PRINT(MSX$(TREE_PATH));
    IF (DIR) { PRINT("/"); }
    PRINT(/); TREE_COUNT=TREE_COUNT+1;
    IF (DIR) {
     TREE_PATH[L+N]=$2F; TREE_PATH[L+N+1]=0;
     ERR=TREE_WALK(DEPTH+1);
     TREE_PATH[L]=0;
     IF (ERR!=0) { RETURN ERR; }
     // Child DIR reused FILE_ENTRIES: reload parent before next index.
     ERR=SLDIR_READ(TREE_PATH);
     IF (ERR!=0) { SLERR_DIAG(1,"tree",ERR);RETURN ERR; }
    }
    TREE_PATH[L]=0;
   }
  }
 }
 RETURN 0;
}
MAIN()
{ VAR WORD E; VAR BYTE S[];
 

 IF (ARGC>2) { PRINT("usage: tree [path]",/); RETURN 2; }
 S="./"; IF (ARGC==2) { S=ARGV[1]; } E=0;
 WHILE S[E]!=0 {
  IF (E>=63) { PRINT("tree: path too long",/); RETURN 2; }
  TREE_PATH[E]=S[E]; E=E+1;
 }
 IF (E==0) { TREE_PATH[0]=$2E; E=1; }
 IF ((TREE_PATH[E-1]!=$2F) AND (TREE_PATH[E-1]!=$3A)) {
  IF (E>=63) { PRINT("tree: path too long",/); RETURN 2; }
  TREE_PATH[E]=$2F; E=E+1;
 }
 TREE_PATH[E]=0;
 E=TREE_VALIDATE();IF (E!=0) { PRINT("tree: IOCS directory path required",/);RETURN 2; }
 E=TREE_WALK(0);
 PRINT("entries=",TREE_COUNT," status=",HEX2$(E),/);
 RETURN E;
}

TREE_BREAK()
{
    #ASM
    PUSH IX
    PUSH IY
    RST 18H
    DB 0EH
    JR Z,TREE_BREAK_FOUND
    LD A,4
    RST 18H
    DB 0DH
    JR Z,TREE_NO_BREAK
    BIT 7,C
    JR Z,TREE_NO_BREAK
    LD A,B
    CP 93H
    JR Z,TREE_BREAK_FOUND
TREE_NO_BREAK:
    LD HL,0
    JR TREE_BREAK_DONE
TREE_BREAK_FOUND:
    LD HL,1
TREE_BREAK_DONE:
    LD (_HL),HL
    POP IY
    POP IX
    #END
    RETURN ^HL;
}


VAR BYTE TREE_NORMAL[127];
TREE_VALIDATE()
{
 #ASM
 PUSH IX
 PUSH IY
 LD HL,_V_TREE_PATH
 LD DE,_V_TREE_NORMAL
 LD BC,128
 RST $38
 DB SLFS_PATH
 JR C,TV_DONE
 OR A
 JR NZ,TV_BAD
 LD A,B
 AND 2
 JR NZ,TV_BAD
 LD HL,0
 JR TV_DONE
TV_BAD:
 LD HL,$9A03
TV_DONE:
 LD (_HL),HL
 POP IY
 POP IX
 #END
 RETURN ^HL;
}
