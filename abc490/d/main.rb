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

N, M, Y = STDIN.gets.chomp.split.map(&:to_i)
PS = STDIN.gets.chomp.split.map(&:to_i)
UVCS = (1..M).map do
  STDIN.gets.chomp.split.map(&:to_i)
end

def calc
  paths = {}
  UVCS.each do |u1, v1, c1|
    u = u1 - 1
    v = v1 - 1
    c = c1 - 1
    paths[u] ||= {}
    paths[u][v] ||= []
    paths[u][v] << c

    paths[v] ||= {}
    paths[v][u] ||= []
    paths[v][u] << c
  end

  pp(paths:) if $debug

  dp = []
  dp << [0, 0, 0, 0] # u, t, z, y

  calced = Array.new(N) { [] }
  calced[0][0] = true

  while 0 < dp.length
    u, t, z, y = dp.shift
    paths[u].each do |v, cs|
      cs.each do |c|
        z2 = z | (1 << c)
        unless calced[v][z2] # 来たことがある
          calced[v][z2] = true
          y2 = y
          y2 += PS[c] if z & (1 << c) == 0
          if y2 <= Y
            return t + 1 if v == N - 1
            dp << [v, t + 1, z2, y2] 
          end
        end
      end
    end
  end

  -1
end




puts calc
