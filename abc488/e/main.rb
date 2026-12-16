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
  r = N - 1
  (0...N).each do |l|
    return k if r < l
    while u < as[l..r].sum / (r - l + 1)
      r -= 1
      return k if r < l
    end
    k += r - l + 1
    pp('as[l..r]' => as[l..r]) if $debug
  end
  k
end

def calc
  as = AS.sort
  pp(as:) if $debug

  (1..(10 ** 9)).bsearch do|u|
    pp(u:) if $debug
    k = calc_one(as, u)
    pp(u:, k:, 'K <= k' => (K <= k)) if $debug
    K <= k
  end
end


ans = calc()
pp(ans:) if $debug
puts ans