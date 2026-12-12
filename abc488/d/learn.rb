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


iss = (0...N).to_a.map { |i| [i] }
pp(iss:)

10.times do
  iss2 = []
  iss.each.with_index do |is, i|
    p = ps[i]
    iss2[p] ||= []
    iss2[p] += is || []
  end
  iss = iss2
  pp(iss:)
end


