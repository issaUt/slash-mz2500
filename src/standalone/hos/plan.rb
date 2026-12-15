# Build the transfer manifest from the same layouts as the release media.
require_relative 'install4'
module SlashDisk
  def self.read(path)
    return "DEV2HD1:".b.ljust(7936,"\0") if path=='caller/sys.obj'
    File.binread(File.join(ROOT,path))
  end
end
def word(s,o)
  s[o,2].unpack1('v')
end
def volume(unit)
  SlashDisk::Volume.new(unit,SlashDisk.read('fs.bin'),'standard').image
end
def entry(s,d,i)
  p=d*256+i*32
  [word(s,p+30),word(s,p+20)]
end
def manifest(s,first)
  blocks=[[first,40960,0]]
  bin=entry(s,16,2).first
  blocks << [*entry(s,16,1),0]
  SlashDisk::COMMANDS.each_with_index do |name,i|
    r,n=entry(s,bin,i+3)
    pos=0
    if %w[algo algoinst fdisk sys format].include?(name)
      pos=name=='sys' ? -1 : s[r*256,n].index('DEV2')+4
    end
    blocks<<[r,n,pos]
  end
  blocks
end
def db(bytes)
  bytes.bytes.each_slice(24){|a| puts ' DB '+a.join(',')}
end
def metadata(s,hd)
  bin=entry(s,16,2).first
  rc=entry(s,16,3).first
  sample=entry(s,16,4).first
  puts hd ? 'HDMETA:' : 'FDMETA:'
  ([15]+(16..23).to_a+(bin..bin+7).to_a+[rc,sample,0]).each do |r|
    puts " DW #{r}"
    b=s[r*256,256]
    i=0
    while i<256
      if b.getbyte(i)==0
        i+=1
        next
      end
      j=i+1
      j+=1 while j<256 && j-i<250 && b[j,4]!="\0"*4
      puts " DB #{j-i},#{i}"
      db(b[i...j])
      i=j
    end
    puts ' DB 0'
  end
  puts ' DW 65535'
end
f=volume('FD1')
h=volume('HD1')
puts "FDCOUNT EQU #{word(f,110)}","HDCOUNT EQU #{word(h,110)}"
puts 'TRANSFERS:'
manifest(f,24).zip(manifest(h,32)).each_with_index do |(a,b),i|
  raise if a[1..]!=b[1..]
  # Device and protected cluster count in the filesystem module.
  pos=i==0 ? 128*256+SlashDisk.read('fs.bin').index('SYS2')+4 : a[2]
  off=0
  while off<a[1]
    n=[4096,a[1]-off].min
    patch='0'
    patch='SOURCE-6000H' if pos==-1 && off==0
    patch=(pos-off).to_s if pos>0 && pos>=off && pos<off+n
    puts " DW #{a[0]+off/256},#{b[0]+off/256},#{n},#{patch}"
    puts " DB #{i==0 && patch!='0' ? 6 : 4}"
    off+=4096
  end
end
puts ' DW 0'
metadata(f,false)
metadata(h,true)
# Both update commands use the same boot layout and per-chunk checksums.
def crc16(buf)
  buf.bytes.reduce(0xffff) do |crc, byte|
    crc ^= byte << 8
    8.times { crc = ((crc << 1) ^ (crc[15] == 1 ? 0x1021 : 0)) & 65535 }
    crc
  end
end
def update_plan(f,h,full)
  [['UFDINFO',f],['UHDINFO',h]].each do |name,data|
    puts name+':'
    db(data[30,8]+data[110,2]+data[4128,32])
  end
  puts 'UTABLE:'
  fk,n=entry(f,16,1)
  hk,m=entry(h,16,1)
  raise unless n==m
  blocks=[[24,32,8192],[152,160,8192]]
  # IOCS-only updates also need the last four sectors of the shell slot.
  if full
    blocks += [[56,64,24576],[fk,hk,((n+255)/256)*256]]
  else
    blocks << [148,156,1024]
  end
  blocks.reverse_each do |fr,hr,len|
    (0...len).step(4096) do |off|
      size=[len-off,4096].min
      a=f[fr*256+off,size]
      b=h[hr*256+off,size]
      if fr==152 && off.zero?
        raise unless a[17,4]=='SYS2'
        a[21,6]=b[21,6]="\0"*6
      end
      raise unless a==b
      puts " DW #{fr+off/256},#{hr+off/256},#{size},#{crc16(a)}"
    end
  end
  puts ' DB 0'
end
[false,true].each do |full|
  File.open(full ? 'usys.inc' : 'uiocs.inc','w') do |io|
    original=$stdout
    begin
      $stdout=io
      update_plan(f,h,full)
    ensure
      $stdout=original
    end
  end
end

