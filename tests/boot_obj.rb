# frozen_string_literal: true
# リポジトリ直下で ruby tests/boot_obj.rb を実行する。
require 'tmpdir'
require 'open3'

build = File.expand_path('../tools/build_standalone_hd8.sh', __dir__)
Dir.mktmpdir('slash-boot-obj') do |dir|
  Dir.chdir(dir) do
    # 先頭から実行すると停止し、指定入口からなら HL=1234h で戻る。
    data = [0x76, 0x76, 0x21, 0x34, 0x12, 0xc9].pack('C*')
    File.binwrite('TEST.obj', data)
    run = lambda do |load, exec, out|
      Open3.capture2e('bash', build, '--boot-obj', 'TEST.obj', load, exec, out)
    end
    log, status = run.call('0xFFFA', 'FFFCh', 'ok.d88')
    abort log unless status.success?
    disk = File.binread('ok.d88')
    # 2DD の論理レコードは表裏を交換し、データを反転して格納する。
    sector = lambda do |n|
      track = disk[32 + 4 * ((n / 16) ^ 1), 4].unpack1('V')
      disk[track + 272 * (n % 16) + 16, 256].bytes.map { |b| 255 - b }.pack('C*')
    end
    entry = sector.call(16)[32, 32]
    raise 'wrong directory entry' unless entry.start_with?("\x01TEST\r")
    raise 'wrong length/LOAD/EXEC' unless entry[20, 6].unpack('v3') == [6, 0xfffa, 0xfffc]
    raise 'OBJ data changed' unless sector.call(entry[30, 2].unpack1('v')).start_with?(data)

    [['3FFF', '4001'], ['FFFB', 'FFFD'], ['8000', '7FFF'], ['8000', '8006']].each do |load, exec|
      log, status = run.call(load, exec, 'bad.d88')
      raise log unless !status.success? && log.match?(/OBJ must fit|EXEC must be inside/) && !File.exist?('bad.d88')
    end
    _, status = run.call('FFFA', 'FFFC', 'ok.d88')
    raise 'existing output overwritten' if status.success? || File.binread('ok.d88') != disk
    puts 'PASS direct OBJ disk, addresses, end of RAM, payload and output protection'
  end
end
