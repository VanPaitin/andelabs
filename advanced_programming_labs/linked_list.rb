class LinkedList
  class Node
    attr_accessor :data, :next_node

    def initialize(data)
      @data = data
    end

    def to_s
      data
    end
  end

  attr_accessor :head, :tail
  attr_reader :count

  def initialize(head = nil)
    @count = 0

    if head
      @head = @tail = Node.new head

      increment_count!
    end
  end

  def append(data)
    node = Node.new data

    if head.nil?
      self.head = self.tail = node
    else
      tail.next_node = node
      self.tail = node
    end

    increment_count!
  end

  def prepend(data)
    node = Node.new data

    if head.nil?
      self.head = self.tail = node
    else
      node.next_node = head
      self.head = node
    end

    increment_count!
  end

  def insert(position, data)
    raise ArgumentError if position < 0 || position > count

    return prepend data if position.zero?

    new_node = Node.new data

    node = head
    (position - 1).times do
      node = node.next_node
    end

    new_node.next_node = node.next_node
    node.next_node = new_node

    increment_count!
  end

  def pop
    node = head

    until node.next_node == tail
      node = node.next_node
    end

    popped_node = tail
    self.tail = node
    node.next_node = nil

    decrement_count!
    popped_node
  end

  def find_by_value(data)
    node = head

    while node
      return node if node.data == data

      node = node.next_node
    end
  end

  def remove_by_value(data)
    node = head

    if node.data == data
      self.head = node.next_node
      decrement_count!
      return
    end

    while node && node.next_node.data != data
      node = node.next_node
    end

    return unless node

    node.next_node = node.next_node.next_node

    decrement_count!
    return nil
  end

  def include?(data)
    node = head

    while node
      return true if node.data == data

      node = node.next_node
    end

    return false
  end

  def draw_list
    return '' if head.nil?

    repr = "#{head}"
    node = head.next_node

    while node
      repr += " -> #{node}"
      node = node.next_node
    end

    repr
  end

  private

  def increment_count!
    @count += 1
  end

  def decrement_count!
    @count -= 1
  end
end
