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

xs = []
ys = []
(0...N).each do |l|
  (l...N).each do |r|
    xs << AS[l..r].sum / (r - l + 1)
    ys << AS[l..r].sum.to_f / (r - l + 1)
  end
end

pp(xs: xs) if $debug
pp('xs.sort' => xs.sort) if $debug
# pp(ys: ys.sort) if $debug

puts xs.sort[K - 1]
