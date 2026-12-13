; slash用：edit専用の起動入口。共有初期化と同じ処理でIX/IYを保存する。
; @name SLANGINIT
; @resident local
; @works ED_CLIPBOARD:2048
; @works_align 2048
; slash用：標準WORK配置で2KB境界にクリップボードを予約し、footerにも所有範囲を申告する。
 PUSH IX
 PUSH IY
 XOR A
 LD HL,__WORK__
 LD DE,__WORK__+1
 LD BC,__WORKEND__-__WORK__-1
 LD (HL),A
 LDIR
 LD IY,__IYWORK
 <<CALLINITIALIZER>>
 CALL MAIN
 POP IY
 POP IX
 RET
