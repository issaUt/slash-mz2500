#include "slash/APP.LIB"
#include "SLASH_DRVMGR.LIB"
#include "SLASH_EMM.LIB"
VAR WORD T;
MAIN()
VAR WORD I,N;
{
 IF (ER_FIND()!=0) { PRINT("emstat: error ",HEX4$(ER_STATUS),/);RETURN ER_STATUS; }
 ER_IN[0]=0;IF (ER_CALL(1)!=0) { RETURN ER_STATUS; }
 PRINT("EMM declared:",ER_OUT[1]*64," KiB; active:",ER_OUT[2],/);

 #ASM
 LD A,I
 PUSH AF
 DI
 IN A,($B4)
 PUSH AF
 LD A,5
 OUT ($B4),A
 IN A,($B5)
 PUSH AF
 LD A,5
 OUT ($B4),A
 LD A,6
 OUT ($B5),A
 LD HL,($A008)
 LD DE,$4D45
 OR A
 SBC HL,DE
 JR NZ,ESTREADFAIL
 LD HL,($A00A)
 LD DE,$3144
 OR A
 SBC HL,DE
 JR NZ,ESTREADFAIL
 LD A,($A00C)
 JR ESTREADOK
ESTREADFAIL:
 XOR A
ESTREADOK:
 LD L,A
 LD H,0
 LD (_V_T),HL
 POP AF
 LD B,A
 LD A,5
 OUT ($B4),A
 LD A,B
 OUT ($B5),A
 POP AF
 OUT ($B4),A
 POP AF
 JP PO,ESTREADEND
 EI
ESTREADEND:
 #END
 PRINT("disk: ",T*64," KiB",/);
 IF (T==16) { PRINT("all regions reserved for disk",/);RETURN 0; }
 FOR I=1 TO 1 {
  N=8+I*8;T=ER_OUT[N+2]+ER_OUT[N+3]*256;
  PRINT("region ",I,": ");
  IF ((I!=0) AND (ER_OUT[1]!=16)) { PRINT("unavailable",/);CONTINUE; }
  IF (ER_OUT[N]!=0) { PRINT("owner ",ER_OUT[N+1]," token ",T,/); } ELSE { PRINT("free",/); }
 }
 RETURN 0;
}
