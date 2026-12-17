# frozen_string_literal: true
# 配布媒体からBRD索引をたどり、カーネルと同じ32バイト長で元データと照合する。
require 'csv'
require 'digest'
require 'json'
require 'date'
Dir.chdir(ARGV.fetch(0)) do
  db = JSON.parse(File.read(ENV.fetch('SLASH_ROOT')+'/samples/smusic/tracks.json')).to_h{|t|['smusic/testdata/'+t.fetch('file'),t]}
  db['bin/ERRORS.MSG']={'mode'=>4,'sha256'=>Digest::SHA256.file(ENV.fetch('SLASH_BUILD')+'/bin/ERRORS.MSG').hexdigest}
  require File.expand_path('install4.rb')
  images = {'HD1'=>File.binread('package/slash64.hdd',65280*256,33*256)}
  %w[DISK1 DISK2].each do |name|
    d = File.binread("package/#{name}.d88")
    images[name] = (0...2560).map { |i| d[704+(i^16)*272,256].bytes.map { |x| x^255 }.pack('C*') }.join
  end
  # ディレクトリや曲データを含む全実ファイルを、配布イメージから直接検査する。
  dates = {}
  images.each do |medium,disk|
    expected_objs = CSV.read('contents.csv',headers:true).select{|r| medium=='HD1'||r['media']==medium}.map{|r|r['path']}.grep(%r{\A(bin|smusic)/[^/]+\z}) - ['bin/ERRORS.MSG']
    seen = {}
    count = 0
    walk = lambda do |record,dir|
      raise "directory loop: #{dir}" if seen[record]
      seen[record] = true
      disk[record*256,2048].scan(/.{32}/mn).each do |e|
        mode = e.getbyte(0)
        next if mode == 0 || mode >= 128
        name = e[1,17].split("\r").first
        next if %w[. ..].include?(name)
        path = dir.empty? ? name : "#{dir}/#{name}"
        if path.start_with?('smusic/MMLC.B')
          expected_objs.delete(path)
          rec=e[30,2].unpack1('v')
          raw=''.b
          33.times do
            sector=disk[rec*256,256]
            raw << sector[0,254]
            rec=sector[254,2].unpack1('v')
          end
          raise path unless mode==3 && e[20,2].unpack1('v')==8192 && raw[0,8192]==File.binread("#{ENV.fetch('SLASH_BUILD')}/#{path}")
        elsif expected_objs.delete(path)
          local = "caller/#{name}.obj"
          obj = File.binread(File.file?(local) ? local : "#{ENV.fetch('SLASH_BUILD')}/#{path}.obj")
          if %w[algo algoinst fdisk sys format].include?(name)
            obj = SlashDisk.configure(obj,'DEV2',medium=='HD1' ? 'HD1:' : 'FD1:')
          end
          n = e[20,2].unpack1('v')
          start = e[30,2].unpack1('v')*256
          raise "#{medium} stale command #{path}" unless mode==1 && n==obj.size && disk[start,n]==obj
        end
        if path == 'NOTICE.TXT'
          expected = File.binread(path)
          length = e[20,2].unpack1('v')
          rec = e[30,2].unpack1('v')
          raw = ''.b
          raise 'NOTICE format' unless mode == 3 && length == expected.bytesize
          while raw.size < length
            sector = disk[rec*256,256]
            raw << sector[0,254]
            rec = sector[254,2].unpack1('v')
          end
          raise "#{medium} NOTICE mismatch" unless raw[0,length] == expected
        end
        # ls と同じ形式に展開し、BCD不正値・空日時・FD/HD間の相違を検出。
        y,m,d,t = e[26,4].unpack('C4')
        fields = [y,m>>3,((m&7)<<3)|(d>>5),((d&31)<<1)|(t>>7),t&127]
        raise "#{medium} invalid BCD: #{path}" if fields.any? { |b| (b&15)>9 || (b>>4)>9 }
        year,month,day,hour,minute = fields.map { |b| (b>>4)*10+(b&15) }
        raise "#{medium} invalid date: #{path}" unless Date.valid_date?(2000+year,month,day) && hour<24 && minute<60
        unless mode == 15
          dates[path] ||= fields
          raise "#{medium} timestamp mismatch: #{path}" unless dates[path] == fields
        end
        protected = path.start_with?("smusic/MMLC.B") || path == "bin/ERRORS.MSG" || mode == 1 && (%w[bin smusic].include?(dir) || %w[SLASH slashkrn].include?(path))
        raise "#{medium} lock mismatch: #{path}" unless e.getbyte(18).odd? == protected
        count += 1 if protected
        walk.call(e[30,2].unpack1('v'),path) if mode == 15
      end
    end
    walk.call(16,'')
    raise "#{medium} missing commands: #{expected_objs}" unless expected_objs.empty?
    puts "#{medium} verified #{count} protected files"
  end
  raise 'Missing timestamps' if dates.empty?
  puts "Verified #{dates.size} file timestamps"
  checked = []
  CSV.foreach('contents.csv', headers:true) do |row|
    path = row['path']
    spec = db[path]
    next unless spec && spec['mode']==4
    [row['media'],'HD1'].each do |medium|
      disk = images.fetch(medium)
      rec = 16
      entry = nil
      path.split('/').each do |name|
        entry = disk[rec*256,2048].scan(/.{32}/mn).find { |e| e.getbyte(0)!=0 && e[1,17].split("\r").first==name }
        raise "#{medium} missing #{path}" unless entry
        rec = entry[30,2].unpack1('v')
      end
      n = Integer(row['bytes'])
      raise "#{path} metadata" unless entry.getbyte(0)==4 && entry[20,2].unpack1('v')==(n+31)/32
      index = disk[rec*256,256].unpack('v128')
      blocks = index.take_while(&:positive?)
      raise "#{path} index" unless blocks.size==(n+4095)/4096 && index.drop(blocks.size).all?(&:zero?)
      data = blocks.map { |r| disk[r*256,4096] }.join
      raise "#{path} data" unless Digest::SHA256.hexdigest(data[0,n])==spec['sha256'] && data[n..].bytes.all?(&:zero?)
      checked << path
      puts "#{medium} #{path} BRD OK"
    end
  end
  raise 'Missing BRD samples' unless %w[bin/ERRORS.MSG smusic/testdata/BWV846.SMI smusic/testdata/MONITOR.SMI].all? { |p| checked.count(p)==2 }
end
