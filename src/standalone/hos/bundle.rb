require_relative 'install4'
require 'json'
require 'csv'
require 'open3'
OUT=ENV.fetch('MEDIA_OUT')
Dir.mkdir(OUT) unless Dir.exist?(OUT)
ZIP=ENV.fetch('PAYLOAD')
DB=JSON.parse(File.read('public.json'))['entries'].to_h{|e|[e['path'],e]}
PLAN=CSV.read('contents.csv',headers:true)
class SlashDisk::Volume
 def fill(which)
  dirs={''=>16}
  dirs['bin']=@data[4190,2].unpack1('v') unless which=='DISK2'
  PLAN.each do |row|
   next unless which=='HD1'||row['media']==which
   path=row['path']
   next if SlashDisk::COMMANDS.any?{|c|path=="bin/#{c}"}
   if %w[bin/iocsinst bin/iocsstat bin/mtest bin/gfxext].include?(path)
    name=File.basename(path)
    d=dirs.fetch('bin')
    slot=(1..63).find{|j|@data.getbyte(d*256+j*32)==0}
    obj=SlashDisk.read("caller/#{name}.obj")
    raise path unless slot && obj.bytesize==Integer(row['bytes'])
    add(d,slot,1,name,obj)
    next
   end
   case path
   when 'bin/z80as','bin/zbasic'
    b=SlashDisk.read("caller/#{File.basename(path)}.obj")
    raise path unless b.size==Integer(row['bytes']) && b[-16,8]=='slashAPP'
    e={'mode'=>1,'load'=>0x4000,'exec'=>0x4000}
   when %r{\Abbc/[A-Z0-9_]+[.]BAS\z},'z80as/HELLO.AS'
    b=SlashDisk.read("package/native4000/#{path}").gsub(/\r?\n/,"\r")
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
    e=DB.fetch(path)
    b,s=Open3.capture2('unzip','-p',ZIP,'slash-0.28/'+e['file'])
    b=b.b
    raise path unless s.success? && Digest::SHA256.hexdigest(b)==e['sha256']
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
     raw=kind==3 ? b.scan(/.{1,254}/mn) : nil
     r=reserve(raw ? raw.size*256 : b.size)
     entry(d,i,kind,name,b.size,r)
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
