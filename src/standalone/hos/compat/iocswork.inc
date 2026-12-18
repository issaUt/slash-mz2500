; Joined 02/03 graphics. Private scalar work precedes the stack in 02.
 if not defined IOCS_WORK_BLOCKS
IOCS_WORK_BLOCKS equ 2
 endif
 if IOCS_WORK_BLOCKS < 1
 .error Empty work pool
 endif
 if IOCS_WORK_BLOCKS > 3
 .error Work pool too large
 endif
jointail equ 5c33h
workbytes equ IOCS_WORK_BLOCKS*512
workbase equ 8000h-workbytes
; 5900h..59ffh is reserved for the common entry stack.
