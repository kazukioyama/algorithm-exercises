# 挿入ソート
def insertion_sort(array)
  # 前(左側)：整列済み、後(右側)：未整列とする
  ## 先頭(i=0)の要素は整列済みとみなすため、先頭から2番目(i=1)の要素からループする
  array.each.with_index(1) do |target, i|

    # 操作対象の要素(target)を挿入する位置を見つける処理
    j = i - 1 # targetの1つ前(左)の位置（targetより左の要素が整列とするため）
    ## targetより左側のarrayの要素を対象に、左向きにループする（以下の条件になるまで）
    ## 先頭に到達する または 正しい位置(target以下の値を持つ要素)が見つかるまで
    while j >= 0
      if array[j] > target # 正しい位置になっていない場合（前の要素がtargetより小さいまたは等しい要素になっていない）
        array[j + 1] = array[j]
        j -= 1 # 次のループで1つ左側に移動
      else # 正しい位置になっている場合（前の要素がtargetより小さいまたは等しい要素になっている）
        break # 既に正しい位置にあるので、whileのループを終了する
      end
    end

    # 挿入する位置に操作対象の要素(target)を挿入
    array[j + 1] = target
    puts array
  end
end

array = [6, 1, 4, 3, 2, 9, 8, 5, 10, 7]
sorted = insertion_sort(array)
puts sorted.inspect

# chatGPTメモ
## https://chatgpt.com/share/3aeac3aa-8fbf-4b54-aec8-8c8a62102da5