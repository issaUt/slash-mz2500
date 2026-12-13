require 'json'
require 'digest'
require 'base64'
require_relative 'boot4000'
b=JSON.parse(File.read(ARGV.fetch(0)))
Boot4000.apply(b)
abort unless b['version'].match?(/\A\d+\.\d+(?:\.\d+)?\z/)
puts "#define VERSION \"#{b['version']}\""
ids={}
%w[basic sub commands].each do |mode|
  [false,true].each do |std|
    files=mode=='basic' ? b['entries'].dup : (mode=='sub' ? b['sub'].dup : [])+b['entries'].select{|e|e['path'].start_with?('bin/')}
    files.concat(b['languages'].values.flatten) if std && mode=='basic'
    files.concat(b['optional']) if std
    files.reject! { |e| e['path']=='bin/sys' } if mode=='sub'
    dirs=files.flat_map{|e|a=e['path'].split('/');(1...a.size).map{|i|a.first(i).join('/')}}.uniq
    dirs=dirs.group_by{|d|d.count('/')}.sort.flat_map(&:last)
    items=files.select{|e|e['path']=='SLASHBOOT'}+dirs.map{|d|{'path'=>d,'mode'=>15}}+files.reject{|e|e['path']=='SLASHBOOT'}
    lines=items.map do |e|
      path=e['path']
      abort if path.size>=512||path.split('/').any?{|s|s.size>16||!s.match?(/\A[\w.+ -]+\z/)}
      ptr='NULL'
      if e['mode']!=15
        data=Base64.strict_decode64(e['data'])
        abort unless data.size==e['bytes']&&data.size<=65535&&Digest::SHA256.hexdigest(data)==e['sha256']
        ptr=ids[e['sha256']]||="asset#{ids.size}"
        unless (@seen||={})[ptr]
          puts "static const unsigned char #{ptr}[]={"
          data.bytes.each_slice(32){|row|puts row.join(',')+','}
          puts "0};"
          @seen[ptr]=true
        end
      end
      "{\"#{path}\",#{e['mode']},#{e['bytes']||0},#{e['load']||0},#{e['exec']||0},#{ptr}},"
    end
    puts "static const Item #{mode}_#{std ? 'standard':'base'}[]={",lines,"{0}};"
  end
end
