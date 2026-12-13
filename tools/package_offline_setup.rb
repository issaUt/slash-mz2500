# frozen_string_literal: true
require 'digest'
require 'json'
require 'base64'
require 'fileutils'
require_relative 'mzd88_setup/boot4000'

require_relative 'mzd88_setup/language_payload'
refresh = ARGV.first == '--local-languages'
ARGV.shift if refresh
abort 'ruby tools/package_offline_setup.rb [--local-languages] WEB_DIR NEW_OUTPUT_DIR' unless ARGV.size == 2
web, out = ARGV.map { |p| File.expand_path(p) }
root = File.expand_path('..', __dir__)
html = File.read("#{web}/slash-install.html")
# Web版が参照している版を一組で取り込む。file: からの外部JSON取得は不要。
read_asset = lambda do |name|
  data = File.binread("#{web}/#{name}")
  hash = Digest::SHA256.hexdigest(data)
  # WebのUIだけ短縮ハッシュを使う版がある。確認済みの完全長と照合する。
  version = html[/#{Regexp.escape(name)}\?v=([0-9a-f]+)["']/, 1]
  pinned_ui = '66241dcdd8053b8f04a5760d2416cad3e10156e8107d39455de799bcfbdcf783'
  short_ui = name == 'slash-install-ui.js' && version == pinned_ui[0,12] && hash == pinned_ui
  abort "Web版の参照と不一致 #{name}" unless version == hash || short_ui
  data.force_encoding('UTF-8')
end
engine, ui, payload = %w[slash-install.js slash-install-ui.js slash-install-payload.json].map(&read_asset)
bundle = JSON.parse(payload)
abort 'unsupported payload' unless bundle['schema'] == 1 && bundle['sub'].is_a?(Array)
abort 'unknown channel' unless %w[local-test release].include?(bundle['channel'])
changed = LanguagePayload.check(bundle, refresh: refresh)
if changed.positive?
  warn "試験用の言語データを正本から更新しました（#{changed}件）"
  payload = JSON.generate(bundle)
end
abort 'inline script unsafe' if [engine, ui].any? { |s| s.match?(%r{</script}i) }
abort 'Web画面の構成を確認してください' unless html.sub!(%r{<p><a href="\./".*?</p>\s*<script src="slash-install\.js[^>]+></script>\s*<script src="slash-install-ui\.js[^>]+></script>}) {
  %(<script>#{engine}</script>\n<script data-payload="data:application/json;base64,#{Base64.strict_encode64(payload)}">#{ui}</script>)
}
html.sub!('<head>', %q{<head>
  <meta http-equiv="Content-Security-Policy" content="default-src 'none'; script-src 'unsafe-inline' 'wasm-unsafe-eval'; style-src 'unsafe-inline'; connect-src data:; base-uri 'none'; form-action 'none'">})
name = bundle['channel'] == 'local-test' ? 'SLASH_SETUP_TEST' : 'SLASH_SETUP'
Dir.mkdir(out)
dir = "#{out}/#{name}"
Dir.mkdir(dir)
# 同じ生成エンジンから2種類の入口を作る。追加コマンドはどちらでも選べる。
%w[4000 6000].each do |address|
  stem = "setup#{address}"
  omit = address == '4000' ? 'sub' : 'basic'
  page = html.sub(%r{<option value="#{omit}">[^<]+</option>}, '')
  abort 'ディスクの種類を確認してください' if page == html
  if address == '6000'
    # 共有のbin一覧からサブプロセス版だけsysを除く。追加ディスクは全件を選べる。
    page.sub!('for(const e of extra.concat(bundle.optional||[])){') do |loop|
      loop + "if(mode==='sub'&&e.path==='bin/sys')continue;"
    end or abort '収録一覧の生成処理を確認してください'
    page.sub!("const label=document.createElement('label')") do |label|
      "if(route.value==='sub'&&e.path==='bin/sys')continue;" + label
    end or abort 'コマンド選択画面を確認してください'
  end
  if address == '4000'
    Boot4000.apply(bundle)
    page.sub!(Base64.strict_encode64(payload), Base64.strict_encode64(JSON.generate(bundle))) or abort 'Missing payload'
  end
  page.gsub!('slash運用ディスク作成', "slash #{address}h版 ディスク作成")
  File.write("#{dir}/#{stem}.html", page)
  launcher = File.binread("#{__dir__}/offline_setup/setup.cmd").gsub('setup.html', "#{stem}.html")
  File.binwrite("#{dir}/#{stem}.cmd", launcher)
end
FileUtils.cp("#{__dir__}/offline_setup/README.txt", dir)
FileUtils.mkdir_p("#{dir}/docs")
FileUtils.cp("#{root}/dist/manual/index.html", "#{dir}/docs/index.html")
FileUtils.mkdir_p("#{dir}/licenses")
# 同一の著作権者・許諾条件を持つ版は共通のMIT本文にまとめる。
# 上流の通知が変わった場合は、その原文も残す。
common = File.binread("#{root}/LICENSE")
FileUtils.cp("#{root}/LICENSE", "#{dir}/licenses/LICENSE")
emu = "#{web}/../LICENSE"
mz = "#{__dir__}/mzd88_setup/LICENSE-mzd88.txt"
normalize = ->(s) { s.gsub(/\r\n?/, "\n").strip }
unless normalize.call(File.binread(emu)) == normalize.call(common)
  FileUtils.cp(emu, "#{dir}/licenses/LICENSE-mz2500-emu-core.txt")
end
unless Digest::SHA256.file(mz).hexdigest == '11f13119ef9e29ad7b9c26ce156b2e6b16ec4723c97a39aa6eab8e5e33c73757' &&
       common.include?('Copyright (c) 2026 issaUt')
  FileUtils.cp(mz, "#{dir}/licenses/LICENSE-mzd88.txt")
end
%w[LICENSES.md src/third_party/sl/LICENSE src/slash/runtime/SLANG_COMPILER_LICENSE.txt src/slash/runtime/PROVENANCE.json src/sound/assets/crash/README.md src/sound/assets/crash/LICENSE-CC0.txt].each do |f|
  FileUtils.mkdir_p(File.dirname("#{dir}/licenses/#{f}"))
  FileUtils.cp("#{root}/#{f}", "#{dir}/licenses/#{f}")
end
system('zip', '-qr', "#{name}.zip", name, chdir: out, exception: true)
puts "#{name}.zip #{bundle['version']} #{bundle['channel']}"
