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

N = STDIN.gets.chomp.to_i
AS = STDIN.gets.chomp.split.map(&:to_i)



def calc
  h = {}
  AS.each.with_index do |a, i|
    h[a] ||= []
    h[a] << i + 1
  end
  pp(h:) if $debug
  ks = h.keys.sort.reverse
  pp(ks:) if $debug

  ks.each do |k|
    if h[k].length == 1
      return h[k].first
    end
  end

  -1
end

puts calc

