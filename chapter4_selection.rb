# 選択ソート
def selection_sort(arr)
  n = arr.length

  (0...n - 1).each do |i|
    min_index = i

    # 最小値のインデックスを探す
    (i + 1...n).each do |j|
      min_index = j if arr[j] < arr[min_index]
    end

    # 最小値が現在の位置と違うなら交換
    arr[i], arr[min_index] = arr[min_index], arr[i] if min_index != i
  end

  arr
end

# 使用例
array = [7, 4, 9, 2, 5]
sorted = selection_sort(array)
puts sorted.inspect