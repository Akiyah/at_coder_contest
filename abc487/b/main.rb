#!/usr/bin/env ruby

# acc n ContestID
# oj t -c " ruby main.rb" -d test
# acc s 


# require "ac-library-rb/priority_queue"
# require "ac-library-rb/segtree"
# require "ac-library-rb/dsu"

# pq = AcLibraryRb::PriorityQueue.new

# require 'prime'
# pd = Prime.prime_division(a)

$debug = !ARGV[0].nil?

A, B = STDIN.gets.chomp.split.map(&:to_i)


def calc
  return -1 if A * 2 <= B

  n = 1
  a2 = A
  b2 = B

  while a2 < b2
    a2 = a2 * 2 + A
    b2 *= 2
    n += 1
  end

  n
end


puts calc

