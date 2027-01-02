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
LRS = (1..N).map do
  STDIN.gets.chomp.split.map(&:to_i)
end


def calc
  rs = []
  tis = {}
  LRS.each.with_index do |(l, r), i|
    tis[l] = [:l, i]
    tis[r] = [:r, i]
  end
  pp(tis:) if $debug

  ks = tis.keys.sort

  start_line_count = 0
  end_line_count = 0
  range_by_i = Array.new(N) { [] }

  ks.each do |k|
    t, i = tis[k]
    pp(k:, t:, i:) if $debug
    if t == :l
      range_by_i[i][0] = end_line_count + 1

      start_line_count += 1
    else # t == :l
      range_by_i[i][1] = start_line_count

      end_line_count += 1
    end
    pp(range_by_i:) if $debug
  end

  pp(range_by_i:) if $debug


  pluss = []
  minuss = []
  range_by_i.each do |s, e|
    pluss[s] ||= 0
    pluss[s] += 1
    minuss[e] ||= 0
    minuss[e] += 1
  end

  s = 0
  rs = []
  (1..N).each do |i|
    s += pluss[i] || 0
    rs[i] = s
    s -= minuss[i] || 0
  end

  rs
end



rs = calc
pp(rs:) if $debug
rs.compact.each do |r|
  puts r
end





