# frozen_string_literal: true
# FD・HDD・ZIP共通。再利用する旧配布物の著作権表示とライセンス本文を保持する。
module MediaNotice
  ROOT = File.expand_path('..', __dir__)
  def self.data
    version = File.read("#{ROOT}/src/slash/VERSION").strip
    kernel = File.read("#{ROOT}/src/slash/kernel/manager/KERNEL_VERSION.INC")
                 .match(/^SLASH_KERNEL_VERSION\s+EQU\s+\$([0-9A-F]{4})\b/i)[1].hex
    text = %w[README.md docs/README.md docs/getting-started/INSTALL.md].map do |path|
      doc = File.read("#{ROOT}/#{path}").gsub("\r\n","\n")
      raise "Check slash version in #{path}" unless doc.lines.first.include?("slash #{version}")
      doc.match(/^## 免責事項\n.*?(?=^## )/m)[0].strip
    end
    raise 'Mismatched disclaimer' unless text.uniq.one?
    template = File.binread("#{ROOT}/src/standalone/hos/notices/NOTICE.TXT")
    _, _, licenses = template.partition("\r")
    raise 'Missing license' unless licenses.include?('WITHOUT WARRANTY')
    heading = "slash #{version} / kernel #{kernel >> 8}.#{kernel & 255}   https://github.com/issaUt/slash-mz2500"
    note = text.first.delete_prefix('## ').gsub("\n","\r")
    "#{heading}\r\r#{note}\r\r".encode('Windows-31J').b + licenses
  end
end
File.binwrite(ARGV.fetch(0), MediaNotice.data) if __FILE__ == $PROGRAM_NAME
