# frozen_string_literal: true
# slash用：4000h版だけA4引数と連続RAM宣言を使う。生成ASMとOBJは書き換えない。
def build_app_command(root, entry, out, includes)
  count = entry.fetch('app_blocks')
  raise 'app_blocks must be 1..6' unless count.is_a?(Integer) && (1..6).cover?(count)
  compiler = ENV.fetch('SLASH_COMPILER')
  paths = ['src/sdk/cross/app4000', *includes].map { |dir| File.join(root, dir) }
  paths << File.dirname(File.join(root, entry.fetch('source')))
  paths << File.join(compiler, 'include')
  profile = 'slash-command'
  args = [ENV.fetch('SLANGC', 'slangc'), '-E', profile, '-L', root+'/src/slash/runtime']
  paths.each { |dir| args += ['-I', dir] }
  args += ['-o', out+'.ASM', File.join(root,entry.fetch('source'))]
  raise "SLANG failed: #{out}" unless system(*args, chdir: compiler)

  # WORKのORGより前、コード直後にフッターを配置する。
  unit = out+'.app.asm'
  # slash用：連続確保したコード直後のRAMだけを、FILEサービスの作業窓へ移す。
  windows = entry.fetch('app_work_windows',[])
  code = count - windows.size
  raise 'Invalid work windows' unless code >= 1 && windows == windows.uniq.sort &&
    windows.all? { |w| w.is_a?(Integer) && w.between?(2+code,7) }
  swaps = ((2+code)...(2+count)).to_a - windows
  targets = windows.select { |w| w >= 2+count }
  pairs = swaps.zip(targets)
  layout = pairs.each_with_index.map { |(a,b),i| "APP_PAIR#{i} EQU #{256*a+b}" }
  File.write(unit, <<~ASM)
     #{layout.join("\n")}
     INCLUDE "#{File.basename(out)}.ASM"
     ORG SLANG_PROG_END
     DB "slashAPP",1,2
     DW 4000H
     DB #{count},0,0,0
  ASM
  asm = [ENV.fetch('AILZ80ASM','AILZ80ASM'), '-f','-i',unit,'-bin',out+'.obj',
         '-sym',out+'.sym','-lst',out+'.lst','-ips',*paths]
  raise "Assembly failed: #{out}" unless system(*asm, chdir: File.dirname(out))
  sym = File.read(out+'.sym').scan(/^([0-9A-F]+) (\w+)$/).to_h { |v,n| [n,v.hex] }
  data = File.binread(out+'.obj')
  footer = 'slashAPP'.b + [1,2,0x4000,count,0].pack('CCvvv')
  last = 0x4000 + data.bytesize
  limit = windows.empty? ? 0x4000 + count * 8192 : 0xf000
  unless windows.empty?
    raise "FILE layout: #{out}" unless windows.last==7 && sym.fetch('__WORK__')==0xe000 &&
      last <= 0x4000 + code*8192 && sym.key?('APP_SWAP') == !pairs.empty?
  end
  raise "Invalid slashAPP: #{out}" unless data.end_with?(footer) && last == sym.fetch('SLANG_PROG_END') + 16
  raise "Code or WORK exceeds declaration: #{out}" unless last <= sym.fetch('__WORK__') &&
    sym.fetch('__WORK__') < sym.fetch('__WORKEND__') && sym.fetch('__WORKEND__') <= limit
  # ls・rmは窓7のE700hからHOST名、E800hからIOCS一覧を使用する。
  if sym['SDIR_BUFFER'] == 0xe800
    raise "Directory work overlaps variables: #{out}" if sym.fetch('__WORKEND__') > 0xe700
  end
  yield sym if block_given?
  puts "PASS slashAPP #{entry.fetch('path')} #{data.bytesize} bytes, #{count} blocks"
end
