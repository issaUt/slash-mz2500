# b05専用SIO試験とEMM転送修正

ユーザー了承とSLASH配置回答を受け、b05をSIO/マウス専用の隔離試験先にした。b04はHD/FAT候補、b06/b07は連続配置を維持。今回のBASIC試作ではb05は元からD0予約・8192Bゼロであり、生成時に全バイト照合した。追加のユーザーRAM消費はない。slash正本の空き扱い05を新たに固定予約する変更はしていない。

trial10 SHA256 1c045d0d7795dd2539fa0132bbd606051ad1a8c724266773a0b5fdcb43cc86e9
sio109/layout.asmで05内に配置し、IRQテンプレートの実バンク切替だけ07→05へ変更。09h=05:4360、78h=05:4000、7Ah=05:4003。識別は05:47F0のSIO5と版1。PDD導入後7Ah=05:4800、属性0545h=D0を実測。共有07のALIASIN84Bが全一致。HD検査・FS処理・b07単独4000h用の公開ワークAPIは07に維持。SIO用に再アセンブルした内部補助コードは現段階で重複を含む。
build110.py、init109.asm、media110、drivers96/b05-111-trial、load112-trialが証跡。

## 残った転送差とtrial11
OPN導入プログラム17337Bを30hが返る直前に採取した。
trial10ではHL=85AA、DE=0000になり、メモリは純正と15142B違った。初期マップ0582h/0583hを使っており、実際の呼び出し元が0Dh/11hなのに09h/0Ahへ転送していた。
frame113の実測は02BBh=1EEEh、保存フレームはC8 0D 04 11、旧0582/0583は09 0A。ディスパッチフレームから実際の呼び出し元の2窓を得るよう修正した。読み込み後のHL/DEも保持。
trial11 SHA256 a993a0d60ec3424e194d3c6fdde2324d4efdd37bc595bd3f464115b6509802e5
load114-trialではHL=41F1、DE=43B9、AF=0044、呼び出し元マップも純正と一致。41F1h～85A9hの17337Bが純正RAMのload112-compatと全バイト一致した。
patch114.py、alias114.asm、read114.asm、media114、drivers96/frame113-trialとload114-trialに保存。

## 現状と残件
trial11はOPN導入プログラムと次のDEMO、CHSCR.V2'の読み込みまで進んだがsyntax error in90で停止。デモ90行は可変アドレスへのPOKE・配列READ・画面操作を含む。サウンド導入が完全に成功した、または音が一致したとはまだ判断しない。
現在の試験は互換IPL637 trial05＋純正KANJI＋差し替えRAM。同じ修正の純正IPLでの回帰、全号メニュー、マウスとSIO IRQ、9600bps連続受信、SP/MMU/IFFの境界試験、保存方向は残っている。
FFUNC41hはCRT行内位置取得のみ実装し、他モードは未対応。旧BASIC/ALGO/TwinFiler、HD/FAT上位接続の回帰も必要。
未公開・未コミット。通常のROMや媒体は更新していない。すべて私用WSL lab内。
