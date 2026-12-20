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

N, M = STDIN.gets.chomp.split.map(&:to_i)
SLS = (1..N).map do
  STDIN.gets.chomp.split.map(&:to_i)
end
pp(N:, M:, SLS:) if $debug


sls = SLS.sort.map { |s, l| [s - 1, l] }
pp(sls:) if $debug

r = 0
(0...(N - 1)).each do |i1|
  pp(i1:) if $debug
  s1, l1 = sls[i1]
  ((i1 + 1)...N).each do |i2|
    pp(i1:, i2:) if $debug
    s2, l2 = sls[i2]
    if s2 <= s1 + l1 && (M <= s2 + l2) && (s1 <= s2 + l2 - M)
      r += 1
      pp(i1:, i2:, s1:, l1:, s2:, l2:, r:) if $debug
    end
  end
end


puts r
