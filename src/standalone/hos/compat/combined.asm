combined equ 1
 include "gfx.asm"
 if defined split7
 ; Read-only offsets for the optional graphics extension in bank 03.
 if $ > 53f0h
 .error Graphics descriptor overlap
 endif
 defs 53f0h-$,0
 db "GX03",3
 dw mode-4000h,left-4000h,pagebase-4000h
 defs 3,0
 db 7,0
 endif
 if $ > 5400h
 .error Graphics image too large
 endif
 defs 5400h-$,0
 include "serial.asm"
 if $ > 5800h
 .error Boot image too large
 endif

 defs 5a00h-$,0
 include "cursor.asm"
 include "mouseirq.asm"
 if $ > 5e00h
 .error Cursor overflow
 endif
