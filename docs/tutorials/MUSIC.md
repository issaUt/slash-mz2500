# 内蔵音源とMIDIを順に試す

4000h独立起動版は音源コマンドを名前だけで呼べます。FDではDISK1をFD1、DISK2をFD2にセットします。配布HDDでは例の `FD2:` を `HD1:` に置き換えます。最小起動版だけの場合は音楽コマンドと試聴データを別に用意してください。例は一行ずつ実行し、音を確認してから次へ進みます。

## YM2203 でジングルを鳴らす

~~~text
mem
drvsnd
drivers
sndver
sndplay
sndstat
~~~

音階が聞こえれば、内蔵音源と常駐サービスの基礎動作を確認できます。終了を待って次を試します。

~~~text
sndplay FD2:smusic/testdata/BillJINGLE.MSQ
sndplay FD2:smusic/testdata/BillSPECIAL.MSQ
sndplay FD2:smusic/testdata/BillBGM.MSQ
~~~

前二つは短いジングル、最後はループを確認する曲です。MSQ は変換済みなので MML コンパイラの実行は不要です。自分の曲を変換する手順は [MMLCマニュアル](../../manuals/MMLC.md) を参照してください。ループが一周するまで待ち、演奏中にも ls が使えるか確認します。

~~~text
sndstat
sndstop
sndstat
sndrel
drvsnd -r
mem
~~~

停止確認を挟む理由は、タイマー処理が音源やデータを使い終わる前に解放するのを避けるためです。使用中のままなら効果音や他の利用者を確認します。

## MIDIを試す

~~~text
drvmidi
midctl -l
midctl --status
midctl --test
smiscan FD2:smusic/testdata/BWV846.SMI
smimon -s FD2:smusic/testdata/BWV846.SMI
~~~

BWV846 は変換済みの試聴例です。短く確認するには MONITOR.SMI も使えます。一般の Standard MIDI File は事前に対応形式へ変換します。拡張子の変更だけでは動きません。表示が進み無音なら、選んだポートに実際の音源が接続されているか確認します。終了後に利用者がいなくなったら `drvmidi -r` で解除します。

**先読みの注意**　標準EMMを使うオプションは EMM: のファイルを破壊します。最初は指定しません。拡張側を使う場合も A0000h～FFFFFh の既存データを上書きします。これは EMM 内の位置です。

---

[総合目次](../README.md) ・ [コマンド一覧](../commands/README.md) ・ [トラブル対処](../getting-started/TROUBLESHOOTING.md)
