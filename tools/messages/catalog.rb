# frozen_string_literal: true
require 'json'
require 'pathname'
require 'tempfile'
require 'digest'
module SlashMessages
 HEADER=16
 ENTRY=8
 MAX_TEXT=160
 def self.compile(document, root:)
  raise ArgumentError,'schema' unless document['schema']==1 && document['encoding']=='Windows-31J'
  domains={};ids={}
  document.fetch('domains').each do |d|
   id=d.fetch('id');name=d.fetch('name')
   raise ArgumentError,'domain collision/range' unless id.is_a?(Integer) && (0..255).cover?(id) && !ids[id] && !domains.key?(name)
   ids[id]=true;domains[name]=id
  end
  keys={}
  rows=document.fetch('messages').map do |m|
   code=m.fetch('code');raise ArgumentError,'code' unless code.match?(/\A[0-9A-F]{4}\z/)
   domain=domains.fetch(m.fetch('domain'));key=[domain,code.to_i(16)]
   raise ArgumentError,'duplicate key' if keys[key];keys[key]=true
   raise ArgumentError,'unreviewed message' unless m['review']=='source-confirmed'
   evidence=m.fetch('evidence');raise ArgumentError,'no evidence' if evidence.empty?
   evidence.each do |e|
    p=root.join(e.fetch('path')).cleanpath
    raise ArgumentError,'evidence path' unless p.to_s.start_with?(root.to_s+'/')
    raise ArgumentError,'stale evidence' unless p.read.include?(e.fetch('contains'))
   end
   text=m.fetch('message');raise ArgumentError,'control character' if text.match?(/[\x00-\x1F\x7F]/)
   bytes=text.encode('Windows-31J').b
   raise ArgumentError,'message length' unless (1..MAX_TEXT).cover?(bytes.bytesize)
   [key,bytes]
  end.sort_by(&:first)
  raise ArgumentError,'too many entries' if rows.size>4095
  text_at=HEADER+ENTRY*rows.size;payload=''.b;index=''.b
  rows.each do |(domain,code),text|
   offset=text_at+payload.bytesize;raise ArgumentError,'offset overflow' if offset>65535
   index << [domain,code].pack('Cv') << [offset&255,(offset>>8)&255,(offset>>16)&255].pack('C3') << [text.bytesize].pack('v')
   payload << text
  end
  total=text_at+payload.bytesize;raise ArgumentError,'catalog too large' if total>65535
  ["SLEM",1,ENTRY,rows.size,text_at,total].pack('a4CCvVV')+index+payload
 end
 def self.atomic_write(path,data)
  path.dirname.mkpath
  Tempfile.create(['errors-','.tmp'],path.dirname.to_s) do |f|
   f.binmode;f.write(data);f.close;File.rename(f.path,path)
  end
 end
 class Reader
  attr_reader :read_count,:read_bytes
  def initialize;@read_count=0;@read_bytes=0;end
  def read(file,offset,length)
   file.seek(offset);value=file.read(length);@read_count+=1;@read_bytes+=value ? value.bytesize : 0
   raise EOFError unless value && value.bytesize==length;value
  end
  def lookup(path,domain,code)
   return nil unless (0..255).cover?(domain) && (0..65535).cover?(code)
   File.open(path,'rb') do |f|
    magic,version,width,count,text_at,total=read(f,0,HEADER).unpack('a4CCvVV')
    return nil unless magic=='SLEM' && version==1 && width==ENTRY && text_at==HEADER+count*ENTRY && total>=text_at && total<=f.size && total<=65535 && count<=4095
    lo=0;hi=count-1
    while lo<=hi
     mid=(lo+hi)/2;e=read(f,HEADER+mid*ENTRY,ENTRY);key=[e.getbyte(0),e.byteslice(1,2).unpack1('v')];compare=key<=>[domain,code]
     if compare==0
      offset=e.getbyte(3)|(e.getbyte(4)<<8)|(e.getbyte(5)<<16);length=e.byteslice(6,2).unpack1('v')
      return nil unless (1..MAX_TEXT).cover?(length) && offset>=text_at && offset+length<=total
      text=read(f,offset,length).force_encoding('Windows-31J');return nil unless text.valid_encoding? && !text.include?("\0")
      return text.encode('UTF-8')
     elsif compare<0;lo=mid+1
     else;hi=mid-1
     end
    end
   end
   nil
  rescue SystemCallError,IOError,EOFError,EncodingError
   nil
  end
 end
end
if $PROGRAM_NAME==__FILE__
 root=Pathname.new(ARGV.fetch(0)).realpath;out=Pathname.new(ARGV.fetch(1));doc=JSON.parse(root.join('data/messages/catalog.json').read)
 binary=SlashMessages.compile(doc,root:root);SlashMessages.atomic_write(out.join('ERRORS.MSG'),binary)
 report={entries:doc['messages'].size,bytes:binary.bytesize,index_bytes:doc['messages'].size*8,header_bytes:16,text_bytes:binary.bytesize-16-doc['messages'].size*8,sha256:Digest::SHA256.hexdigest(binary),runtime_implementation:false}
 SlashMessages.atomic_write(out.join('CATALOG_BUILD.json'),JSON.pretty_generate(report)+"\n")
 puts JSON.generate(report)
end
