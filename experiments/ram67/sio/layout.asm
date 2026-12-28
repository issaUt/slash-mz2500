combined equ 1
 org 4000h
 include "serial.asm"
 if $>4800h
 .error SIO prefix overlaps PDD
 endif
 defs 4600h-$,0
 include "b_legacy.inc"
 defs 4680h-$,0
 incbin "irqalias.bin"
 defs 46c0h-$,0
 include "pairirq.inc"
 defs 47f0h-$,0
 db "SIO5",1
 defs 5a00h-$,0
 include "mouseirq.asm"
 include "cursor.asm"
 if $>5e20h
 .error SIO cursor overlaps IRQ stack
 endif
 defs 5e90h-$,0
 include "ext78.inc"
 if $>6000h
 .error SIO extension overflow
 endif
 defs 6000h-$,0
