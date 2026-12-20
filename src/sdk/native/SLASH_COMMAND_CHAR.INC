; slash用：A4はリダイレクトを経由し、6000h版は従来のIOCS文字出力を使う。
#IF SO_PARENT_SP.@EXISTS
 CALL SO_PUT
#ELSE
 RST 18H
 DB 04H
#ENDIF
