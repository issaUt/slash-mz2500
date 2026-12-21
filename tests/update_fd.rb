# frozen_string_literal: true
# 完成したD88を物理トラック順から読み戻し、転送元と照合する。
Dir.chdir(ARGV.fetch(0)) do
  require File.expand_path('install4.rb')
  disk = File.binread('UPDATE031.D88')
  raise 'D88' unless disk.bytesize == 688 + 2560 * 272 && disk.start_with?('slash031 UPDATE')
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
    if name == 'iocsstat'
      raise 'iocsstat LOAD/EXEC' unless entry[22, 4].unpack('v2') == [0x4000, 0x4000]
      bytes = SlashDisk.read('caller/iocsstat.obj')
      raise 'iocsstat RAM' unless bytes.size <= 8192 && bytes[-16,16] == 'slashAPP'.b + [1,0,0x4000,1,0].pack('CCvvv')
    end
    expected = SlashDisk::BUILD_TIME
    if entry.getbyte(0) == 128
      expected = 0.chr * 4
    elsif dir != 16
      # 判定には生成元のファイルではなく、実際に読み出したOBJを使う。
      bytes = data[entry[30, 2].unpack1('v') * 256, entry[20, 2].unpack1('v')]
      if bytes[-16,8]=='slashAPP'
        raise "APP origin #{name}" unless entry[22,4].unpack('v2') == [0x4000,0x4000]
      end
      original = SlashDisk::ORIGINAL_COMMANDS.include?("bin/#{name} #{Digest::SHA256.hexdigest(bytes)}")
      if original
        expected = [0x26, 0x92, 0xc9, 0x55].pack('C4')
      end
    end
    raise "timestamp #{name}" unless entry[26, 4] == expected
    entry[30, 2].unpack1('v')
  end
  check.call(find.call(16, 'slashkrn'), SlashDisk.read('SLASHKRN.obj'))
  find.call(16, 'SLASH.RC')
  guide = find.call(16, 'UPDATE.TXT')
  raise 'update guide' unless data[guide * 256, 254].include?('FD1:update/*')
  bin = find.call(16, 'bin')
  check.call(find.call(bin, 'sys'), SlashDisk.read('caller/sys.obj'))
  target = find.call(16, 'update')
  raise 'update directory name' unless find.call(target, 'update') == target
  raise 'update command count' unless SlashDisk::UPDATE_COMMANDS.uniq.length == 22
  SlashDisk::UPDATE_COMMANDS.each do |name|
    obj = SlashDisk.read("caller/#{name}.obj")
    check.call(find.call(target, name), obj)
  end
  %w[ls cat cp rm drvfile attr iocsstat algo mv grload].each { |n| check.call(find.call(bin, n), SlashDisk.read("caller/#{n}.obj")) }
  puts 'PASS UPDATE031 boot, shell, stage, cursor, FS, kernel and commands'
end
