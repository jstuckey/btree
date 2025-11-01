# frozen_string_literal: true

require 'minitest/autorun'
require_relative 'btree'

# Tests for the b-tree node
class TestNode < Minitest::Test
  def test_one_key
    root = Node.new(max_keys: 4, root: true)
    root.add(1)

    assert_equal [1], root.keys
  end

  def test_fill_root_no_children
    root = Node.new(max_keys: 4, root: true)
    root.add(1)
    root.add(2)
    root.add(3)
    root.add(4)

    assert_equal [1, 2, 3, 4], root.keys
  end

  def test_keys_sorted
    root = Node.new(max_keys: 4, root: true)
    root.add(3)
    root.add(2)
    root.add(4)
    root.add(1)

    assert_equal [1, 2, 3, 4], root.keys
  end

  def test_split_two_children
    root = Node.new(max_keys: 4, root: true)

    5.times { |i| root.add(i) }

    assert_equal [2], root.keys
    assert_equal [0, 1], root.children[0].keys
    assert_equal [3, 4], root.children[1].keys
  end

  def test_fill_child
    root = Node.new(max_keys: 4, root: true)

    7.times { |i| root.add(i) }

    assert_equal [2], root.keys
    assert_equal [0, 1], root.children[0].keys
    assert_equal [3, 4, 5, 6], root.children[1].keys
  end

  def test_split_three_children
    root = Node.new(max_keys: 4, root: true)

    8.times { |i| root.add(i) }

    assert_equal [2, 5], root.keys
    assert_equal [0, 1], root.children[0].keys
    assert_equal [3, 4], root.children[1].keys
    assert_equal [6, 7], root.children[2].keys
  end

  def test_split_four_children
    root = Node.new(max_keys: 4, root: true)

    11.times { |i| root.add(i) }

    assert_equal [2, 5, 8], root.keys
    assert_equal [0, 1], root.children[0].keys
    assert_equal [3, 4], root.children[1].keys
    assert_equal [6, 7], root.children[2].keys
    assert_equal [9, 10], root.children[3].keys
  end

  def test_fill_root_with_children
    root = Node.new(max_keys: 4, root: true)

    14.times { |i| root.add(i) }

    assert_equal [2, 5, 8, 11], root.keys
    assert_equal [0, 1], root.children[0].keys
    assert_equal [3, 4], root.children[1].keys
    assert_equal [6, 7], root.children[2].keys
    assert_equal [9, 10], root.children[3].keys
    assert_equal [12, 13], root.children[4].keys
  end

  def test_split_root
    root = Node.new(max_keys: 4, root: true)

    17.times { |i| root.add(i) }

    assert_equal [8], root.keys

    assert_equal [2, 5], root.children[0].keys
    assert_equal [11, 14], root.children[1].keys

    assert_equal [0, 1], root.children[0].children[0].keys
    assert_equal [3, 4], root.children[0].children[1].keys
    assert_equal [6, 7], root.children[0].children[2].keys

    assert_equal [9, 10], root.children[1].children[0].keys
    assert_equal [12, 13], root.children[1].children[1].keys
    assert_equal [15, 16], root.children[1].children[2].keys
  end

  def test_split_child_three_max_keys
    root = Node.new(max_keys: 3, root: true)

    7.times { |i| root.add(i) }

    assert_equal [1, 3], root.keys

    assert_equal [0], root.children[0].keys
    assert_equal [2], root.children[1].keys
    assert_equal [4, 5, 6], root.children[2].keys
  end

  def test_split_root_three_max_keys
    root = Node.new(max_keys: 3, root: true)

    10.times { |i| root.add(i) }

    assert_equal [3], root.keys

    assert_equal [1], root.children[0].keys
    assert_equal [5, 7], root.children[1].keys

    assert_equal [0], root.children[0].children[0].keys
    assert_equal [2], root.children[0].children[1].keys

    assert_equal [4], root.children[1].children[0].keys
    assert_equal [6], root.children[1].children[1].keys
    assert_equal [8, 9], root.children[1].children[2].keys
  end
end
