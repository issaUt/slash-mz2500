; Drawing only. Physical 03: 02 accesses via slot 3, 03 directly.
 if not defined IOCS_WORK_BLOCKS
IOCS_WORK_BLOCKS equ 2
 endif
 if IOCS_WORK_BLOCKS < 1
 .error Empty work pool
 endif
 if IOCS_WORK_BLOCKS > 3
 .error Work pool too large
 endif
workbank equ 3
workbytes equ IOCS_WORK_BLOCKS*512
 if defined native03
workbase equ 5c00h-workbytes
 else
workbase equ 7c00h-workbytes
 endif
