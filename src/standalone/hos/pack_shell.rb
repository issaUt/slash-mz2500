# 8項目ごとのフラグと、12ビット距離・4ビット長の後方参照。
def slash_pack(src)
out=''.b
seen=Hash.new{|h,k| h[k]=[]}
i=0
count=0
while i<src.size
  flag=out.size
  out<<0
  8.times do |bit|
    break if i==src.size
    count=(count||0)+1
    n=1
    distance=0
    seen[src[i,3]].reverse_each do |j|
      break if i-j>4095
      k=3
      k+=1 while k<18 && i+k<src.size && src.getbyte(i+k)==src.getbyte(j+k)
      n,distance=k,i-j if k>n
      break if n==18
    end if i+3<=src.size
    if distance>0
      out.setbyte(flag,out.getbyte(flag)|(1<<bit))
      out<<[distance|((n-3)<<12)].pack('v')
    else
      out<<src.getbyte(i)
    end
    n.times {seen[src[i,3]]<<i; i+=1}
  end
end
if count%8==0
  out<<1
else
  out.setbyte(flag,out.getbyte(flag)|(1<<(count%8)))
end
out<<"\0\0"
out
end
return unless $PROGRAM_NAME==__FILE__
src=File.binread('SLASH.obj')
out=slash_pack(src)
raise 'Packed shell overflow' if out.size>0x37fc || src.size>22016
File.binwrite('shell.lz',out.ljust(0x37fc,0.chr)+'LZ03')
