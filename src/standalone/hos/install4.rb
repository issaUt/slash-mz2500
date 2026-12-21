# frozen_string_literal: true
# Optional developer tool. Creates new images from standalone slash binaries.
require 'optparse'
require 'digest'
require_relative 'mz_time'

module SlashDisk
  ROOT = __dir__
  # plan.rb と bundle.rb で同じビルド日時を使う。
  BUILD_TIME = MZTime.encode(Time.at(Integer(ENV.fetch('SOURCE_DATE_EPOCH') { Time.now.to_i })))
  # 初回配布版と同じパス・内容の外部コマンドは初回の日時を維持する。
  FIRST_RELEASE = MZTime.encode(Time.new(2026, 12, 16, 12, 55, 0, '+09:00'))
  ORIGINAL_COMMANDS = File.readlines(File.join(ROOT, 'commands-20261216.sha256'), chomp: true).freeze

  def self.command_time(path, bytes)
    key = "#{path} #{Digest::SHA256.hexdigest(bytes)}"
    ORIGINAL_COMMANDS.include?(key) ? FIRST_RELEASE : BUILD_TIME
  end

  SECTORS = 65_280
  UNITS = %w[HD1 HD2 HD3 HD4 FD1].freeze
  UPDATE_HD1 = %w[algo attr cat cp date df fdisk filetx grload iocsstat kmode ls mkdir mv rm rmdir scroll sys time tree yrecv ysend].freeze
  COMMANDS = %w[ls cat mkdir cp mv rm rmdir emconf emstat format drvfile attr algoinst algo fdisk sys].freeze
  PROFILES = { 'standard' => nil, 'buffer' => '640k', 'disk' => '1m' }.freeze
  module_function

  def read(path)
    File.binread(File.join(ROOT, path))
  end

  def configure(data, tag, value)
    at = data.index(tag)
    raise "Invalid marker #{tag}" unless at && !data.index(tag, at + 1)
    pos = at + tag.bytesize
    raise "Missing field #{tag}" if pos + value.bytesize > data.bytesize
    data.dup.tap { |copy| copy[pos, value.bytesize] = value }
  end

  class Volume
    def initialize(unit, system, profile, sectors: SECTORS, music: false, system_only: false, update: false, program: nil)
      @update = update
      @prefix = unit + ':'
      @hd = unit.start_with?('HD')
      if @hd
        # The boot manifest uses fixed record offsets. Data partitions follow HD FORMAT.
        @cs = system ? 64 : [1,2,4,8,16,32,64].find { |c| sectors <= c * 1992 }
        raise 'Invalid HDD partition' unless @cs && sectors.between?(system ? 1536 : 27, SECTORS)
        @total = sectors / @cs
        @first = system ? 3 : [2, (26 + @cs - 1) / @cs].max
      else
        @cs, @total, @first = 2, 1280, 12
      end
      @used = system && !@hd ? 80 : 0
      @data = "\0".b * ((@hd ? sectors : 2560) * 256)

      64.times { |i| entry(16, i, i.zero? ? 128 : 0, '', 0, 0) }
      if system
        install(system, profile, music, system_only, program)
      elsif @hd
        @data.setbyte(0, 4)
        (17..23).each { |r| @data.setbyte(r * 256, 128) }
      end
    end

    def image
      @data[3840, 6] = [@hd ? 0 : 1, @first, @first + @used, @total].pack('CCv2')
      @used.times { |i| @data.setbyte(3846 + i / 8, (2 << (i % 8)) - 1) }
      @data.setbyte(4095, @cs - 1)
      @data
    end

    private

    def entry(dir, index, kind, name, length, record, flags = 0, stamp = BUILD_TIME, load: nil, exec: nil)
      stamp = 0.chr*4 if kind == 0 || kind == 128
      load ||= kind == 1 ? 0x6000 : 0
      @data[dir * 256 + index * 32, 32] =
        [kind, name.ljust(17, "\r"), flags, length, load, exec || load, stamp, record].pack('Ca17v4a4v')
    end

    def write(record, bytes, limit)
      raise 'Invalid payload size' unless bytes.bytesize.between?(1, limit)
      @data[record * 256, bytes.bytesize] = bytes
    end

    def reserve(bytes)
      record = (@first + @used) * @cs
      @used += (bytes + @cs * 256 - 1) / (@cs * 256)
      raise 'Volume overflow' if @first + @used > @total
      record
    end

    def add(dir, index, kind, name, data, flags: 0)
      record = reserve(data.bytesize)
      stamp = kind == 1 && dir != 16 ? SlashDisk.command_time("bin/#{name}", data) : BUILD_TIME
      origin = data[-6,2].unpack1('v') if kind == 1 && data[-16,8] == 'slashAPP'
      entry(dir, index, kind, name, data.bytesize, record, flags, stamp, load: origin)
      write(record, data, 65_535)
    end

    def install(system, profile, music, system_only, program)
      start = @hd ? 32 : 24
      @data[0, 13] = "\x01IPLPROslash\r"
      @data[20, 2] = [40_960].pack('v')
      @data[24, 2] = [8192].pack('v')
      @data[30, 2] = [start].pack('v')
      @data[32, 6] = [14, 8, 9, 10, 6, 255].pack('C*')
      @data[48, 7] = [0x34, 14, 0x36, 0x37, 10, 11, 6].pack('C*')
      write(start, SlashDisk.read('boot.bin'), 8192)
      shell = SlashDisk.read('shell.lz') + SlashDisk.read('gx03/start.bin') + SlashDisk.read('gx03/stage.bin')
      cursor = SlashDisk.read('cursor.bin')
      raise 'Shell overlaps the cursor module' if shell.bytesize > 22_016
      raise 'Invalid cursor module' unless cursor.bytesize == 2560
      write(start + 32, shell.ljust(22_016, 0.chr) + cursor, 24_576)
      if program
        # 専用FDはカーネルとシェルを介さず、最初のOBJをファイル名で開く。
        name, bytes, load, exec = program
        record = reserve(bytes.size)
        entry(16, 1, 1, name, bytes.size, record, load: load, exec: exec)
        write(record, bytes, 0xc000)
        return finish_system(system, start)
      end
      add(16, 1, 1, 'slashkrn', SlashDisk.read('SLASHKRN.obj'), flags: 1)
      # sys の転送先には bin、サンプル、RC を割り当てない。
      return finish_system(system, start) if system_only
      bin = reserve(2048)
      entry(16, 2, 15, 'bin', 2048, bin, 128)
      %w[bin . ..].each_with_index do |name, i|
        entry(bin, i, i.zero? ? 128 : 15, name, 2048, i == 2 ? 16 : bin, 129)
      end
      path = "#{@prefix}bin/"
      path << ";#{@prefix}smusic/" if music
      rc = "set PATH=#{path}\rset PROMPT=\"$P> \"\r"
      size = PROFILES.fetch(profile)
      rc << "emconf --1m --disk=#{size}\r" if size
      reserve(1) # Keep the initial command offsets stable.
      commands = @update ? %w[ls cat cp rm drvfile attr iocsstat sys algo mv grload] : COMMANDS
      commands.each_with_index do |name, i|
        obj = SlashDisk.read("caller/#{name}.obj")
        obj = SlashDisk.configure(obj, 'DEV2', @prefix) if %w[algoinst fdisk sys format].include?(name)
        add(bin, i + 3, 1, name, obj, flags: 1)
      end
      if @update
        guide = "slash 0.31 HD1 update - back up first\rFD1:bin/sys --check FD1: HD1:\rFD1:bin/sys --update FD1: HD1:\rAfter Update verified, eject FD and IPL RESET.\rReinsert FD1 and copy #{UPDATE_HD1.size} commands:\rFD1:bin/cp -f FD1:hd1/* HD1:bin/.\r"
        add(16, 4, 3, 'UPDATE.TXT', guide)
        # HD1用のsysとfdiskをFD起動用のbinから分け、一括コピーできるようにする。
        target = reserve(2048)
        entry(16, 5, 15, 'hd1', 2048, target, 128)
        %w[hd1 . ..].each_with_index do |name, i|
          entry(target, i, i.zero? ? 128 : 15, name, 2048, i == 2 ? 16 : target, 129)
        end
        UPDATE_HD1.each_with_index do |name, i|
          obj = SlashDisk.read("caller/#{name}.obj")
          obj = SlashDisk.configure(obj, 'DEV2', 'HD1:') if %w[sys fdisk].include?(name)
          add(target, i + 3, 1, name, obj, flags: 1)
        end
      else
        add(16, 4, 3, 'sample', "hello slash\r")
      end
      count = @used
      add(16, 3, 3, 'SLASH.RC', rc)
      finish_system(system, start, count)
    end

    def finish_system(system, start, clusters = @used)
      count = [clusters].pack('v')
      @data[110, 2] = count
      write(start + 128, SlashDisk.configure(system, 'SYS2', @prefix + count), 8192)
    end
  end

  def d88(data)
    disk = "\0".b * 688
    disk[0, 5] = 'slash'
    disk.setbyte(27, 16)
    160.times do |track|
      disk[32 + track * 4, 4] = [disk.bytesize].pack('V')
      16.times do |sector|
        disk << [track / 2, track % 2, sector + 1, 1, 16, 256].pack('C4vx8v')
        # MZ reverses side order and inverts sector bytes.
        offset = ((track ^ 1) * 16 + sector) * 256
        disk << data.byteslice(offset, 256).bytes.map { |v| v ^ 255 }.pack('C*')
      end
    end
    disk[28, 4] = [disk.bytesize].pack('V')
    disk
  end

  # 256-byte records, with 33 sectors before the first partition.
  # :max consumes as much as the next slot can hold.
  def partitions(mib, sizes = nil)
    raise 'Image size must be 1..64 MiB' unless (1..64).cover?(mib)
    free = mib * 4096 - 33
    if sizes.nil?
      # Balance automatic partitions so the last one can also boot.
      count = [4, (free + SECTORS - 1) / SECTORS].min
      base, extra = [free, 4 * SECTORS].min.divmod(count)
      return Array.new(count) { |i| base + (i < extra ? 1 : 0) }
    end
    raise 'Specify 1..4 partitions' unless (1..4).cover?(sizes.size)
    sizes.map do |n|
      raise 'Partition must be 1..16 MiB or max' unless n == :max || (1..16).cover?(n)
      blocks = [n == :max ? free : n * 4096, SECTORS].min
      raise 'Partition exceeds remaining space' unless blocks.between?(27, free)
      free -= blocks
      blocks
    end
  end

  def build(boot, profile, system, mib: 64, sizes: nil)
    raise 'Invalid FS06' unless system[3, 5] == "FS06\x01"
    raise 'Invalid boot device' unless UNITS.include?(boot)
    return d88(Volume.new(boot, system, profile).image) if boot == 'FD1'

    layout = partitions(mib, sizes)
    raise 'Boot partition missing' if boot[-1].to_i > layout.length
    disk = 0.chr.b * (mib * 1024 * 1024)
    disk[768, 16] = "EHSASI 20220510\0"
    start = 33
    layout.each_with_index do |sectors, i|
      unit = "HD#{i + 1}"
      active = unit == boot
      disk[784 + i * 16, 8] = [i + 1 + (active ? 128 : 0), sectors, 1, 0].pack('CnCC') +
                              [start].pack('N')[1, 3]
      disk[start * 256, sectors * 256] = Volume.new(unit, active ? system : nil, profile, sectors: sectors).image
      start += sectors
    end
    disk
  end
end

if $PROGRAM_NAME == __FILE__
  boot = 'HD1'
  profile = 'standard'
  options = {}
  mod = File.join(__dir__, 'fs.bin')
  parser = OptionParser.new do |o|
    o.banner = 'ruby install4.rb OUTPUT [--boot HD1|HD2|HD3|HD4|FD1] [--profile standard|buffer|disk]'
    o.on('--boot UNIT') { |v| boot = v.upcase.delete_suffix(':') }
    o.on('--profile NAME', SlashDisk::PROFILES.keys) { |v| profile = v }
    o.on('--mib N', Integer, 'Image size (1..64 MiB)') { |v| options[:mib] = v }
    o.on('--parts LIST', 'Comma-separated MiB sizes (1..16 or max)') do |v|
      options[:sizes] = v.split(',', -1).map { |n| n == 'max' ? :max : Integer(n, 10) }
    end
    o.on('--module FILE') { |v| mod = v }
  end
  begin
    parser.parse!
    abort parser.to_s unless ARGV.size == 1
    raise 'HDD options require an HD boot drive' if boot == 'FD1' && !options.empty?
    data = SlashDisk.build(boot, profile, File.binread(mod), **options)
    File.open(ARGV.first, 'wbx') { |io| io.write(data) }
    puts "#{Digest::SHA256.hexdigest(data)}  #{ARGV.first}"
  rescue ArgumentError, OptionParser::ParseError, SystemCallError, RuntimeError => e
    abort e.message
  end
end
