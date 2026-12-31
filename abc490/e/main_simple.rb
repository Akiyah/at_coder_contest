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
  a_i = as[i]

  return 0 if a_i == 0

  m = [i + K, N].min
  j0 = ((i + 1)...m).find { |j| as[j] < a_i }
  pp(j0:) if $debug

  j1 = j0 || m
  (i...j1).each { |j| as[j] -= a_i }
  1
end


def calc
  as = AS.dup
  r = 0

  N.times do |i|
    pp(i:) if $debug
    pp(as:) if $debug
    r += calc_1(as, i)
    pp(r:, as:) if $debug
  end

  r
end



puts calc

