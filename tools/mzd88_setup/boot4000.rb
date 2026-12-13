require 'base64'
require 'digest'

# 4000h版の設定は build_stage.rb と同じ原稿から取り込む。
# 入力JSONと6000h版の sub は変更しない。
module Boot4000
  def self.apply(bundle)
    %w[SLASH.CFG SLASH.RC].each do |name|
      matches = bundle.fetch('entries').select { |entry| entry['path'] == name }
      abort "Invalid boot entry: #{name}" unless matches.one? && matches.first['mode'] == 3
      bytes = File.binread(File.expand_path("../../data/boot/#{name}.payload", __dir__))
      abort "Invalid CR text: #{name}" if bytes.include?("\n") || !bytes.end_with?("\r")
      matches.first.merge!('data' => Base64.strict_encode64(bytes),
                           'bytes' => bytes.bytesize, 'sha256' => Digest::SHA256.hexdigest(bytes))
    end
  end
end
