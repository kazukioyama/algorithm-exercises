# https://chatgpt.com/share/683bc707-3158-800e-a1a4-01c51298e22a
# グラフ定義（無向グラフ）
graph = {
  'a' => [['c', 1], ['b', 4]],
  'b' => [['a', 4], ['c', 2], ['d', 3]],
  'c' => [['a', 1], ['b', 2], ['d', 1], ['e', 3], ['f', 1]],
  'd' => [['b', 3], ['c', 1], ['e', 1], ['f', 2]],
  'e' => [['c', 3], ['d', 1], ['f', 2]],
  'f' => [['c', 1], ['d', 2], ['e', 2]]
}

# ダイクストラ法
def dijsktra(graph, start)
  dist = Hash.new(Float::INFINITY) # 最短距離を記録する8種で、コストの初期値は∞で設定（全ての辺）
  prev = {} # 各辺に対して、1つ前に来た辺を記録するためのハッシュ
  dist[start] = 0 # 始点の距離なので当然0からスタート

  pq = MinPriorityQueue.new # 優先度付きキュー
  pq.push(start, 0)

  until pq.empty?
    u = pq.pop

    graph[u].each do |v, cost|
      alt = dist[u] + cost
      if alt < dist[v]
        dist[v] = alt
        prev[v] = u
        pq.push(v, alt)
      end
    end
  end

  [dist, prev]
end

# 優先度付きキュー（最小を優先）
class MinPriorityQueue
  def initialize
    @heap = []  # [ [priority, key] ]
  end

  def push(key, priority)
    @heap << [priority, key]
    sift_up(@heap.size - 1)
  end

  def pop
    return nil if @heap.empty?
    swap(0, @heap.size - 1)
    min = @heap.pop
    sift_down(0)
    min[1]  # keyを返す
  end

  def empty?
    @heap.empty?
  end

  private

  def sift_up(idx)
    while idx > 0
      parent = (idx - 1) / 2
      break if @heap[parent][0] <= @heap[idx][0]
      swap(parent, idx)
      idx = parent
    end
  end

  def sift_down(idx)
    size = @heap.size
    while (child = 2 * idx + 1) < size
      right = child + 1
      child = right if right < size && @heap[right][0] < @heap[child][0]
      break if @heap[idx][0] <= @heap[child][0]
      swap(idx, child)
      idx = child
    end
  end

  def swap(i, j)
    @heap[i], @heap[j] = @heap[j], @heap[i]
  end
end

# 実行
start = 'a'
dist, prev = dijkstra(graph, start) # ダイクストラ法による実行関数
