require_relative 'install4'
require 'json'
require 'csv'
require 'open3'
require 'time'
OUT=ENV.fetch('MEDIA_OUT')
Dir.mkdir(OUT) unless Dir.exist?(OUT)
PLAN=CSV.read('contents.csv',headers:true)
ROOT=ENV.fetch('SLASH_ROOT')
BUILD=ENV.fetch('SLASH_BUILD')
TRACKS=JSON.parse(File.read("#{ROOT}/samples/smusic/tracks.json")).to_h{|t|[t.fetch('file'),t]}
class SlashDisk::Volume
 # BRDの長さは32バイト単位。先頭レコードには4KiBごとの本文位置を格納する。
 def add_brd(dir, slot, name, bytes, stamp, flags)
  raise "Invalid BRD size: #{name}" unless bytes.size.between?(1,128*4096)
  index=reserve(256)
  blocks=((bytes.size+4095)/4096).times.map do |j|
   rec=reserve(4096)
   write(rec,bytes.byteslice(j*4096,4096),4096)
   rec
  end
  write(index,blocks.pack('v*'),256)
  write(index+1,"\xBF".b*256,256) unless @hd
  entry(dir,slot,4,name,(bytes.size+31)/32,index,flags,stamp)
 end

 def fill(which)

  dirs={''=>16}
  dirs['bin']=@data[4190,2].unpack1('v') unless which=='DISK2'
  PLAN.each do |row|
   next unless which=='HD1'||row['media']==which
   path=row['path']
   next if SlashDisk::COMMANDS.any?{|c|path=="bin/#{c}"}
   if %w[bin/iocsstat bin/mtest bin/mv].include?(path)
    name=File.basename(path)
    d=dirs.fetch('bin')
    slot=(1..63).find{|j|@data.getbyte(d*256+j*32)==0}
    obj=SlashDisk.read("caller/#{name}.obj")
    raise path unless slot && obj.bytesize==Integer(row['bytes'])
    add(d,slot,1,name,obj,flags: 1)
    next
   end
   stamp=SlashDisk::BUILD_TIME
   case path
   when 'NOTICE.TXT'
    b=SlashDisk.read(path)
    raise path unless b.bytesize==Integer(row['bytes'])
    e={'mode'=>3}
   when 'bin/z80as','bin/zbasic'
    b=SlashDisk.read("caller/#{File.basename(path)}.obj")
    raise path unless b.size==Integer(row['bytes']) && b[-16,8]=='slashAPP'
    e={'mode'=>1,'load'=>0x4000,'exec'=>0x4000}
   when %r{\Abbc/[A-Z0-9_]+[.]BAS\z},'z80as/HELLO.AS'
    b=SlashDisk.read("package/native4000/#{path.split("/").first}/#{path}").gsub(/\r?\n/,"\r")
    raise path unless b.size==Integer(row['bytes'])
    e={'mode'=>3}
   when 'samples/mdraw'
    b=SlashDisk.read('caller/mdraw.obj')
    raise path unless b.size<=8192 && b[-16,8]=='slashCMD' && b.getbyte(-8)==6
    e={'mode'=>1,'load'=>0x6000,'exec'=>0x6000}
   when 'samples/MDRAW.SL'
    b=SlashDisk.read('MDRAW.SL').gsub(/\r?\n/,"\r")
    e={'mode'=>3}
   else
    case path
    when %r{\Asmusic/MMLC\.B[0-6]\z}
     b=File.binread("#{BUILD}/#{path}")
     raise path unless b[-64,8]=='MMLC2BLK' && b.getbyte(-54)==path[-1].to_i
     e={'mode'=>3}
    when 'bin/ERRORS.MSG'
     b=File.binread("#{BUILD}/#{path}")
     e={'mode'=>4}
    when %r{\A(?:bin|smusic)/[^/]+\z}
     b=File.binread("#{BUILD}/#{path}.obj")
     addr={'slashCMD'=>0x6000,'slashAPP'=>0x4000}.fetch(b[-16,8])
     e={'mode'=>1,'load'=>addr,'exec'=>addr}
    when %r{\Asmusic/testdata/}
     e=TRACKS.fetch(name=File.basename(path))
     b=File.binread("#{ROOT}/samples/smusic/#{name}")
     raise path unless Digest::SHA256.hexdigest(b)==e.fetch('sha256')
    when %r{\A(?:slang|fuzzy)/}
     src=path.start_with?('slang/lib/') ? "src/languages/slang/iocs/lib/#{File.basename(path)}" : "samples/languages/#{path}"
     b=File.binread("#{ROOT}/#{src}").gsub(/\r?\n/,"\r")
     e={'mode'=>3}
    else
     raise "No build source: #{path}"
    end
    raise "#{path}: #{b.size} bytes" unless b.size==Integer(row['bytes'])
   end
   raise path if path.start_with?('samples/') && b.size!=Integer(row['bytes'])
   parent=''
   path.split('/').each do |name|
    d=dirs.fetch(parent)
    p=[parent,name].reject(&:empty?).join('/')
    parent=p
    next if dirs[p]
    i=(1..63).find{|j|@data.getbyte(d*256+j*32)==0}
    raise p unless i && name.bytesize<=17
    if p!=path
     r=dirs[p]=reserve(2048)
     entry(d,i,15,name,2048,r,128)
     [name,'.','..'].each_with_index{|n,k|entry(r,k,k==0 ? 128 : 15,n,2048,k==2 ? d : r,129)}
    else
     kind=e['mode']
     stamp=SlashDisk.command_time(path,b) if kind==1
     locked = path.start_with?("smusic/MMLC.B") || path == "bin/ERRORS.MSG" || (kind == 1 && %w[bin smusic].include?(File.dirname(path)))
     if kind==4
      add_brd(d,i,name,b,stamp,locked ? 1 : 0)
      next
     end
     raw=kind==3 ? b.scan(/.{1,254}/mn) : nil
     r=reserve(raw ? raw.size*256 : b.size)
     entry(d,i,kind,name,b.size,r,locked ? 1 : 0,stamp)
     @data[d*256+i*32+22,4]=[e['load']||0,e['exec']||0].pack('vv')
     body=raw ? raw.each_with_index.map{|a,j|a.ljust(254,"\0")+[r+j+1].pack('v')}.join : b
     write(r,body,65535)
    end
   end
  end
  puts "#{which} free #{(@total-@first-@used)*@cs/4} KiB"
  image
 end
end
fs=File.binread('fs.bin')
hd=SlashDisk.build('HD1','standard',fs)
hd[33*256,65280*256]=SlashDisk::Volume.new('HD1',fs,'standard',music: true).fill('HD1')
File.binwrite(OUT+'/slash64.hdd',hd)
%w[DISK1 DISK2].each_with_index{|n,i|File.binwrite(OUT+'/'+n+'.d88',SlashDisk.d88(SlashDisk::Volume.new("FD#{i+1}",i==0 ? fs : nil,'standard',music: i.zero?).fill(n)))}
CSV.open(OUT+'/contents.csv','wb'){|c|c<<%w[media path bytes];PLAN.each{|r|c<<r.fields.first(3)}}
