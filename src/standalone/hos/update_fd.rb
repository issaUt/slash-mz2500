require_relative 'install4'

volume = SlashDisk::Volume.new('FD1', SlashDisk.read('fs.bin'), 'standard', update: true)
disk = SlashDisk.d88(volume.image)
disk[0, 16] = 'slash029 UPDATE'.ljust(16, 0.chr)
File.binwrite('UPDATE029.D88', disk)
