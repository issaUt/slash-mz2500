// Shared path resolution; guarded IOCS leaf operations are retained.
VAR BYTE CD_CONTEXT[255],BYTE CD_FULL[127];
VAR WORD HM_STATUS;
#include "SLASH_COMMON_PATH.LIB"
#include "SLASH_COMMON_HOST_DIRECTORY.LIB"
#include "DIRECTORY_IOCS.LIB"
VAR BYTE CD_NORMAL[127];
VAR BYTE CD_CWD[255];
VAR WORD CD_POS,CD_AT,CD_LEN,CD_END,CD_HERE;

// HOS: の明示指定と共有内での相対指定を、FILE のルート相対名に揃える。
CD_HOS(BYTE P[])
{
 RETURN (((P[0] OR 32)==104) AND ((P[1] OR 32)==111) AND ((P[2] OR 32)==115) AND (P[3]==58));
}

// 共通パーサーは末尾の「/.」を取り除くため、元の引数でも確認する。
CD_LAST_DOT(BYTE P[])
{
 CD_POS=0;
 WHILE P[CD_POS]!=0 { CD_POS=CD_POS+1; }
 IF (CD_POS<2) { RETURN 0; }
 RETURN ((P[CD_POS-1]==46) AND (P[CD_POS-2]==47));
}

CD_ROUTE()
{
 #ASM
 PUSH IX
 PUSH IY
 RST 18H
 DB 2AH
 EX DE,HL
 LD DE,_V_CD_CWD
 LD C,B
 LD B,0
 LD A,C
 OR A
 JR Z,CD_PWD_END
 LDIR
CD_PWD_END:
 XOR A
 LD (DE),A
 POP IY
 POP IX
 #END
 CD_HERE=CD_HOS(CD_CWD);
 CD_AT=0; CD_LEN=0;
 IF (SLCP_BACKEND==0) {
  IF (CD_HOS(CD_NORMAL)) { CD_AT=4; }
  ELSE {
   IF (CD_HERE==0) { RETURN 0; }
   // 他の装置を明示したときは従来のIOCS経路を使う。
   CD_POS=0;
   WHILE CD_NORMAL[CD_POS]!=0 {
    IF (CD_NORMAL[CD_POS]==58) { RETURN 0; }
    CD_POS=CD_POS+1;
   }
   IF (CD_NORMAL[0]!=47) {
    WHILE CD_CWD[4+CD_LEN]!=0 {
     IF (CD_LEN>=114) { RETURN 2; }
     CD_FULL[5+CD_LEN]=CD_CWD[4+CD_LEN]; CD_LEN=CD_LEN+1;
    }
    IF (CD_LEN!=0) { IF (CD_FULL[4+CD_LEN]==47) { CD_LEN=CD_LEN-1; } }
   }
  }
 }
 IF (CD_LAST_DOT(ARGV[1])) { RETURN 2; }
 // 末尾の . と .. は正規化する前に拒否する。
 CD_END=0; WHILE CD_NORMAL[CD_END]!=0 { CD_END=CD_END+1; }
 WHILE CD_END>CD_AT {
  IF (CD_NORMAL[CD_END-1]!=47) { EXIT; }
  CD_END=CD_END-1;
 }
 IF (CD_END==CD_AT) { RETURN 2; }
 WHILE CD_AT<CD_END {
  IF (CD_NORMAL[CD_AT]==47) { CD_AT=CD_AT+1; }
  ELSE {
   CD_POS=CD_AT;
   WHILE (CD_AT<CD_END) AND (CD_NORMAL[CD_AT]!=47) {
    IF ((CD_NORMAL[CD_AT]==58) OR (CD_NORMAL[CD_AT]==92)) { RETURN 2; }
    CD_AT=CD_AT+1;
   }
   DIR_N=CD_AT-CD_POS;
   IF ((DIR_N==1) AND (CD_NORMAL[CD_POS]==46)) {
    IF (CD_AT==CD_END) { RETURN 2; }
   } ELSE IF ((DIR_N==2) AND (CD_NORMAL[CD_POS]==46) AND (CD_NORMAL[CD_POS+1]==46)) {
    IF ((CD_AT==CD_END) OR (CD_LEN==0)) { RETURN 2; }
    WHILE CD_LEN!=0 {
     CD_LEN=CD_LEN-1;
     IF (CD_FULL[5+CD_LEN]==47) { EXIT; }
    }
   } ELSE {
    IF (CD_LEN!=0) { CD_FULL[5+CD_LEN]=47; CD_LEN=CD_LEN+1; }
    IF (CD_LEN+DIR_N>114) { RETURN 2; }
    WHILE CD_POS<CD_AT {
     CD_FULL[5+CD_LEN]=CD_NORMAL[CD_POS]; CD_LEN=CD_LEN+1; CD_POS=CD_POS+1;
    }
   }
  }
 }
 IF (CD_LEN==0) { RETURN 2; }
 CD_FULL[5+CD_LEN]=0;
 IF ((DIR_REMOVE!=0) AND (CD_HERE!=0)) {
  CD_POS=0;
  WHILE CD_POS<CD_LEN {
   IF (CD_CWD[4+CD_POS]==0) { EXIT; }
   IF ((CD_FULL[5+CD_POS] OR 32)!=(CD_CWD[4+CD_POS] OR 32)) { EXIT; }
   CD_POS=CD_POS+1;
  }
  IF (CD_POS==CD_LEN) {
   IF ((CD_CWD[4+CD_POS]==0) OR (CD_CWD[4+CD_POS]==47)) { RETURN 3; }
  }
 }
 RETURN 1;
}

MAIN()
{
 DIR_REMOVE=CD_REMOVE();
 IF (ARGC!=2) { DIR_USAGE();RETURN 2; }
 HM_STATUS=SLCP_RESOLVE(ARGV[1],CD_NORMAL,128,0);
 IF (HM_STATUS!=0) { PRINT("directory: invalid path ",HEX4$(HM_STATUS),/);RETURN 2; }
 IF (SLCP_BACKEND>1) { PRINT("directory: device unavailable",/);RETURN 2; }
 HM_STATUS=CD_ROUTE();
 IF (HM_STATUS==0) { RETURN DIR_MAIN(); }
 IF (HM_STATUS==3) { PRINT("rmdir: current directory refused",/);RETURN 1; }
 IF (HM_STATUS!=1) { PRINT("directory: invalid path",/);RETURN 2; }
 CD_FULL[0]=72;CD_FULL[1]=79;CD_FULL[2]=83;CD_FULL[3]=84;CD_FULL[4]=58;
 HM_STATUS=SLHD_CHANGE(CD_CONTEXT,CD_FULL,DIR_REMOVE);
 IF ((HM_STATUS==$9604) OR (HM_STATUS==$9605) OR (HM_STATUS==$9606)) { PRINT("directory: FILE result unknown; use diagnostics before retry",/); }
 IF (HM_STATUS!=0) { IF (DIR_REMOVE==0) { SLERR_DIAG(1,"mkdir",HM_STATUS); } ELSE { SLERR_DIAG(1,"rmdir",HM_STATUS); }RETURN 1; }

 IF (DIR_REMOVE==0) { PRINT("mkdir: created",/); }ELSE { PRINT("rmdir: removed",/); }RETURN 0;
}
