combined equ 1
 org 5400h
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
