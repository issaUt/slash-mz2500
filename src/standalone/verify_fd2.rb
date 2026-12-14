# FD1原本と試験後のFD2を比較する。引数は 元名=先名 の組。
require 'tmpdir'
root = File.expand_path('../..', __dir__)
require File.expand_path(ENV.fetch('SLASH_D88_TOOL', '../slash-local/mz2500-tools/mzd88.rb'), root)
abort 'usage: ruby verify_fd2.rb source.d88 dest.d88 test=new [hello=greet picture=pic]' if ARGV.size < 3
src, dst = ARGV.shift(2).map { |path| MZD88::Disk.load(path) }

def read_file(disk, name, path)
  entry = disk.find_entry(name)&.last or abort "missing: #{name}"
  disk.extract_file(name, path)
  data = File.binread(path)
  abort "short read: #{name}" unless data.bytesize == entry.byte_length
  [entry.mode, entry.load_addr, entry.exec_addr, data]
end

Dir.mktmpdir('fd2-', ENV['TMPDIR']) do |dir|
  ARGV.each_with_index do |pair, i|
    from, to = pair.split('=', 2)
    abort "invalid pair: #{pair}" if from.to_s.empty? || to.to_s.empty?
    expected = read_file(src, from, "#{dir}/src#{i}")
    actual = read_file(dst, to, "#{dir}/dst#{i}")
    abort "mismatch: #{pair}" unless expected == actual
    puts "PASS: #{pair} (#{actual.last.bytesize} bytes)"
  end
end
