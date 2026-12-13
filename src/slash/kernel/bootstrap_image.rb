# frozen_string_literal: true
module BootstrapImage
  def self.pack(data)
    data=data.b
    raise 'image size' unless data.bytesize.between?(1,8192)
    result=''.b;at=0
    data.to_enum(:scan,/\x00{16,}/n).each do
      run=Regexp.last_match
      first=run.begin(0)
      result<<[first-at,at].pack('vv')<<data.byteslice(at,first-at) if first>at
      at=run.end(0)
    end
    result<<[data.bytesize-at,at].pack('vv')<<data.byteslice(at..) if at<data.bytesize
    result<<"\0\0"
  end
  def self.unpack(blob,size=8192)
    blob=blob.b;result="\0".b*size;at=0;previous=0
    loop do
      raise 'missing terminator' if at+2>blob.bytesize
      count=blob.byteslice(at,2).unpack1('v');at+=2
      if count==0
        raise 'trailing data' unless at==blob.bytesize
        return result
      end
      raise 'short segment' if at+2+count>blob.bytesize
      offset=blob.byteslice(at,2).unpack1('v');at+=2
      raise 'segment range' if offset<previous || offset+count>size
      result[offset,count]=blob.byteslice(at,count);at+=count;previous=offset+count
    end
  end
end
