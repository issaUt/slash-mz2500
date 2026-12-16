# frozen_string_literal: true
# MZ-2500 のディレクトリ +1Ah..+1Dh は BCD の年月日時分を詰めた4バイト。
module MZTime
  def self.encode(time)
    y,m,d,h,n = time.getlocal('+09:00').strftime('%y %m %d %H %M').split.map(&:hex)
    [y, (m<<3)|(d>>3), ((d&7)<<5)|(h>>1), ((h&1)<<7)|n].pack('C4')
  end
end
