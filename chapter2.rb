# 文字列の走査
# def scan_string(str)
#   str.length.times do |i|
#     puts str[i]
#   end
# end
# scan_string("algorithm")


# 文字列照合アルゴリズム（1）- （1文字検索）
def find_first_char_index(s, x)
  s.length.times do |i|
    if s[i] == x
      return i
    end
  end
  s.length  # 見つからなければ sの長さを返す
end
puts find_first_char_index("hello", "l")


# 文字列照合アルゴリズム（2）- （複数文字検索）
def find_word_index(s, w)
  i = 0
  j = 0

  while i + j < s.length
    if s[i + j] == w[j]
      j += 1
      return i if j == w.length
    else
      i += 1
      j = 0
    end
  end

  return s.length
end

puts find_word_index("abracadabra", "cada")
puts find_word_index("TeikyoUniversity", "city")

