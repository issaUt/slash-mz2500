# 生成直後、書込み後、再起動して削除した後の3枚を、エミュ外から照合する。
require 'tmpdir'
root = File.expand_path('../..', __dir__)
require File.expand_path(ENV.fetch('SLASH_D88_TOOL', '../slash-local/mz2500-tools/mzd88.rb'), root)
abort 'usage: ruby verify_media.rb original.d88 created.d88 deleted.d88' unless ARGV.size == 3

def snapshot(path)
  disk = MZD88::Disk.load(path)
  files = {}
  blocks = (24...40).to_a
  Dir.mktmpdir('fd-check-', ENV['TMPDIR']) do |dir|
    ['/', 'work'].each do |base|
      disk.list_entries(base).each do |_, entry|
        name = base == '/' ? entry.name : "#{base}/#{entry.name}"
        abort "duplicate #{name}" if files.key?(name)
        case entry.mode
        when 15
          abort "unexpected directory #{name}" unless name == 'work'
          blocks.concat((entry.start_record / 2).then { |first| (first...first + 4).to_a })
        when 1, 2, 3, 4
          kind = {3 => :bsd_blocks, 4 => :brd_blocks}.fetch(entry.mode, :linear_blocks)
          blocks.concat(disk.send(kind, entry))
          disk.extract_file(name, "#{dir}/payload")
          data = File.binread("#{dir}/payload")
          abort "short read #{name}" unless data.size == entry.byte_length
          files[name] = [entry.mode, entry.load_addr, entry.exec_addr, data]
        else
          abort "unexpected mode #{entry.mode}"
        end
      end
    end
  end
  used = disk.send(:used_blocks)
  allocated = used.each_index.select { |i| used[i] }.map { |i| i + 24 }
  abort "bitmap mismatch #{path}" unless blocks.sort == allocated
  abort "block count #{path}" unless disk.read_record(15)[2,2].unpack1('v') == allocated.size + 24
  puts "#{File.basename(path)}: #{files.size} files, #{disk.free_blocks} free blocks"
  [files, disk.read_record(15), ([0] + (48..79).to_a).map { |r| disk.read_record(r) }]
end

before, created, deleted = ARGV.map { |path| snapshot(path) }
abort 'boot changed' unless before[2] == created[2]
abort 'deletion or allocation mismatch' unless before == deleted
expected = before[0].dup
{'greet'=>'hello', 'copy'=>'test', 'pic'=>'picture'}.each do |dest, source|
  expected[dest] = expected.fetch(source)
end
log = created[0].fetch('log')
abort 'invalid ls output' unless log.first == 3 && log.last.include?('NAME') && log.last.include?('slashkrn') && log.last.include?('greet')
expected['log'] = expected['work/new'] = log
abort 'unexpected data, attributes or names' unless expected == created[0]
puts 'PASS: OBJ, BSD, BRD, redirection, subdirectory, original files, boot and allocation map'
