# frozen_string_literal: true

require 'pry-nav'

# A b-tree node
# Maintains a list of keys up to a max size
# Will split into left and right nodes if number of keys exceeds maximum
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
      add_value_to_self(value)
    else
      add_value_to_child(value)
    end

    if keys.size > max_keys
      # Too many keys, split the node
      split
    else
      Result.new(false, nil, [])
    end
  end

  private

  def root?
    @root
  end

  def leaf?
    children.empty?
  end

  def add_value_to_self(value)
    keys << value
    keys.sort!
  end

  def add_value_to_child(value)
    i = index_for_value(value)

    result = children[i].add(value)

    return unless result.split?

    keys << result.middle_key
    keys.sort!
    children.fill(result.children, i, 1).flatten!
  end

  def index_for_value(value)
    keys.each_with_index do |key, i|
      return i if value < key
    end

    keys.size
  end

  def split
    split_children = []
    split_children << split_left_child
    split_children << split_right_child

    middle_key = keys[max_keys / 2]

    if root?
      @keys = [middle_key]
      @children = split_children
    end

    Result.new(true, middle_key, split_children)
  end

  def split_left_child
    left_child = Node.new(max_keys: max_keys)
    left_child.keys = keys[0, max_keys / 2]
    left_child.children = children[0, children.size / 2] || []
    left_child
  end

  def split_right_child
    right_child = Node.new(max_keys: max_keys)
    right_child.keys = keys[(max_keys / 2 + 1)..]
    right_child.children = children[(children.size / 2)..] || []
    right_child
  end

  Result = Struct.new('Result', :split?, :middle_key, :children)
end
