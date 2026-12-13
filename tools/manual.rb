# 公開原稿からオフライン閲覧用の単一HTMLを生成。原稿は読み取り専用。
require 'cgi'
require 'pathname'
require 'fileutils'
require 'kramdown'
require 'kramdown-parser-gfm'
Dir.chdir(File.expand_path('..', __dir__))
files = Dir['docs/**/*.md'].select { |p| p.match?(%r{^docs/(README.md|FAQ.md|(?:commands|shell|getting-started|languages|development|tutorials|hardware)/.+\.md)$}) }
files.delete('docs/getting-started/QUICKSTART.md')
files.sort_by! { |p| [p=='docs/README.md' ? 0 : 1, p] }
files.concat(Dir['manuals/*.md'].sort_by { |p| [p == 'manuals/README.md' ? 0 : 1, p] })
ids = files.each_with_index.to_h { |p,i| [p,"s#{i}"] }
nav = []
body = files.map do |p|
  md = File.read(p,encoding:'UTF-8')
  title = CGI.escapeHTML(md.lines.first.sub(/^# +/,'').strip)
  nav << %Q(<a href="##{ids[p]}">#{title}</a>)
  content = Kramdown::Document.new(md,input:'GFM',auto_ids:false,syntax_highlighter:nil,hard_wrap:false).to_html
  content.gsub!(/href="([^"]+)"/) do
    ref = Regexp.last_match(1)
    next %Q(href="#{ref}") if ref.start_with?('https://','http://')
    dst = Pathname(File.join(File.dirname(p),ref)).cleanpath.to_s
    %Q(href="##{ids.fetch(dst) { raise "リンク切れ #{p} -> #{ref}" }}")
  end
  %Q(<article id="#{ids[p]}"><a href="#nav">目次へ</a>#{content}</article>)
end
html = File.read('tools/manual.html').sub('<!--NAV-->'){nav.join}.sub('<!--BODY-->'){body.join}
FileUtils.mkdir_p('dist/manual')
File.write('dist/manual/index.html',html)
puts "PASS manual: #{files.length} pages"
