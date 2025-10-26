# 二分木用のノード
class TreeNode
  attr_accessor :value, :left, :right

  def initialize(value)
    @value = value
    @left = nil
    @right = nil
  end
end

# 二分探索木
class BinarySearchTree
  def initialize
    @root = nil
  end

  def insert(value)
    @root = insert_recursive(@root, value)
  end

  def insert_recursive(node, value)
    return TreeNode.new(value) if node.nil?

    if value < node.value
      node.left = insert_recursive(node.left, value)
    else
      node.right = insert_recursive(node.right, value)
    end
    node
  end

  def inorder(node = @root)
    return if node.nil?
    inorder(node.left)
    puts node.value
    inorder(node.right)
  end
end

# 使用例
bst = BinarySearchTree.new
bst.insert(10)
bst.insert(5)
bst.insert(15)
bst.insert(7)
bst.inorder # => 5, 7, 10, 15（昇順）
