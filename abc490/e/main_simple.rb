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

N, K = STDIN.gets.chomp.split.map(&:to_i)
AS = STDIN.gets.chomp.split.map(&:to_i)


def calc_1(as, i)
  r = 0
  while 0 < as[i]
    r += 1

    (i...([i + K, N].min)).each do |k|
      break if as[k] == 0
      as[k] -= 1
    end
  end
  r
end


def calc
  as = AS.dup
  r = 0

  N.times do |i|
    r += calc_1(as, i)
  end

  r
end



puts calc

