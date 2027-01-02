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

S = STDIN.gets.chomp
B = STDIN.gets.chomp.to_i



def calc
  ss = S.chars.sort
  l = ss.length
  dss = []
  ss.permutation(l).each do |cs|
    ds = cs.join('').to_i(B)
    if ds.to_s.chars.sort == ss
      dss << ds
    end
  end

  dss.uniq.sort
end



rs = calc
rs.each do |r|
  puts r
end
