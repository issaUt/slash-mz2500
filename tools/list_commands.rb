require 'json'
root=File.expand_path('..',__dir__)
puts JSON.parse(File.read(root+'/build-config/commands.json')).fetch('commands').map{|c|c.fetch('name')}.join(' ')
