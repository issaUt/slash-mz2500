# frozen_string_literal: true
# 旧IOCSルーチンの混入とWeb用データの更新漏れを検査する。権利判定は行わない。
require 'json'
require 'base64'
root = File.expand_path('..', __dir__)
paths = {'bin/slang'=>File.join(ENV.fetch('BUILD_DIR','.build/modern'),'bin/slang.obj'), 'bin/fuzzy'=>File.join(ENV.fetch('BUILD_DIR','.build/modern'),'bin/fuzzy.obj')}
%w[FILEIO FILES GRAPH FLOAT STDIO].each do |name|
  paths["slang/lib/#{name}.SL"] = "src/languages/slang/iocs/lib/#{name}.SL"
end
abort 'ruby tests/iocs_adapters.rb [slash-install-payload.json]' if ARGV.size > 1
if ARGV.first
  languages = JSON.parse(File.binread(ARGV.first)).fetch('languages')
  entries = languages.fetch('slang') + languages.fetch('fuzzy')
end
old = ['DDE5FDE5D9C5D5E5D908F508ED57F5E1'].pack('H*')
guard = ['ED57F3F5FDE5DDE508F508D9E5D5C5D9ED5B9E05'].pack('H*')
normalize = ->(text) { text.gsub(/\r\n?/, "\n") }
failed = []
paths.each do |name,path|
  data = File.binread(File.expand_path(path,root))
  if entries
    matches = entries.select { |e| e['path'] == name }
    abort "Missing or duplicate entry #{name}" unless matches.size == 1
    actual = Base64.strict_decode64(matches.first.fetch('data'))
    same = name.end_with?('.SL') ? normalize.call(data) == normalize.call(actual) : data == actual
    failed << "#{name} differs from local build" unless same
    data = actual
  end
  if name.end_with?('.SL')
    array = data[/ARRAY BYTE \w+_DRIVER\[\d+\]=\{([^}]+)\}/,1] or abort "Missing driver #{name}"
    data = array.scan(/\$([a-fA-F0-9]{2})/).flatten.join.then { |s| [s].pack('H*') }
  end
  failed << "#{name} old guard" if data.include?(old)
  failed << "#{name} missing guard" unless data.include?(guard)
end
abort failed.join("\n") unless failed.empty?
puts "PASS #{paths.size} IOCS adapters"

