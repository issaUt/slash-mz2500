# 開発専用。BASIC-M25ディスクを入力せずに、FD1用の2DD試験媒体を作る。
require 'tmpdir'
require 'fileutils'
root = File.expand_path('../..', __dir__)
require File.expand_path(ENV.fetch('SLASH_D88_TOOL', '../slash-local/mz2500-tools/mzd88.rb'), root)
abort 'usage: ruby make_disk.rb NEW.D88' unless ARGV.length == 1
output = File.expand_path(ARGV.first)
abort "already exists: #{output}" if File.exist?(output)
base = File.join(root, '.build/modern')

Dir.mktmpdir('slash-fd-') do |dir|
  Dir.chdir(dir) do
    FileUtils.cp(Dir[File.join(__dir__, '*.{ASM,INC}')], '.')
    %w[BOOT_SLASH ERRX_LOW REGTEST].each do |name|
      system(ENV.fetch('AILZ80ASM'), '-f', '-i', "#{name}.ASM", '-o', "#{name}.bin", exception: true)
    end
    FileUtils.cp(File.join(root, 'samples/hello.sl'), '.')
    system(ENV.fetch('SLANGBUILD'), '-E', 'mz25slash6', 'hello.sl', '-o', 'hello', exception: true)
    code = File.binread('BOOT_SLASH.bin')
    abort 'IPL page overflow' if code.size > 8192
    disk = MZD88::Disk.blank(title: 'slash standalone')
    # 48..79番レコードはIPLが直接読む。ファイル割当から除外する。
    used = Array.new(MZD88::DATA_BLOCKS, false)
    used.fill(true, 0, 16)
    disk.send(:write_bitmap, used)
    h = "\0".b * 256
    h.setbyte(0, 1)
    h[1, 6] = 'IPLPRO'
    h[7, 6] = "slash\r"
    h[18, 2] = [8192].pack('v')
    h[24, 2] = [0x2000].pack('v')
    h[30, 2] = [48].pack('v')
    h[32, 2] = [14, 255].pack('C*')
    h[48, 7] = [0x34, 14, 0x36, 0x37, 4, 5, 6].pack('C*')
    disk.write_record(0, h)
    code.ljust(8192, "\0").bytes.each_slice(256).with_index do |chunk, i|
      disk.write_record(48 + i, chunk.pack('C*'))
    end
    File.binwrite('long.obj', "\xC9".b)
    files = {
      'SLASH' => "#{base}/shell4000/SLASH.obj", 'slashkrn' => "#{base}/kernel/SLASHKRN.obj",
      'cat' => "#{base}/bin/cat.obj", 'ls' => "#{base}/bin/ls.obj",
      'regtest' => 'REGTEST.bin', 'hello' => 'hello.obj', 'ABCDEFGHIJKLMNOP' => 'long.obj'
    }
    files.each do |name, path|
      addr = name == 'SLASH' ? 0x4000 : 0x6000
      disk.add_file(path, mode: 1, disk_name: name, load_addr: addr, exec_addr: addr)
    end
    disk.make_directory('work')
    %w[test work/item].each do |name|
      File.binwrite('sample', "BEGIN\r" + '0123456789' * 24 + name + " END\r")
      disk.add_file('sample', disk_name: name, mode: 3, load_addr: 0, exec_addr: 0)
    end
    File.binwrite('rc', "set PATH=FD1:\r")
    disk.add_file('rc', disk_name: 'SLASH.RC', mode: 3, load_addr: 0, exec_addr: 0)
    disk.save('disk.d88')
    File.open(output, 'wbx') { |out| IO.copy_stream('disk.d88', out) }
  end
end
