; Raw record numbers are volume absolute. Resolve the device once per handle,
; then select that explicit device for EVERY transfer. No file data or selected-
; device cache: other IOCS callers may freely change cwd or the selected disk.
; ctx240..243 keeps FDn:/HDn:; unknown devices retain the full legacy selection.
FDV_CAPTURE:
 PUSH AF
 PUSH BC
 PUSH DE
 PUSH HL
 XOR A
 LD (FI_DEVICE_PATH),A
 LD A,B
 CP 4
 JR C,FDV_CAPTURE_DONE
 PUSH DE
 POP HL
 LD DE,FI_DEVICE_PATH
 LD BC,4
 LDIR
FDV_CAPTURE_DONE:
 POP HL
 POP DE
 POP BC
 POP AF
 RET
FDV_REMEMBER:
 LD HL,(FIO_CONTEXT)
 LD DE,240
 ADD HL,DE
 LD (HL),0
 LD A,(FI_DEVICE)
 OR A
 RET Z
 LD HL,(FIO_CONTEXT)
 LD DE,32
 ADD HL,DE
 CALL FDV_CHECK
 JR NC,FDV_SAVE
 ; An explicit device we did not recognize must retain full-name selection.
 PUSH HL
FDV_SCAN_PREFIX:
 LD A,(HL)
 OR A
 JR Z,FDV_USE_CWD
 CP '/'
 JR Z,FDV_USE_CWD
 CP ':'
 JR Z,FDV_UNKNOWN_DEVICE
 INC HL
 JR FDV_SCAN_PREFIX
FDV_UNKNOWN_DEVICE:
 POP HL
 RET
FDV_USE_CWD:
 POP HL
 LD HL,FI_DEVICE_PATH
 CALL FDV_CHECK
 RET C
FDV_SAVE:
 PUSH HL
 LD HL,(FIO_CONTEXT)
 LD DE,240
 ADD HL,DE
 EX DE,HL
 POP HL
 LD BC,4
 LDIR
 RET
FDV_SELECT:
 LD HL,(FIO_CONTEXT)
 LD DE,240
 ADD HL,DE
 LD A,(HL)
 OR A
 JP Z,FI_SELECT
 LD DE,$0A01
 LD BC,4
 LDIR
 XOR A
 LD ($0A05),A
 LD DE,$0A01
 LD B,4
 RST $18
 DB $2C
 RET
