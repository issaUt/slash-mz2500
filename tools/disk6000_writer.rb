# frozen_string_literal: true
require 'json'
require 'digest'
require 'tmpdir'
require 'fileutils'

# 開発環境とWindowsキットで同じ生成・全件読戻し処理を使う。
def write_disk6000(inputs, out, version)
  # 全件照合が済むまで、従来の配布ファイルには触れない。
  FileUtils.mkdir_p(out)
  Dir.mktmpdir('.disk-',out) do |stage|
    disk=MZD88::Disk.blank(title:"BASIC SLASH #{version}")
    dirs=%w[bin smusic smusic/testdata]
    dirs.each{|dir|disk.make_directory(dir)}
    inputs.each do |name,(file,m)|
      disk.add_file(file,disk_name:name,mode:m[:mode],load_addr:m[:load],exec_addr:m[:exec])
    end
    image='BASIC_SLASH.D88'
    disk.save(stage+'/'+image)
    check=MZD88::Disk.load(stage+'/'+image)
    (['.']+dirs).each do |dir|
      expected=(inputs.keys+dirs).select{|f|File.dirname(f)==dir}.map{|f|File.basename(f)}
      names=check.list_entries(dir=='.' ? '/' : dir).map{|_,e|e.name}
      raise "directory mismatch: #{dir}" unless names.sort==expected.sort
    end
    inputs.each do |name,(file,m)|
      e=check.find_entry(name).last
      raise "metadata mismatch: #{name}" unless [e.mode,e.load_addr,e.exec_addr]==m.values_at(:mode,:load,:exec)
      check.extract_file(name,stage+'/readback')
      raw=File.binread(stage+'/readback')
      size=m[:bytes]
      expected=m[:mode]==4 ? (size+31)/32*32 : size
      raise "readback mismatch: #{name}" unless raw.size==expected && raw[0,size]==File.binread(file) && raw[size..].bytes.all?(&:zero?)
    end
    data={version:version,data_only:true,entries:inputs.values.map(&:last)}
    File.write(stage+'/MANIFEST.json',JSON.pretty_generate(data)+"\n")
    names=[image,'MANIFEST.json']
    File.write(stage+'/SHA256SUMS',names.map{|n|Digest::SHA256.file(stage+'/'+n).hexdigest+'  '+n+"\n"}.join)
    (names+['SHA256SUMS']).each{|n|File.rename(stage+'/'+n,out+'/'+n)}
    puts "PASS #{inputs.size} files: #{out}/#{image}"
  end
end
