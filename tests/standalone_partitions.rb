# frozen_string_literal: true
require_relative '../src/standalone/hos/install4'

(1..64).each do |mib|
  sectors = SlashDisk.partitions(mib)
  available = mib * 4096 - 33
  raise "count #{mib}" unless sectors.length == (available / 65280.0).ceil.clamp(1,4)
  raise "capacity #{mib}" unless sectors.sum == [available, 4 * 65280].min
  raise "units #{mib}" unless sectors.all? { |s| s.between?(1536, 65280) }
  (1..16).each do |n|
    next if n >= mib && n != 16
    next if mib < 16 && n == 16
    raise "size #{n}" unless SlashDisk.partitions(mib, [n]) == [[n * 16, 255].min * 256]
  end
end
[[0,nil],[65,nil],[8,[]],[64,[1]*5],[10,[10]],[20,[8,12]],[20,[0]],[64,[17]],[5,[:max,1]]].each do |args|
  begin
    SlashDisk.partitions(*args)
  rescue RuntimeError
    next
  end
  raise "accepted #{args.inspect}"
end

# Optional integration check with the assembled boot files in a build directory.
if ARGV.first
  root = File.expand_path(ARGV.first)
  SlashDisk.define_singleton_method(:read) { |p| File.binread(File.join(root,p)) }
  fs = SlashDisk.read('fs.bin')
  [[1,[:max],[4063]], [5,[2,:max],[8192,12255]], [20,[8,:max],[32768,49119]],
   [32,[8,8,:max],[32768,32768,65280]], [64,[16]*4,[65280]*4]].each do |mib, sizes, blocks|
    data = SlashDisk.build("HD#{blocks.size}",'standard',fs,mib: mib,sizes: sizes)
    raise 'length' unless data.size == mib * 1048576
    start = 33
    blocks.each_with_index do |n,i|
      slot = data[784+i*16,16]
      active = i+1 == blocks.size
      raise 'slot' unless slot.unpack('CnCC') == [i+1+(active ? 128 : 0),n,1,0]
      raise 'offset' unless slot[4,4].unpack1('N') == start
      unit = active ? 64 : [1,2,4,8,16,32,64].find { |c| n <= 1992*c }
      raise 'unit' unless data.getbyte(start*256+4095) == unit-1
      raise 'clusters' unless data[start*256+3844,2].unpack1('v') == n/unit
      raise 'boot' unless data[start*256+1,6] == (active ? 'IPLPRO' : 0.chr*6)
      start += n
    end
    raise 'unused entries' unless data[784+16*blocks.size,16*(4-blocks.size)].bytes.all?(&:zero?)
    raise 'tail' unless data[start*256..].bytes.all?(&:zero?)
  end
  puts 'P3, R15, IPL and image lengths OK'
end
puts '1..64 MiB and invalid layouts OK'
