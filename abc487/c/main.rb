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
  return 1 if N == 1

  board = Array.new(N) { Array.new(N) }
  ds = [[1, 0], [0, 1], [-1, 0], [0, -1]]

  dp = []
  dp << [0, 0] # i, j
  n = 0
  board[0][0] = n
  n += 1

  while 0 < dp.length
    pp(dp:) if $debug

    dp_new = []
    dp.each do |i, j|
      pp(i:, j:) if $debug

      if i == N - 1 && j == N - 1
        return n
      end

      ds.each do |di, dj|
        i2 = i + di
        j2 = j + dj
        next if i2 < 0 || N <= i2 || j2 < 0 || N <= j2
        next if board[i2][j2]

        if (i + j) % 2 == 0
          next if AS[i][j] <= AS[i2][j2]
        else
          next if AS[i][j] >= AS[i2][j2]
        end
          
        dp_new << [i2, j2]
        board[i2][j2] = n
      end

      if $debug
        pp(board:)
        board.each do |line|
          puts line.map { |n| n || '_' } .join(' ')
        end
      end
    end
    dp = dp_new
    n += 1
  end

  -1
end


puts calc

