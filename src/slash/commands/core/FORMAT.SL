#include "slash/APP.LIB"
VAR BYTE FM_ARG[], BYTE FM_DEVICE[5], BYTE FM_REPLY[8], BYTE FM_BUFFER[256], BYTE FM_VERIFY[256];
VAR WORD FM_EMM,FM_RESULT,FM_ERROR,FM_YES,FM_N,FM_RAWERR,FM_RECORD,FM_ACTION,FM_BLOCKS,FM_I,FM_J,FM_TARGET;
MAIN()
{
 IF (ARGC==1) { FM_HELP();RETURN 0; }
 IF ((ARGC<2) OR (ARGC>3)) { FM_HELP();RETURN 2; }
 FM_ARG=ARGV[1];
 FM_EMM=((FM_ARG[0]==69) OR (FM_ARG[0]==101)) AND ((FM_ARG[1]==77) OR (FM_ARG[1]==109)) AND ((FM_ARG[2]==77) OR (FM_ARG[2]==109)) AND (FM_ARG[3]==58) AND (FM_ARG[4]==0);
 IF (FM_EMM!=0) { FM_DEVICE[0]=69;FM_DEVICE[1]=77;FM_DEVICE[2]=77; }
 ELSE {
  IF (((FM_ARG[0]!=70) AND (FM_ARG[0]!=102)) OR ((FM_ARG[1]!=68) AND (FM_ARG[1]!=100)) OR (FM_ARG[2]<49) OR (FM_ARG[2]>52) OR (FM_ARG[3]!=58) OR (FM_ARG[4]!=0)) { FM_HELP();RETURN 2; }
  FM_DEVICE[0]=70;FM_DEVICE[1]=68;FM_DEVICE[2]=FM_ARG[2];
 }
 FM_DEVICE[3]=58;FM_DEVICE[4]=0;FM_YES=0;
 IF (ARGC==3) { FM_ARG=ARGV[2];IF ((FM_ARG[0]!=45) OR (FM_ARG[1]!=121) OR (FM_ARG[2]!=0)) { FM_HELP();RETURN 2; }FM_YES=1; }
 #ASM
 LD HL,($FE04)
 LD (_HL),HL
 #END
 IF ((^HL<$1000) OR (^HL>=$4000)) { SLERR_DIAG(12,"format",3);RETURN 1; }
 IF (FM_EMM!=0) { RETURN FM_FORMAT_EMM(); }
 FM_RECORD=0;FM_ACTION=0;IF (FM_IO()!=0) { FM_REPORT();RETURN 1; }
 // Only standard 16x256, double-sided 40/80 cylinder media are supported.
 FM_BLOCKS=1280;FM_RECORD=2559;
 IF (FM_IO()!=0) {
  FM_RECORD=1279;
  IF (FM_IO()!=0) { FM_REPORT();RETURN 1; }
  FM_RECORD=1280;IF (FM_IO()==0) { SLERR_DIAG(12,"format",7);RETURN 1; }
  // Missing records are expected beyond a 2D disk. Other failures are not.
  IF (FM_ERROR!=$36) { FM_REPORT();RETURN 1; }
  FM_BLOCKS=640;
 }
 PRINT("format: FD");FM_CHAR(FM_DEVICE[2]);PRINT(": ");
 IF (FM_BLOCKS==1280) { PRINT("2DD 640 KiB",/); } ELSE { PRINT("2D 320 KiB",/); }
 PRINT("All files on this floppy will be lost.",/);
 IF (FM_CONFIRM()==0) { RETURN 0; }
 // Recheck both geometry endpoints after the confirmation before any write.
 FM_RECORD=0;IF (FM_IO()!=0) { FM_REPORT();RETURN 1; }
 FM_RECORD=FM_BLOCKS*2-1;IF (FM_IO()!=0) { FM_REPORT();RETURN 1; }
 IF (FM_BLOCKS==640) { FM_RECORD=1280;FM_IO();IF (FM_ERROR!=$36) { SLERR_DIAG(12,"format",7);RETURN 1; } }
 // Invalidate the old volume marker first; publish the data-disk marker last.
 FM_TARGET=0;FM_RECORD=0;FM_MAKE();FM_BUFFER[0]=0;IF (FM_WRITE_CHECK()!=0) { FM_FAILED();RETURN 1; }
 FOR FM_TARGET=1 TO 47 {
  FM_RECORD=FM_TARGET;FM_MAKE();IF (FM_WRITE_CHECK()!=0) { FM_FAILED();RETURN 1; }
 }
 FM_TARGET=0;FM_RECORD=0;FM_MAKE();IF (FM_WRITE_CHECK()!=0) { FM_FAILED();RETURN 1; }
 FM_RECOVER();
 PRINT("format: completed (management sectors verified)",/);RETURN 0;
}
FM_MAKE()
{
 FOR FM_I=0 TO 255 { FM_BUFFER[FM_I]=0; }
 IF (FM_TARGET==0) { FM_BUFFER[0]=4; }
 IF (FM_TARGET==15) { FM_BUFFER[0]=1;FM_BUFFER[1]=24;FM_BUFFER[2]=24;FM_BUFFER[4]=FM_BLOCKS AND 255;FM_BUFFER[5]=FM_BLOCKS/256;FM_BUFFER[255]=1; }
 IF ((FM_TARGET>=16) AND (FM_TARGET<=23)) {
  FOR FM_I=0 TO 7 { FOR FM_J=1 TO 17 { FM_BUFFER[FM_I*32+FM_J]=13; } }
  IF (FM_TARGET==16) { FM_BUFFER[0]=$80; }
 }
 IF (FM_TARGET>=24) { FOR FM_I=0 TO 255 { FM_BUFFER[FM_I]=$BF; } }
}
FM_WRITE_CHECK()
{
 FM_ACTION=1;IF (FM_IO()!=0) { RETURN 1; }
 FM_ACTION=2;IF (FM_IO()!=0) { RETURN 1; }
 FOR FM_I=0 TO 255 { IF (FM_BUFFER[FM_I]!=FM_VERIFY[FM_I]) { FM_ERROR=$FF01;RETURN 1; } }
 FM_ACTION=0;RETURN 0;
}
FM_IO()
{
 FM_RAWERR=0;
 #ASM
 LD HL,FM_RAW
 LD (_HL),HL
 #END
 FM_TRY();FM_ERROR=^HL;IF (FM_ERROR==0) { FM_ERROR=FM_RAWERR; }RETURN FM_ERROR;
}
FM_REPORT()
{
 IF (SLERR_REPORT(14,FM_ERROR)!=0) {
  IF (FM_ERROR!=$FF01) {
   IF (FM_ACTION==1) { PRINT("format: check protection/media",/); }
   ELSE { PRINT("format: check disk/physical format",/); }
  }RETURN;
 }
 PRINT("format: ");
 IF (FM_ERROR==$FF01) { PRINT("verification mismatch"); }
 ELSE IF (FM_ACTION==1) { PRINT("cannot write; check protection/media"); }
 ELSE { PRINT("cannot read; check disk/physical format"); }
 PRINT(" (",HEX4$(FM_ERROR),")",/);
}
FM_FAILED()
{
 FM_REPORT();PRINT("format: incomplete; disk is not ready for use",/);FM_RECOVER();
}
FM_RECOVER()
{
 #ASM
 LD HL,FM_RECOVER_OP
 LD (_HL),HL
 #END
 FM_TRY();
}
FM_HELP()
{
 PRINT("usage: format FD1:|FD2:|FD3:|FD4:|EMM: [-y]",/);
 PRINT("2D/2DD logical initialization; physical format is required.",/);
 PRINT("EMM: reset standard 640 KiB disk metadata only.",/);
 PRINT("-y: skip YES confirmation. HD/HOST are not accepted.",/);
}
FM_TRY()
{
 #ASM
 LD (FM_SAVED_SP),SP
 LD SP,($FE04)
 CALL IOCS_TRY
 LD SP,(FM_SAVED_SP)
 JP FM_CODE_END
FM_SAVED_SP: DW 0
FM_RAW:
 LD HL,_V_FM_DEVICE
 LD DE,$A01
 LD BC,5
 LDIR
 LD DE,$A01
 LD B,4
 RST $18
 DB $2C
 LD BC,(_V_FM_RECORD)
 LD DE,256
 LD HL,_V_FM_VERIFY
 LD A,(_V_FM_ACTION)
 CP 1
 LD IX,($85B)
 JR NZ,FM_RAW_READ
 LD IX,($85D)
 LD HL,_V_FM_BUFFER
FM_RAW_READ:
 LD A,($846)
 OR A
 RST $18
 DB $7C
 LD HL,0
 JR NC,FM_RAW_OK
 LD L,A
FM_RAW_OK:
 LD (_V_FM_RAWERR),HL
 RET
FM_RECOVER_OP:
 RST $18
 DB $43
 RET
FM_CODE_END:
 #END
}
FM_CHAR(CH)
{
 ^HL=CH;
 #ASM
 LD HL,(_HL)
 LD A,L
 RST $18
 DB $04
 #END
}



FM_CONFIRM()
{
 IF (FM_YES!=0) { RETURN 1; }
 PRINT("Type YES then Enter: ");FM_N=LINPUT(FM_REPLY,8);
 IF ((FM_N!=3) OR ((FM_REPLY[0]!=89) AND (FM_REPLY[0]!=121)) OR ((FM_REPLY[1]!=69) AND (FM_REPLY[1]!=101)) OR ((FM_REPLY[2]!=83) AND (FM_REPLY[2]!=115))) { PRINT("format: cancelled",/);RETURN 0; }
 RETURN 1;
}
FM_FORMAT_EMM()
{
 PRINT("format: EMM: standard 640 KiB memory disk",/);
 PRINT("All files on EMM: will be lost; extra memory is unchanged.",/);
 IF (FM_CONFIRM()==0) { RETURN 0; }
 IF (FM_EMM_GEOMETRY()!=0) { SLERR_DIAG(14,"format",FM_ERROR);RETURN 1; }
 FM_ERROR=0;FM_RESULT=FM_EMM_RESET();
 FM_RECOVER();
 IF (FM_RESULT!=0) {
  IF (FM_ERROR==$FF01) { PRINT("format: EMM verification mismatch",/); }
  PRINT("format: EMM initialization incomplete",/);SLERR_DIAG(14,"format",FM_ERROR);
 } ELSE { PRINT("format: completed (EMM management records verified)",/); }
 RETURN FM_RESULT;
}

FM_EMM_GEOMETRY()
{
 // Raw access bypasses the old bitmap/directory. Never initialize a patched
 // IOCS device that exposes the extra 384 KiB as part of its disk.
 FM_ACTION=0;FM_RECORD=0;IF (FM_IO()!=0) { RETURN 1; }
 FM_RECORD=2559;IF (FM_IO()!=0) { RETURN 1; }
 FM_RECORD=2560;FM_IO();
 IF (FM_ERROR!=$B2) { IF (FM_ERROR==0) { FM_ERROR=$9004; }PRINT("format: unsupported EMM disk layout",/);RETURN 1; }
 FM_ERROR=0;RETURN 0;
}
// Match the native IOCS EMM FINIT layout. Its dispatcher enables interrupts,
// so transfer these records directly in short protected 256-byte blocks.
FM_EMM_RESET()
{
 FM_RECORD=15;FM_EMM_CLEAR();IF (FM_EMM_WRITE_CHECK()!=0) { RETURN 1; }
 FOR FM_RECORD=16 TO 23 {
  FM_EMM_CLEAR();IF (FM_RECORD==16) { FM_BUFFER[0]=$80; }
  IF (FM_EMM_WRITE_CHECK()!=0) { RETURN 1; }
 }
 // Publish the valid empty bitmap last, after all directory records verify.
 FM_RECORD=15;FM_EMM_CLEAR();FM_BUFFER[1]=24;FM_BUFFER[2]=24;FM_BUFFER[5]=5;FM_BUFFER[255]=1;
 RETURN FM_EMM_WRITE_CHECK();
}
FM_EMM_CLEAR()
{ FOR FM_I=0 TO 255 { FM_BUFFER[FM_I]=0; } }
FM_EMM_WRITE_CHECK()
{
 FM_ACTION=1;FM_EMM_PIO();FM_ACTION=2;FM_EMM_PIO();
 FOR FM_I=0 TO 255 { IF (FM_BUFFER[FM_I]!=FM_VERIFY[FM_I]) { FM_ERROR=$FF01;RETURN 1; } }
 FM_ACTION=0;RETURN 0;
}
FM_EMM_PIO()
{
 #ASM
 LD A,I
 PUSH AF
 DI
 LD A,(_V_FM_RECORD)
 LD BC,$00AC
 OUT (C),A
 LD BC,$00AD
 LD A,(_V_FM_ACTION)
 CP 1
 JR NZ,FM_EMM_READ
 LD HL,_V_FM_BUFFER
FM_EMM_WRITE_NEXT:
 LD A,(HL)
 OUT (C),A
 INC HL
 INC B
 JR NZ,FM_EMM_WRITE_NEXT
 JR FM_EMM_TRANSFER_DONE
FM_EMM_READ:
 LD HL,_V_FM_VERIFY
FM_EMM_READ_NEXT:
 IN A,(C)
 LD (HL),A
 INC HL
 INC B
 JR NZ,FM_EMM_READ_NEXT
FM_EMM_TRANSFER_DONE:
 POP AF
 JP PO,FM_EMM_IRQ_DONE
 EI
FM_EMM_IRQ_DONE:
 #END
}
