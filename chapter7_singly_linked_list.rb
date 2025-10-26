# ノード
class Node
  attr_accessor :value, :next

  def initialize(value)
    @value = value
    @next = nil
  end
end

#単方向リスト
class LinkedList
  def initialize
    @head = nil
  end

  def append(value)
    node = Node.new(value)
    if @head.nil?
      @head = node
    else
      current = @head
      current = current.next while current.next
      current.next = node
    end
  end

  def print_all
    current = @head
    while current
      print "#{current.value} -> "
      current = current.next
    end
    puts "nil"
  end
end

# 使用例
list = LinkedList.new
list.append(10)
list.append(20)
list.append(30)
list.print_all # => 10 -> 20 -> 30 -> nil
