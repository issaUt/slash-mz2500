# Web版と配布版で共用するオフライン用の生成処理
require 'base64'
require 'digest'
abort 'ruby embed.rb slash.wasm web_directory' unless ARGV.size == 2
wasm=File.binread(ARGV.first)
abort 'invalid WASM' unless wasm.start_with?("\0asm".b)
js=File.read(__dir__+'/slash-install.in.js').sub('MZD88_WASM_BASE64',Base64.strict_encode64(wasm))
html_path=File.join(ARGV.last,'slash-install.html')
html=File.read(html_path)
abort 'installer script reference missing' unless html.sub!(/slash-install\.js\?v=\w+/,"slash-install.js?v="+Digest::SHA256.hexdigest(js))
File.write(File.join(ARGV.last,'slash-install.js'),js)
File.write(html_path,html)
