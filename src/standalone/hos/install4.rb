# frozen_string_literal: true
# Optional developer tool. Creates new images from standalone slash binaries.
require 'optparse'
require 'digest'

module SlashDisk
  ROOT = __dir__
  SECTORS = 65_280
  UNITS = %w[HD1 HD2 HD3 HD4 FD1].freeze
  COMMANDS = %w[ls cat mkdir cp mv rm rmdir emconf emstat format drvfile attr algoinst algo].freeze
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
    def initialize(unit, system, profile)
      @prefix = unit + ':'
      @hd = unit.start_with?('HD')
      @cs, @total = @hd ? [64, 1020] : [2, 1280]
      @first = @hd ? (system ? 3 : 1) : 12
      @used = system && !@hd ? 80 : 0
      @data = "\0".b * (@cs * @total * 256)
      @data[96, 12] = 'SL4LAB01' + @prefix
      64.times { |i| entry(16, i, i.zero? ? 128 : 0, '', 0, 0) }
      if system
        install(system, profile)
      else
        add(16, 1, 3, 'label', unit + " volume\r")
      end
    end

    def image
      @data[3840, 6] = [@hd ? 0 : 1, @first, @first + @used, @total].pack('CCv2')
      @used.times { |i| @data.setbyte(3846 + i / 8, (2 << (i % 8)) - 1) }
      @data.setbyte(4095, @cs - 1)
      @data
    end

    private

    def entry(dir, index, kind, name, length, record, flags = 0)
      addr = kind == 1 ? 0x6000 : 0
      @data[dir * 256 + index * 32, 32] =
        [kind, name.ljust(17, "\r"), flags, length, addr, addr, record].pack('Ca17v4x4v')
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

    def add(dir, index, kind, name, data)
      record = reserve(data.bytesize)
      entry(dir, index, kind, name, data.bytesize, record)
      write(record, data, 65_535)
    end

    def install(system, profile)
      start = @hd ? 32 : 24
      @data[0, 13] = "\x01IPLPROslash\r"
      @data[20, 2] = [40_960].pack('v')
      @data[24, 2] = [8192].pack('v')
      @data[30, 2] = [start].pack('v')
      @data[32, 6] = [14, 2, 3, 4, 6, 255].pack('C*')
      @data[48, 7] = [0x34, 14, 0x36, 0x37, 4, 5, 6].pack('C*')
      write(start, SlashDisk.read('boot.bin'), 8192)
      write(start + 32, SlashDisk.read('SLASH.obj'), 24_576)
      add(16, 1, 1, 'slashkrn', SlashDisk.read('SLASHKRN.obj'))
      bin = reserve(2048)
      entry(16, 2, 15, 'bin', 2048, bin, 128)
      %w[bin . ..].each_with_index do |name, i|
        entry(bin, i, i.zero? ? 128 : 15, name, 2048, i == 2 ? 16 : bin, 129)
      end
      rc = "set PATH=#{@prefix}bin/\rset PROMPT=\"$P> \"\r"
      size = PROFILES.fetch(profile)
      rc << "emconf --1m --disk=#{size}\r" if size
      add(16, 3, 3, 'SLASH.RC', rc)
      COMMANDS.each_with_index do |name, i|
        obj = SlashDisk.read("caller/#{name}.obj")
        obj = SlashDisk.configure(obj, 'DEV2', @prefix) if %w[algo algoinst].include?(name)
        add(bin, i + 3, 1, name, obj)
      end
      add(16, 4, 3, 'sample', "hello slash\r")
      count = [@used].pack('v')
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

  def build(boot, profile, system)
    raise 'Invalid FS06' unless system[3, 5] == "FS06\x01"
    raise 'Invalid boot device' unless UNITS.include?(boot)
    return d88(Volume.new(boot, system, profile).image) if boot == 'FD1'

    disk = "\0".b * (64 * 1024 * 1024)
    disk[768, 16] = "EHSASI 20220510\0"
    4.times do |i|
      unit = "HD#{i + 1}"
      active = unit == boot
      start = 33 + i * SECTORS
      disk[784 + i * 16, 8] = [i + 1 + (active ? 128 : 0), 255, 0, 1, 0].pack('C*') +
                              [start].pack('N')[1, 3]
      disk[start * 256, SECTORS * 256] = Volume.new(unit, active ? system : nil, profile).image
    end
    disk
  end
end

if $PROGRAM_NAME == __FILE__
  boot = 'HD1'
  profile = 'standard'
  mod = File.join(__dir__, 'fs.bin')
  parser = OptionParser.new do |o|
    o.banner = 'ruby install4.rb OUTPUT [--boot HD1|HD2|HD3|HD4|FD1] [--profile standard|buffer|disk]'
    o.on('--boot UNIT') { |v| boot = v.upcase.delete_suffix(':') }
    o.on('--profile NAME', SlashDisk::PROFILES.keys) { |v| profile = v }
    o.on('--module FILE') { |v| mod = v }
  end
  begin
    parser.parse!
    abort parser.to_s unless ARGV.size == 1
    data = SlashDisk.build(boot, profile, File.binread(mod))
    File.open(ARGV.first, 'wbx') { |io| io.write(data) }
    puts "#{Digest::SHA256.hexdigest(data)}  #{ARGV.first}"
  rescue OptionParser::ParseError, SystemCallError, RuntimeError => e
    abort e.message
  end
end
