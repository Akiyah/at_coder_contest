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


def calc2(ps)
  N.times.map { |i| ps[ps[i]] }
end



def calc(ps)
  is = {}

  18.times do
    ps = calc2(ps)
  end

  ans = 0
  ps.tally.each do |p, l|
    ans += l * (l  -1) / 2
  end

  ans
end




r = calc(ps)
puts r



