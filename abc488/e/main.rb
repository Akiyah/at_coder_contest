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




def calc_one(as, u) # 平均がu以下の範囲の数を数える
  k = 0
  (0...N).each do |l|
    (l...N).each do |r|
      k += 1 if AS[l..r].sum / (r - l + 1) <= u
    end
  end
  k
end

def calc
  as = AS.sort

  (1..(10 ** 9)).bsearch { |u| K <= calc_one(as, u) }
end


puts calc()
