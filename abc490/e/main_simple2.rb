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


def calc_1(as)
  pp(as:) if $debug
  return 0 if as.length == 0

  a0 = as[0]
  as1 = as[1..]
  pp(a0:, as1:) if $debug

  return calc_1(as1) if a0 == 0

  rs = []
  rs << 1 + calc_1(as1)

  k = [K - 1, as1.length].min
  pp(k:) if $debug
  k.times.map do |i|
    pp(i:) if $debug
    break if as1[i] < a0
    as1[i] -= a0
    rs << 1 + calc_1(as1)
  end
  pp(rs:) if $debug
  rs.min
end


def calc
  calc_1(AS)
end

puts calc

