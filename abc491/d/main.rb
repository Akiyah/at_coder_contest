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
Q = STDIN.gets.chomp.to_i
XS = (1..Q).map do
  STDIN.gets.chomp.to_i
end




def calc
  rs = []

  as = AS.sort
  s = as.sum
  i = 0
  d = 0
  d_plus = 0
  XS.each do |x|
    pp(x:) if $debug
    d += x
    d_plus += x
    d_plus = [d_plus, 0].max
    if d < 0
      while i < N && as[i] + d < 0
        s -= as[i]
        i += 1
      end
    end
    pp(d:, d_plus:, i:, s:) if $debug
    rs << d_plus * i + s + d * (N - i)
  end

  rs
end


rs = calc
pp(rs:) if $debug
rs.each do |r|
  puts r
end


