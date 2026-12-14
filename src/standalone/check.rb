# SDL試験の各コマンドの画面から、入力行と次のプロンプトの間だけを検査。
require 'json'
tests = JSON.parse(File.read(ARGV.fetch(0))).drop(1)
def result(tests, cmd)
  text = tests.fetch(cmd)
  _, prompt, body = text.rpartition("slash> #{cmd}\n")
  raise "missing command or prompt: #{cmd}" if prompt.empty? || !body.end_with?('slash>')
  body.delete_suffix('slash>').strip
end

screens = tests.to_h { |row| row.values_at('command', 'text') }
{'cat test' => 'test', '/cat item' => 'work/item', 'cat work/item' => 'work/item'}.each do |cmd, label|
  expected = "BEGIN\n" + ("0123456789" * 8 + "\n") * 3 + label + " END"
  raise cmd unless result(screens, cmd) == expected
end
raise 'work directory' unless %w[ls /ls].all? { |name| result(screens, name).match?(/^item +BSD +260 /) }
raise 'wildcard' unless result(screens, 'ls hel*').lines.drop(1).map(&:split).map(&:first) == ['hello']
raise 'cd failed' unless %w[work ..].all? { |dir| result(screens, "cd #{dir}").empty? }
raise 'missing error' unless result(screens, 'cd absent').include?('00A8')
raise 'cwd after failure' unless result(screens, 'pwd') == 'FD1:'
raise 'external command' unless result(screens, 'hello') == 'Hello from SLASH'
puts 'PASS: directory, BSD records, wildcard, error recovery, external command'
