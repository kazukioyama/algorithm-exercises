
# 文字列照合アルゴリズム（3）- KMP法（複数文字検索）
## ステップ1: パターン照合テーブル（π配列）の構築
def build_pi(pattern)
  pi = [0]
  j = 0

  (1...pattern.length).each do |i|
    while j > 0 && pattern[i] != pattern[j]
      j = pi[j - 1]
    end
    j += 1 if pattern[i] == pattern[j]
    pi << j
  end

  pi
end

# ステップ2: KMP検索本体
def kmp_search(text, pattern)
  pi = build_pi(pattern) # π配列を構築
  i = 0
  j = 0

  while i < text.length
    if text[i] == pattern[j]
      i += 1
      j += 1
      return i - j if j == pattern.length
    else
      if j > 0
        j = pi[j - 1]
      else
        i += 1
      end
    end
  end

  text.length  # 見つからなければ
end

puts kmp_search("TeikyoUniversity", "sity")