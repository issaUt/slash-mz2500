; AILZ80ASM resolves this optional identity from the application's file SDK.
#IF exists FQ_ID
SO_FILE_ID_ADDR EQU FQ_ID
#ELSE
SO_FILE_ID_ADDR EQU 0
#ENDIF
