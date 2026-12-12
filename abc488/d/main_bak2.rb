#!/usr/bin/env ruby

# acc n ContestID
# oj t -c " ruby main.rb" -d test
# acc s 


# require "ac-library-rb/priority_queue"
# require "ac-library-rb/segtree"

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
  is = {}
  N.times do |i|
    is[i] = 1
  end

  while true
    is2 = {}
    merged = false
    is.each do |i, l|
      p = ps[i]
      if is2[p]
        is2[p] += l
        merged = true
      else
        is2[p] = l
      end
    end

    if !merged
      ans = 0
      is2.each do |i, l|
        ans += l * (l - 1) / 2
      end
      return ans
    end

    is = is2
    pp(is:) if $debug
  end
end




r = calc(ps)
puts r



