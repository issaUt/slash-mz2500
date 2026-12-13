# frozen_string_literal: true
require 'json'
require 'pathname'
require 'fileutils'
require_relative 'messages/catalog'

# slash用：コマンド本体と独立して、配布必須の英語メッセージ表を生成する。
root=Pathname.new(__dir__).parent
out=Pathname.new(ENV.fetch('BUILD_DIR',root.join('.build/modern').to_s)).join('bin/ERRORS.MSG')
FileUtils.mkdir_p(out.dirname)
data=SlashMessages.compile(JSON.parse(root.join('data/messages/catalog.json').read),root:root)
SlashMessages.atomic_write(out,data)
puts "PASS message catalog #{data.bytesize} bytes"
