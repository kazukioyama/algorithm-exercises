# バブルソート（番兵フラグを使った改良版）
def bubble_sort(arr)
  n = arr.length
  i = 1

  while i < n
    flag = false
    j = 0

    while j < n - 1
      if arr[j] > arr[j + 1]
        arr[j], arr[j + 1] = arr[j + 1], arr[j]  # 要素を交換
        flag = true
      end
      j += 1
    end

    break unless flag  # もし1回も交換がなければ、すでに整列済み
    i += 1
  end

  arr
end

array = [5, 3, 8, 4, 2]
sorted = bubble_sort(array)
puts sorted.inspect