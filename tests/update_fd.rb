# frozen_string_literal: true
# 完成したD88を物理トラック順から読み戻し、転送元と照合する。
Dir.chdir(ARGV.fetch(0)) do
  require File.expand_path('install4.rb')
  disk = File.binread('UPDATE029.D88')
  raise 'D88' unless disk.bytesize == 688 + 2560 * 272 && disk.start_with?('slash029 UPDATE')
  data = (0...2560).map do |i|
    track = disk[32 + ((i / 16) ^ 1) * 4, 4].unpack1('V')
    disk[track + (i % 16) * 272 + 16, 256].bytes.map { |x| x ^ 255 }.pack('C*')
  end.join
  check = lambda do |record, bytes|
    raise "record #{record}" unless data[record * 256, bytes.size] == bytes
  end
  check.call(24, SlashDisk.read('boot.bin'))
  check.call(56, %w[shell.lz gx03/start.bin gx03/stage.bin].map { |f| SlashDisk.read(f) }.join.ljust(22_016, 0.chr))
  check.call(142, SlashDisk.read('cursor.bin'))
  check.call(152, SlashDisk.configure(SlashDisk.read('fs.bin'), 'SYS2', 'FD1:' + data[110, 2]))
  find = lambda do |dir, name|
    entry = data[dir * 256, 2048].scan(/.{32}/mn).find { |e| e[1, 17].split(13.chr).first == name }
    raise name unless entry
    raise "timestamp #{name}" unless entry[26, 4] == MZTime.encode(Time.at(Integer(ENV.fetch("SOURCE_DATE_EPOCH"))))
    entry[30, 2].unpack1('v')
  end
  check.call(find.call(16, 'slashkrn'), SlashDisk.read('SLASHKRN.obj'))
  %w[SLASH.RC UPDATE.TXT].each { |name| find.call(16, name) }
  bin = find.call(16, 'bin')
  sys = SlashDisk.read('caller/sys.obj')
  check.call(find.call(bin, 'sys'), SlashDisk.configure(sys, 'DEV2', 'FD1:'))
  check.call(find.call(16, 'HD1SYS'), SlashDisk.configure(sys, 'DEV2', 'HD1:'))
  %w[ls cat cp rm drvfile attr iocsstat].each { |n| check.call(find.call(bin, n), SlashDisk.read("caller/#{n}.obj")) }
  puts 'PASS UPDATE029 boot, shell, stage, cursor, FS, kernel and commands'
end
