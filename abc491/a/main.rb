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

S1, V1 = STDIN.gets.chomp.split
S2, V2 = STDIN.gets.chomp.split

if V1.to_i == V2.to_i
  puts 'DRAW'
elsif V1.to_i < V2.to_i
  puts S2
else
  puts S1
end
