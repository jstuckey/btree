require 'pry-nav'
class Node
  attr_reader :max_keys
  attr_accessor :keys, :children

  def initialize(max_keys:, root: false)
    @max_keys = max_keys
    @root = root
    @keys = []
    @children = []
  end

  def add(value)
    if leaf?
      keys << value
      keys.sort!
    else
      i = index_for_value(value)

      split_key, split_children = children[i].add(value)

      if split_key
        keys << split_key
        keys.sort!
        children.fill(split_children, i, 1).flatten!

        split_key = nil
        split_children = nil

      end
    end

    if keys.size > max_keys
      split_children = []

      split_children << split_left_child
      split_children << split_right_child

      split_key = keys[max_keys / 2]

      if root?
        @keys = [split_key]
        @children = split_children
      end
    end

    [split_key, split_children]
  end

  private

  def root?
    @root
  end

  def leaf?
    children.size == 0
  end

  def index_for_value(value)
      keys.each_with_index do |key, i|
        return i if value < key
      end

      keys.size
  end

  def split_left_child
    left_child = Node.new(max_keys: max_keys)
    left_child.keys = keys[0, max_keys / 2]
    left_child.children = children[0, children.size / 2] || []
    left_child
  end

  def split_right_child
    right_child = Node.new(max_keys: max_keys)
    right_child.keys = keys[(max_keys / 2 + 1)..-1]
    right_child.children = children[(children.size / 2)..-1] || []
    right_child

  end
end
