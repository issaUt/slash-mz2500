# frozen_string_literal: true
# Validate the generated Z80 update manifests against both actual boot media.
Dir.chdir(ARGV.fetch(0)) do
  require File.expand_path('install4.rb')
  # HD1の後ろを端数まで使う。HD2の長さとHD3の開始位置は下位バイトも保持する。
  raise 'Unexpected sector rounding' unless SlashDisk.partitions(20,[8,:max]) == [32768,49119]
  trial = SlashDisk.build('HD1','standard',File.binread('fs.bin'),mib: 33)
  start = 33
  SlashDisk.partitions(33).each_with_index do |n,i|
    slot = trial[784+16*i,8]
    raise 'Incorrect partition length' unless slot[1,2].unpack1('n') == n
    raise 'Incorrect partition LAD' unless slot[4,4].unpack1('N') == start
    start += n
  end
  raise 'Incorrect image end' unless start*256 == trial.bytesize
  # Enhanced SASI のデータ区画で観測した各境界と、次の1レコードを検査する。
  [[1992,1,26], [1993,2,13], [3984,2,13], [3985,4,7], [7968,4,7],
   [7969,8,4], [15936,8,4], [15937,16,2], [31872,16,2], [31873,32,2],
   [40064,32,2], [49152,32,2], [63744,32,2], [63745,64,2], [65280,64,2]].each do |records, size, first|
    data = SlashDisk::Volume.new('HD2', nil, 'standard', sectors: records).image
    expected = [0, first, first, records / size].pack('CCv2') + "\0"*249 + (size-1).chr
    raise "Invalid data geometry at #{records}" unless data.bytesize == records*256 && data[3840,256] == expected
  end
  d88=File.binread('package/DISK1.d88')
  fd=(0...2560).map do |i|
    d88[704+(i^16)*272,256].bytes.map { |x| x^255 }.pack('C*')
  end.join
  hd=File.binread('package/slash64.hdd',1024*1024,33*256)
  # 試験用の識別欄をFD・HDDの初期状態と各コマンドの両方で検査する。
  second = File.binread('package/DISK2.d88')
  headers = [fd, (0..15).map { |i| second[704+(i^16)*272,256].bytes.map { |b| b^255 }.pack('C*') }.join]
  File.open('package/slash64.hdd','rb') do |disk|
    4.times do |i|
      disk.seek(784 + 16*i + 5)
      start = disk.read(3).bytes.reduce(0) { |v,b| v*256+b }
      raise 'Missing HDD partition' if start < 33
      disk.seek(start*256)
      headers << disk.read(4096)
      next if i.zero?
      # Enhanced SASIのデータ区画。R0、割当表、空のルート8レコードを検査する。
      h = headers.last
      raise "Invalid HD#{i+1} data header" unless h[0,256] == "\x04" + "\0"*255
      map = [0,2,2,1020].pack('CCv2') + "\0"*249 + "\x3f"
      raise "Invalid HD#{i+1} allocation map" unless h[3840,256] == map
      root = ("\0" + "\r"*17 + "\0"*14).b * 8
      root.setbyte(0,128)
      raise "Invalid HD#{i+1} root" unless disk.read(2048) == root * 8
    end
  end
  headers.each_with_index do |h,i|
    raise "Unexpected legacy volume metadata on unit #{i}" unless
      h[96,12]=="\0"*12 && h[112,4]=="\0"*4 && h[3840+200,8]=="\0"*8
  end
  %w[fs.bin caller/format.obj caller/sys.obj caller/iocsinst.obj].each do |path|
    raise "Unexpected legacy volume ID in #{path}" if File.binread(path).match?(/SL4LAB01|FMT4|SFD[56]/n)
  end
  { 'FD1:' => fd, 'HD1:' => hd }.each do |device, image|
    start = image[30,2].unpack1('v')
    raise 'Cursor image mismatch' unless image[(start+124)*256,1024] == File.binread('cursor.bin')
    raise 'Mouse descriptor missing' unless image[start*256+0x1c03+24,4] == 'MZMS'
    entry = image[16*256 + 3*32, 32]
    raise 'Missing startup script' unless entry.start_with?("\x03SLASH.RC\r")
    script = image[entry[30,2].unpack1('v')*256, entry[20,2].unpack1('v')]
    lines = script.split("\r")
    raise "Invalid distribution PATH on #{device}" unless lines.first == "set PATH=#{device}bin/;#{device}smusic/"
    raise "Unexpected format on #{device}" if
      lines.any? { |line| line.match?(/\A\s*format\b/i) }
  end
  %w[uiocs usys].each do |name|
    header,table=File.read(name+'.inc').split("UTABLE:\n")
    devices=header.scan(/ DB ([0-9,]+)/).flatten.join(',').split(',').map(&:to_i).pack('C*')
    raise 'Device metadata' unless devices==[fd,hd].map{|s| s[30,8]+s[110,2]+s[4128,32]}.join
    rows=table.scan(/^ DW ([0-9,]+)/).flatten.map{|line|line.split(',').map(&:to_i)}
    raise 'Missing terminator' unless table.end_with?(" DB 0\n")
    [fd,hd].each_with_index do |s,i|
      start=s[30,2].unpack1('v')
      expected=(start...start+32).to_a+(start+128...start+160).to_a
      if name=='usys'
        krn=s[4158,2].unpack1('v')
        n=(s[4148,2].unpack1('v')+255)/256
        expected+=(start+32...start+128).to_a+(krn...krn+n).to_a
      else
        expected+=(start+124...start+128).to_a
      end
      actual=[]
      rows.each do |fr,hr,len,crc|
        raise 'Transfer size' unless len.between?(256,4096) && len%256==0 && fr%256!=0
        rec=i.zero? ? fr : hr
        actual.concat((rec...rec+len/256).to_a)
        data=s[rec*256,len]
        data[21,6]="\0"*6 if rec==start+128
        sum=65535
        data.each_byte do |byte|
          7.downto(0){|bit|sum=((sum<<1)&65535)^((sum[15]^byte[bit])*0x1021)}
        end
        raise "CRC at sector #{rec}" unless sum==crc
      end
      raise 'Unexpected target sectors' unless actual.sort==expected.sort
    end
  end
  puts 'FD/HD update headers, protected ranges and CRCs OK'
end
