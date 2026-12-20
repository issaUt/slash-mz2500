#!/usr/bin/env ruby
require 'json'
require 'fileutils'
root=File.expand_path('..',__dir__)
name=ARGV.shift||raise('Specify command name')

# slash用：標準コマンドの一覧からビルド対象を選ぶ。
catalog=JSON.parse(File.read(root+'/build-config/commands.json'))
entry=(catalog.fetch('commands')).find{|c|c['name']==name}||raise('Unknown command: '+name)

out=File.expand_path(ENV.fetch('BUILD_DIR',root+'/.build/modern'))+'/'+entry.fetch('path')
FileUtils.mkdir_p(File.dirname(out))
if %w[asm app].include?(entry['kind'])
 build=File.expand_path(ENV.fetch('BUILD_DIR',root+'/.build/modern'))
 FileUtils.mkdir_p(build+'/engines');FileUtils.mkdir_p(build+'/assets')
 args=[ENV.fetch('AILZ80ASM','AILZ80ASM'),root+'/'+entry.fetch('source'),'-f','-bin',out+'.obj','-sym',out+'.sym','-lst',out+'.lst','-ips',root+'/src/sdk/native',root+'/src/sdk/cross',build+'/engines',build+'/assets']
 args += [ENV['SLASH_COMPILER']+'/include'] if ENV['SLASH_COMPILER']
 args+=['-gap','0'] if entry['kind']=='app'
 # 非公開の移植ソースがない環境では、指定された2本だけを外部入力にできる。
 supplied=ENV['SLASH_LANGUAGE_OBJS']
 if %w[slang fuzzy].include?(name) && !supplied.to_s.empty?
  input=File.expand_path(name+'.obj',supplied)
  abort "Missing language OBJ: #{input}" unless File.file?(input)
  abort "Language OBJ must be outside the output directory" if File.identical?(input,out+'.obj')
  FileUtils.cp(input,out+'.obj')
  puts "Using supplied OBJ: #{input}"
 else
  abort "Missing #{entry['source']}. See tools/BUILD_REQUIREMENTS.md (SLASH_LANGUAGE_OBJS)." if %w[slang fuzzy].include?(name) && !File.file?(root+'/'+entry.fetch('source'))
  raise 'ASM command failed: '+name unless system(*args,chdir:root)
 end
 raw=File.binread(out+'.obj');app=entry['kind']=='app';limit=app ? 49152 : (entry.fetch('abi')==6 ? 8192 : 16384)
 magic=app ? 'slashAPP' : 'slashCMD'
 raise 'ASM command size/footer mismatch' unless raw.bytesize<=limit && raw[-16,8]==magic && raw.getbyte(-8)==entry.fetch('abi') && raw.getbyte(-7)==entry.fetch('flags')
 puts 'PASS native command '+entry.fetch('path')
 exit
end
includes=entry.fetch('includes',[])+%w[src/sdk/cross src/sdk/native src/shared/slash src/slash/commands/file-tools src/slash/drivers/manager src/slash/drivers/file/current]
def check_file_work(name,symbols)
 if name=='rm'
  raise 'RM persistent enum context overlaps transaction scratch' unless symbols.fetch('_V_SE_OP')<0xe800 && symbols.fetch('_V_SE_CONTEXT')+64<=0xe800 && symbols.fetch('_V_SE_ITEM')+128<=0xe800
 end
 if name=='filetx'
  vars=symbols.select{|n,_|n.start_with?('_V_')}.values
  raise 'FILETX persistent work overlaps protocol/CPU work' unless symbols.fetch('_V_TX_VIEW')>=0xec20 && vars.max<0xee80
 end
 if name=='mv'
  raise 'MV CPU WORK overlaps FILE transaction' if symbols.fetch('_BC').between?(0xe800,0xec1f) && symbols.key?('SLANG_FILE_COMMAND')
  raise 'MV HOST context overlaps transaction scratch' unless symbols.fetch('_V_SLHE_CONTEXT')+256<=0xe800
  persistent=symbols.select{|n,_|n.start_with?('_V_HM_','_V_HL_','_V_SLHE_','_V_SLCP_') || %w[_V_SOURCE _V_HOST_FROM _V_MVC_SOURCE _V_MVC_DEST _V_MVC_FROM _V_MVC_TO _V_MVC_STATUS].include?(n)}.values
  raise 'MV persistent fields overlap transaction scratch' unless persistent.max<0xe800
  regions=%w[_V_SRC_CONTEXT _V_SLWR_CONTEXT _V_MVC_DATA].map{|n|[symbols.fetch(n),256]}
  raise 'MV transfer region invalid' unless regions.all?{|at,size|at>=0xe000&&at+size<=0xef00} && regions.each_with_index.all?{|(a,n),i|regions[(i+1)..].all?{|b,m|a+n<=b||b+m<=a}}
 end
end
if entry['app_blocks'] && ENV['SLASH_COMMAND_TARGET']=='4000'
 require_relative 'build_app_command'
 build_app_command(root,entry,out,includes) { |sym| check_file_work(name,sym) }
 exit
end
args=[ENV.fetch('SLANGBUILD','slangbuild'),'-E',entry.fetch('profile','mz25slash'+entry.fetch('abi').to_s),root+'/'+entry.fetch('source'),'-o',out,'--keep-asm','-L',root+'/src/slash/runtime']
includes.each{|p|args+=['-I',root+'/'+p]}
build=File.expand_path(ENV.fetch('BUILD_DIR',root+'/.build/modern'))
args+=['-I',build+'/engines'] if File.directory?(build+'/engines')
args+=['-I',build+'/assets'] if File.directory?(build+'/assets')
raise 'Command build failed: '+name unless system(*args,chdir:root)
symbols=File.readlines(out+'.sym').filter_map do |line|
 m=/^([A-Za-z_][A-Za-z_0-9]*)\s+equ\s+(\$[0-9a-f]+|\d+)\s*$/i.match(line)
 [m[1],m[2].start_with?('$') ? m[2][1..].to_i(16) : m[2].to_i] if m
end.to_h
# slash用：専用プロファイルの入口指定が無視されたビルドを配布へ混ぜない。
if entry['profile']
 profile=File.join(root,'src/slash/runtime/env',entry['profile']+'.env')
 if File.file?(profile)
  target=File.read(profile)[/^slash_entry_function:\s*(\w+)/,1]
  if target
   raw=File.binread(out+'.obj')
   # slash用：editor等の独自初期化も許容し、命令の固定オフセットには依存しない。
   startup=File.read(out+'.ASM').split(/^[A-Za-z_][A-Za-z_0-9]*:/,2).first
   call=[0xcd,symbols.fetch(target)&255,symbols.fetch(target)>>8].pack('C*')
   raise 'Command entry does not match profile: '+name unless startup.match?(/^\s*CALL\s+#{Regexp.escape(target)}\s*$/i) && raw.byteslice(0,128).include?(call)
  end
 end
end

if name=='sl'

 # slash用：画面保存に8000H以降を使うため、コードサイズに関係なく2ブロック所有が必要。
 raise 'SL requires ABI7 for its screen backup block' unless entry.fetch('abi')==7 && File.binread(out+'.obj').getbyte(-8)==7
 raise 'SL code overlaps screen backup at 8000H' unless 0x6000+File.size(out+'.obj')<=0x8000
 raise 'SL screen backup address changed' unless symbols.fetch('MZ_SCREEN_BUFFER')==0x8000
end
if name=='fpwave'
 raise 'FPWAVE low code data crossed IOCS bank window' unless symbols.fetch('_V_FP_DRIVER')+321<0x8000 && symbols.fetch('_V_G_RELOCS')+90<0x8000
end
if name=='sys'

 # slash用：元ブートは9000H..9EFFHに保持する。実行コードとIOCS副処理の越境をビルド時に拒否する。
 raise 'SYS code overlaps source boot buffer' unless 0x6000+File.size(out+'.obj')<=0x9000
 labels=%w[SYS_TRANSFER SYS_TRANSFER_END SYS_INFO SYS_INFO_END SYS_NAME_LEN SYS_NAME_NEXT]
 raise 'SYS IOCS callback crosses 8000H window' unless labels.all?{|n|symbols.fetch(n)<0x8000}
 stage=symbols.fetch('_V_SYS_IO_STAGE')
 raise 'SYS record stage outside stable RAM' unless stage>=0xc000 && stage+256<=0xf000

end
check_file_work(name,symbols)
if %w[sndplay sndmon].include?(name)
 labels=%w[SF_EMBEDDED_END PLAYER_MAIN _PLAYER_MAIN_EXIT SOUND_CALL _SOUND_CALL_EXIT REFRESH_RESOURCES _REFRESH_RESOURCES_EXIT SONG_BUFFER_RELEASE _SONG_BUFFER_RELEASE_EXIT SF_DEMO_END SONG_SOURCE_LOAD_LIMIT SLLOAD_COPY SLSRC_OPEN_AS SLSRC_READ SLSRC_CLOSE SLIO_CALL CHECK_BUFFER4 _CHECK_BUFFER6_EXIT]

 # slash用：転送・検証・復元は関数の終端まで低位側に置き、通常ランタイムの配置に依存しない。
 labels+=%w[MAIN _MAIN_EXIT VALID_MSQ _VALID_MSQ_EXIT PLAYER_MSQ_LENGTH _PLAYER_MSQ_LENGTH_EXIT PLAYER_MSQ_CHANNEL_COUNT _PLAYER_MSQ_CHANNEL_COUNT_EXIT SONG_SOURCE_LOAD _SONG_SOURCE_LOAD_EXIT _SONG_SOURCE_LOAD_LIMIT_EXIT SONG_BUFFER_ACQUIRE _SONG_BUFFER_ACQUIRE_EXIT]
 raise 'Player callable code hidden by song bank' unless labels.all?{|n|symbols.fetch(n)<0x8000}
 if name=='sndmon'
  raise 'Monitor TVRAM mapping contract' unless symbols.fetch('MZ_TV_SLOT')==5 && symbols.fetch('MZ_CAPTURE_WINDOW')==0xa000 && !(0xa000...0xc000).cover?(symbols.fetch('MZ_TV_MAP'))
 end
 raise 'Retired VRAM gate present' if %w[PV_NEXT PV_END PV_IFF].any?{|n|symbols.key?(n)}
end
if name=='drvfile'
 size=File.size(build+'/engines/file.drv');image=symbols.fetch('DF_IMAGE')
 raise 'FILE embedded installer overlaps live code' unless image>0x6000 && image<0x8000 && image+size<=symbols.fetch('DF_IMAGE_INSTALL_BEGIN') && symbols.fetch('DF_IMAGE_INSTALL_END')<=0xa000 && symbols.fetch('DF_IMAGE_INSTALL_PREFIX')>=image+size
 raise 'FILE reserved work contract' unless symbols.fetch('_V_DF_RESERVED')<=0xe800 && symbols.fetch('_V_DF_RESERVED')+2944>=0xea8e && symbols.fetch('_V_DF_RESERVED')+1025<=0xe800 && symbols.fetch('__WORKEND__')<=0xf000
end
if name=='edit'

 # slash用：自然配置の変数・CPUワークと、標準@worksで予約したクリップボードを別領域として検査する。
 clip=symbols.fetch('ED_CLIPBOARD');frame=symbols.fetch('__IYWORK')
 cpu_begin=symbols.fetch('_BC');cpu_end=symbols.fetch('_SP')+2
 globals=symbols.select{|n,_|n.start_with?('_V_')}.values
 raise 'Editor scalar WORK overlaps CPU registers' unless globals.all?{|at|at>=0xe000 && at<cpu_begin}
 raise 'Editor CPU WORK overlaps frame or clipboard' unless cpu_begin>=0xe000 && cpu_end<=frame && frame+256<=clip
 raise 'Editor clipboard ownership mismatch' unless clip==0xe800 && symbols.fetch('__WORKEND__')==clip+2048

end
puts 'PASS command '+entry.fetch('path')
