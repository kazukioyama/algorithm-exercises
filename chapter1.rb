# エラトステネスの篩（x以下の素数を求める）
def eratosthenes(x: 100)
  l = (2..x).to_a # 2からxまでの整数をリストに格納
  s = []                   # 結果となる素数集合S

  while !l.empty? # lが空にならない限りループさせる
    y = l[0] # lの最初の要素をyに格納
    s << y # yを素数集合Sに追加
    l.delete_if { |n| n % y == 0 } # yの倍数をlから削除
  end

  return s
end

puts eratosthenes(x: 100).inspect # inspectメソッドで配列の中身を表示して出力