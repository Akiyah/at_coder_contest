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
AS = (1..N).map do
  STDIN.gets.chomp.split.map(&:to_i)
end


def calc
  steps = []
  steps << [0, 0, 1, 0] # i, j, n, d
  ds = [[1, 0], [0, 1], [-1, 0], [0, -1]]
  ms = []

  while 0 < steps.length
    i, j, n, d = steps.shift

    if i == N - 1 && j == N - 1
      return n
    end

    ds.each do |di, dj|
      i2 = i + di
      j2 = j + dj
      if i2 < 0 || N <= i2 || j2 < 0 || N <= j2 || ((n % 2 != 0 && (AS[i][j] <= AS[i2][j2])) || (n % 2 == 0 && (AS[i][j] >= AS[i2][j2])))
        next
      end
      steps << [i2, j2, n + 1, 0]
    end
  end

  -1
end


puts calc

