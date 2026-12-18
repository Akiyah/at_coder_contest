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
  tis.each do |t, i|
    d = fw.sum(0, i)
    ans += d
    pp(t:, i:, d:, ans:) if $debug
    fw.add(i, 1)
  end

  ans
end

def calc
  m = AS.max
  (1..m).bsearch do|u|
    pp(u:) if $debug
    k = calc_one(u)
    pp(u:, k:, 'K <= k' => (K <= k)) if $debug
    K <= k
  end
end


ans = calc()
pp(ans:) if $debug
puts ans