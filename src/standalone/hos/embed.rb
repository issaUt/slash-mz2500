data=File.binread('format-base.obj')
raise 'unexpected base command' unless data.size.between?(16,0x1e00) && data[-16,8]=='slashCMD'
# Blocks are a byte count and literal bytes, or 0x80 + length and
# the absolute address of a prior run in the C000h staging buffer.
out = ''.b
literal = ''.b
flush = lambda do
  unless literal.empty?
    out << literal.size << literal
    literal.clear
  end
end
i = 0
while i < data.size
  n = 4
  pos = nil
  while n <= 127 && i+n <= data.size
    at = data[0,i].index(data[i,n])
    break unless at
    pos = at
    n += 1
  end
  if pos
    flush.call
    out << (128+n-1) << [0xc000+pos].pack('v')
    i += n-1
  else
    literal << data.getbyte(i)
    i += 1
    flush.call if literal.size == 127
  end
end
flush.call
out << 0
File.open('embed.inc','w'){|f|f.puts "EMSIZE EQU #{data.size}";out.bytes.each_slice(24){|a|f.puts ' DB '+a.join(',')}}
