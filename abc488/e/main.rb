#!/usr/bin/env ruby

# acc n ContestID
# oj t -c " ruby main.rb" -d test
# acc s 


# require "ac-library-rb/priority_queue"
# require "ac-library-rb/segtree"
# require "ac-library-rb/dsu"
require "ac-library-rb/fenwick_tree"

# pq = AcLibraryRb::PriorityQueue.new

# require 'prime'
# pd = Prime.prime_division(a)

$debug = !ARGV[0].nil?

N, K = STDIN.gets.chomp.split.map(&:to_i)
AS = STDIN.gets.chomp.split.map(&:to_i)

pp(N:, K:, AS:) if $debug


def calc_one(u) # 平均がu以下の範囲の数を数える

  t = 0
  ts = [0]
  AS.each.with_index do |a, i|
    t += a - (u + 1)
    ts << t
  end
  pp(ts:) if $debug

  tis = ts.map.with_index { |t, i| [t, i] }.sort_by { |t, i| [-t, -i] }
  pp(tis:) if $debug

  fw = AcLibraryRb::FenwickTree.new(N + 1)

  ans = 0
  tis.each.with_index do |(t, i), j| # N + 1 回繰り返す。最大で 0+1+...+N = N * (N + 1) / 2
    d = fw.sum(0, i)
    ans += d
    return true if K <= ans
    return false if ans + (N * (N + 1) / 2 - j * (j + 1) / 2) < K
    pp(t:, i:, d:, ans:) if $debug
    fw.add(i, 1)
  end

  false
end

def calc
  m = AS.max
  (1..m).bsearch do|u|
    pp(u:) if $debug
    calc_one(u)
  end
end


ans = calc()
pp(ans:) if $debug
puts ans