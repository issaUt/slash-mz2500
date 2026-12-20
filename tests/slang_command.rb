# frozen_string_literal: true
# ruby tests/slang_command.rb 出力ディレクトリ
require 'fileutils'
require_relative '../tools/build_app_command'
root=File.expand_path('..',__dir__)
out=File.expand_path(ARGV.fetch(0))
FileUtils.mkdir_p(out)
config={'source'=>'tests/slang/LARGEAPP.SL','path'=>'large','app_blocks'=>3}
build_app_command(root,config,out+'/large',%w[src/sdk/cross src/sdk/native])
raise 'expected code beyond 16 KB' unless File.size(out+'/large.obj').between?(16385,24576)
