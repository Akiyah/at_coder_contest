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
S = STDIN.gets.chomp

ss = S.chars.map(&:to_i)
pp(ss:) if $debug

l = 0
ss.each.with_index do |s, i|
  if s == 1
    l += 1
  end
end

pp(l:) if $debug

m = 0
(0...l).each do |i|
  m += ss[i]
end

m_max = m
pp(m:, m_max:) if $debug

(l...N).each do |i|
  m += ss[i]
  m -= ss[i - l]
  m_max = [m_max, m].max
  pp(m:, m_max:) if $debug
end


puts l - m_max




