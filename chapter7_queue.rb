class Queue
  def initialize
    @data = []
  end

  def enqueue(item)
    @data.push(item)
  end

  def dequeue
    @data.shift
  end

  def peek
    @data.first
  end

  def empty?
    @data.empty?
  end
end

# 使用例
queue = Queue.new
queue.enqueue(1)
queue.enqueue(2)
puts queue.dequeue # => 1
puts queue.dequeue # => 2
