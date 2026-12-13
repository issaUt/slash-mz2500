# frozen_string_literal: true
# ruby tests/language_payload.rb
require_relative '../tools/mzd88_setup/language_payload'
require 'json'

def reject(bundle, message, refresh: false)
  before = JSON.generate(bundle)
  begin
    LanguagePayload.check(bundle, refresh: refresh)
  rescue RuntimeError => e
    raise unless e.message.include?(message)
    raise 'error changed payload' unless before == JSON.generate(bundle)
    return
  end
  raise "expected rejection: #{message}"
end

languages = { 'slang'=>[], 'fuzzy'=>[] }
LanguagePayload::PATHS.each_key do |name|
  owner = name == 'bin/fuzzy' ? 'fuzzy' : 'slang'
  mode, addr = name.end_with?('.SL') ? [3,0] : [1,0x4000]
  languages[owner] << { 'path'=>name, 'mode'=>mode, 'load'=>addr, 'exec'=>addr,
                        'bytes'=>0, 'data'=>'', 'sha256'=>Digest::SHA256.hexdigest('') }
end
bundle = { 'channel'=>'local-test', 'languages'=>languages }
reject(bundle, '正本が不一致')
raise unless LanguagePayload.check(bundle, refresh: true) == 7
raise unless LanguagePayload.check(bundle).zero?
release = bundle.merge('channel'=>'release')
raise unless LanguagePayload.check(release).zero?
reject(release, 'local-test', refresh: true)
entry = languages['slang'].first
entry['sha256'] = '0'*64
reject(bundle, '破損', refresh: true)
entry['sha256'] = Digest::SHA256.hexdigest(Base64.strict_decode64(entry['data']))
entry['mode'] = 3
reject(bundle, '属性不一致', refresh: true)
entry['mode'] = 1
languages['fuzzy'] << entry
reject(bundle, '重複')
languages['slang'].shift
reject(bundle, '収録先')
languages['fuzzy'].pop
reject(bundle, '不足')
puts 'PASS language packaging checks'

