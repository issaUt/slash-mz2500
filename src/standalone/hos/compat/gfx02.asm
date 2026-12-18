split7 equ 1
 include "gfx.asm"
baseend:
 if $ > 53f0h
 .error Graphics descriptor overlap
 endif
 defs 53f0h-$,0
 db "GX03",3
 dw mode-4000h,left-4000h,pagebase-4000h
 db "W",IOCS_WORK_BLOCKS,0
 db 7,0
 org 5400h
 include "pool02.inc"
 include "client02.inc"
 include "block16.inc"
 include "rows02.inc"
 include "glyph02.inc"
pool02end:
 if $ > 5900h
 .error Private work overlap
 endif
 org 5e00h
 incbin "arrayaux.bin"
 defs 6000h-$,0
