# クイックソート
def quick_sort(array)
  return array if array.length <= 1

  pivot = array[0] # 基準値
  rest = array[1..-1] # 基準値以外の配列（2番目~最後の要素）
  
  left = rest.select { |x| x < pivot } # 基準値より小さいグループ
  right = rest.select { |x| x >= pivot } # # 基準値より大きいグループ

  quick_sort(left) + [pivot] + quick_sort(right) #  left・rightそれぞれを再帰的にソートし、[pivot]を間に挟んで返す
end