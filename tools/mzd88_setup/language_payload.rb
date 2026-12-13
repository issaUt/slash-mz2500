# frozen_string_literal: true
require 'base64'
require 'digest'

# Web側の言語データに旧IOCS処理が残ったまま配布されるのを防ぐ。
module LanguagePayload
  ROOT = File.expand_path('../..', __dir__)
  PATHS = {
    'bin/slang' => File.join(ENV.fetch('BUILD_DIR','.build/modern'),'bin/slang.obj'),
    'bin/fuzzy' => File.join(ENV.fetch('BUILD_DIR','.build/modern'),'bin/fuzzy.obj')
  }.merge(%w[FILEIO FILES GRAPH FLOAT STDIO].to_h { |n|
    ["slang/lib/#{n}.SL", "src/languages/slang/iocs/lib/#{n}.SL"]
  }).freeze

  def self.check(bundle, refresh: false)
    raise '言語の差し替えは local-test 専用です' if refresh && bundle['channel'] != 'local-test'
    languages = bundle.fetch('languages')
    entries = languages.fetch('slang') + languages.fetch('fuzzy')
    entries.each do |e|
      data = Base64.strict_decode64(e.fetch('data'))
      unless data.bytesize == e['bytes'] && Digest::SHA256.hexdigest(data) == e['sha256']
        raise "言語データ破損 #{e['path']}"
      end
    end
    changes = []
    PATHS.each do |name, file|
      found = entries.select { |e| e['path'] == name }
      raise "項目の不足・重複 #{name}" unless found.one?
      e = found.first
      owner = name == 'bin/fuzzy' ? 'fuzzy' : 'slang'
      raise "収録先の不一致 #{name}" unless languages.fetch(owner).include?(e)
      raw = File.binread(File.expand_path(file, ROOT))
      if name.end_with?('.SL')
        attributes = [3, 0, 0]
        raw = raw.gsub(/\r\n?/, "\n").sub(/\n*\z/, "\n").tr("\n", "\r")
        array = raw[/ARRAY BYTE \w+_DRIVER\[\d+\]=\{([^}]+)\}/, 1] or raise "配列なし #{name}"
        binary = [array.scan(/\$([a-fA-F0-9]{2})/).flatten.join].pack('H*')
      else
        attributes = [1, 0x4000, 0x4000]
        raise "ABI不一致 #{name}" unless raw.byteslice(-16, 8) == 'slashAPP'
        binary = raw
      end
      raise "属性不一致 #{name}" unless e.values_at('mode','load','exec') == attributes
      # 旧版と現行版の入口を検査。ライセンスの判定には使わない。
      raise "旧版混入 #{name}" if binary.include?(['DDE5FDE5D9C5D5E5D908F508ED57F5E1'].pack('H*'))
      raise "現行版の入口なし #{name}" unless binary.include?(['ED57F3F5FDE5DDE508F508D9E5D5C5D9ED5B9E05'].pack('H*'))
      changes << [e,raw] unless Base64.strict_decode64(e['data']) == raw
    end
    if !refresh && !changes.empty?
      raise "Web版と正本が不一致 #{changes.map { |e,_| e['path'] }.join(', ')}"
    end
    changes.each do |e,raw|
      e.merge!('data'=>Base64.strict_encode64(raw), 'bytes'=>raw.bytesize, 'sha256'=>Digest::SHA256.hexdigest(raw))
    end
    changes.size
  end
end
