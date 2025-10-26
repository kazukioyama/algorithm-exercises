class Stack
  def initialize
    @data = []
  end

  def push(item)
    @data.push(item)
  end

  def pop
    @data.pop
  end

  def peek
    @data.last
  end

  def empty?
    @data.empty?
  end
end

# 使用例
stack = Stack.new
stack.push(1)
stack.push(2)
puts stack.pop # => 2
puts stack.pop # => 1
