# frozen_string_literal: true
# 専用FDの起動対象。アドレスはOBJのディレクトリだけに記録する。
require_relative 'install4'
require_relative 'pack_shell'

input, load_str, exec_str, output = ARGV
name = File.basename(input).sub(/\.(obj|bin)\z/i, '')
abort 'Use a 1-17 byte ASCII file name (letters, digits, dot, underscore, hyphen)' unless
  name.match?(/\A[A-Za-z0-9_][A-Za-z0-9_.-]{0,16}\z/)
def address(text)
  abort "Invalid hex address: #{text}" unless text.match?(/\A(?:0x)?[0-9a-f]{1,4}h?\z/i)
  Integer(text.delete_suffix('h').delete_suffix('H'), 16)
end
load = address(load_str)
exec = address(exec_str)
bytes = File.binread(input)
abort 'OBJ must fit in 4000h-FFFFh' unless load >= 0x4000 && bytes.size.between?(1, 0x10000 - load)
abort 'EXEC must be inside the loaded OBJ' unless (load...(load + bytes.size)).cover?(exec)

# シェル展開領域には起動名のみを渡す。アプリ本体は通常のOBJとして格納する。
File.binwrite('shell.lz', slash_pack("FD1:#{name}\0".b).ljust(0x37fc, "\0") + 'LZ03')
disk = SlashDisk::Volume.new('FD1', SlashDisk.read('fs.bin'), 'standard',
                             program: [name, bytes, load, exec])
image = SlashDisk.d88(disk.image)
File.open(output, 'wbx') { |f| f.write(image) }
puts format('%s: %s OBJ %d bytes LOAD=%04X EXEC=%04X', output, name, bytes.size, load, exec)
