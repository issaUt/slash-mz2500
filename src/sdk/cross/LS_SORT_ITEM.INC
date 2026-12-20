#IF SDIR_BUFFER.@EXISTS
  ; slashAPPではSDIR_BUFFER内の項目をそのまま参照する。
#ELSE
  ; 6000h版は従来どおり列挙用の窓の後半へ退避する。
  LD HL,(_V_COUNT)
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  LD DE,$B000
  ADD HL,DE
  EX DE,HL
  LD HL,(_V_P)
  LD (_V_P),DE
  LD BC,32
  LDIR
#ENDIF
