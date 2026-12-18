; IPLの7800hから実行。窓2/3切替前にシェルと組込処理を退避。
 org 7800h
 ld hl,4000h
 ld de,0c000h
 ld bc,3800h
 ldir
 ld hl,startend
 ld de,0a000h
 ld bc,9600h-startend
 ldir
 ret
startend:
