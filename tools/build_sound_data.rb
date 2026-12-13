require 'fileutils'
root=File.expand_path('..',__dir__);out=File.expand_path(ENV.fetch('BUILD_DIR',root+'/.build/modern'))+'/assets'
music=File.expand_path(ENV.fetch('SLASH_MUSIC_ROOT',File.expand_path('../slash-music',root)))
# 標準ビルドでは埋め込み用の2曲を同梱データから取得する。
if ENV["SLASH_MUSIC_ROOT"].to_s.empty?
 FileUtils.mkdir_p(out)
 %w[SCALE.MSQ EFFECT.SFX].each { |name| FileUtils.cp(root+'/data/sound/'+name, out) }
 exit
end
raise 'Set SLASH_MUSIC_ROOT to the music source checkout' unless File.file?(music+'/src/mml_compile.rb')
FileUtils.mkdir_p(out)
require music+'/src/opn_sequence'

# slash用：snddualはFM1のBGMとFM2の効果音を同時再生する旧形式のデモ。
# 圧縮曲は競合防止のため効果音を拒否するので、この埋込み曲だけ非圧縮MSQ0で生成する。
scale=SlashMusic::OpnSequence.compile(SlashMusic::Zms.parse(File.binread(music+'/src/examples/SCALE.ZMS')))
File.binwrite(out+'/SCALE.MSQ',scale)
raw=SlashMusic::OpnSequence.compile(SlashMusic::Zms.parse(File.binread(music+'/src/examples/EFFECT.ZMS')))
File.binwrite(out+'/EFFECT.SFX',"SFX\0".b+raw.b.byteslice(4..))
puts 'PASS source-built SOUND sample data'
