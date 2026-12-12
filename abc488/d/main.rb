#!/usr/bin/env ruby

# acc n ContestID
# oj t -c " ruby main.rb" -d test
# acc s 


# require "ac-library-rb/priority_queue"
# require "ac-library-rb/segtree"
require "ac-library-rb/dsu"

# pq = AcLibraryRb::PriorityQueue.new

# require 'prime'
# pd = Prime.prime_division(a)

$debug = !ARGV[0].nil?

N = STDIN.gets.chomp.to_i
PS = STDIN.gets.chomp.split.map(&:to_i)
pp(N:, PS:) if $debug
ps = PS.map { |p| p - 1 }
pp(ps:) if $debug

def calc(ps)
  dsu = AcLibraryRb::DSU.new(N)

  is = {}
  N.times do |i|
    is[i] = i
  end

  while true
    is2 = {}
    merged = false
    is.each do |i, j|
      p = ps[i]
      if is2[p]
        dsu.merge(is2[p], j)
        merged = true
      else
        is2[p] = j
      end
    end

    if !merged
      ans = 0
      dsu.groups.each do |group|
        n = group.length
        ans += n * (n - 1) / 2
      end
      return ans
    end

    is = is2
    pp(is:) if $debug
  end
end




r = calc(ps)
puts r



