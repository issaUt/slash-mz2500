# frozen_string_literal: true
# 独立版の組立作業ディレクトリと、新規の試験HDD名を指定する。
# ruby tests/app_blocks.rb .build/hd8/media.XXXX /tmp/app-test.hdd
work, target = ARGV.map { |s| File.expand_path(s) }
abort 'usage: app_blocks.rb WORK NEW_HDD' unless target && !File.exist?(target)
Dir.chdir(work) do
  require File.expand_path('install4.rb')
  fs = File.binread('fs.bin')
  hd = SlashDisk.build('HD1', 'standard', fs)
  volume = SlashDisk::Volume.new('HD1', fs, 'standard')
  data = volume.instance_variable_get(:@data)
  bin = data[4190, 2].unpack1('v')
  # 実行中の0572h～0577hを起動時のNEW_CPU (08h～0Dh) と比較。
  # 第1引数の先頭がxのとき、末尾まで飛んで変更窓数をHLに返す。
  # 引数不正ならFFFF。p7,p8は入口実行前に拒否する。
  [[0,49152], [1,8192], [2,8193], [3,16387], [4,32768], [5,40960],
   [6,49152], [7,257], [1,8193], [3,256]].each_with_index do |(blocks, size), i|
    name = "p#{i}"
    entry = [0x21,0xff,0xff, 0x3a,2,0x2f, 0xfe,2, 0xc0, 0xed,0x5b,6,0x2f,
             0x1a, 0xfe,0x78, 0xc0, 0xc3].pack('C*')
    # LD HL,0 / 各窓を比較して異なればINC L / RET
    tail = [0x21,0,0].pack('C*')
    6.times { |j| tail << [0x3a,0x72+j,5,0xfe,8+j,0x28,1,0x2c].pack('C*') }
    tail << 0xc9.chr
    entry << [0x4000+size-16-tail.size].pack('v')
    footer = 'slashAPP'.b + [1,0,0x4000,blocks,0].pack('CCvvv')
    bytes = entry.ljust(size-16-tail.size,0.chr) + tail + footer
    slot = (1..63).find { |k| data.getbyte(bin*256+k*32).zero? }
    raise name unless slot && bytes.size == size
    volume.send(:add, bin, slot, 1, name, bytes)
    puts "#{name} x : #{[7,8].include?(i) ? 'reject' : (blocks.zero? ? 6 : blocks)}"
  end
  body = volume.image
  hd[33*256,body.size] = body
  File.open(target,'wbx') { |f| f.write(hd) }
end
