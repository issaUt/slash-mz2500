require 'minitest/autorun'
require_relative 'bootstrap_image'
class BootstrapImageTest < Minitest::Test
 def test_roundtrip_page_boundaries
  ["\0"*8192,'X'*8192,'A'+"\0"*16+'B',"\0"*16+'A',"A\0B",(0..255).to_a.pack('C*')*32].each do |image|
   assert_equal image.b.ljust(8192,"\0"),BootstrapImage.unpack(BootstrapImage.pack(image))
  end
 end
 def test_reject_invalid_size
  ['',"\0"*8193].each{|image|assert_raises(RuntimeError){BootstrapImage.pack(image)}}
 end
 def test_reject_truncated_trailing_or_overlapping_segments
  ["\x01",[1,0].pack('vv'),"\0\0X",[1,8192].pack('vv')+"A\0\0",[2,1].pack('vv')+'AA'+[1,0].pack('vv')+"B\0\0"].each{|blob|assert_raises(RuntimeError){BootstrapImage.unpack(blob)}}
 end
end
