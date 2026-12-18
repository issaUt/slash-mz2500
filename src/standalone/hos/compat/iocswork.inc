; Physical 07, selected in MMR3. Installer clears workbusy once before use.
 if not defined IOCS_WORK_BLOCKS
IOCS_WORK_BLOCKS equ 4
 endif
 if IOCS_WORK_BLOCKS < 1
 .error Empty work pool
 endif
 if IOCS_WORK_BLOCKS > 4
 .error Work pool too large
 endif
workbank equ 7
workbytes equ IOCS_WORK_BLOCKS*512
workbase equ 7400h-workbytes
workbusy equ workbase-1
