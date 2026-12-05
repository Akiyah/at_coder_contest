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

  board = Array.new(N) { Array.new(N) }
  board[0][0] = true

  while 0 < steps.length
    i, j, n, d = steps[-1]
    pp(i:, j:, n:, d:) if $debug
    pp(steps:) if $debug
    pp(board:) if $debug

    if i == N - 1 && j == N - 1
      ms << n
    end

    if 4 <= d
      steps.pop
      board[i][j] = false
      if 0 < steps.length
        steps[-1][3] += 1 # 一つ前に戻って方向を新しくする
      end
      pp(type: '一つ戻る') if $debug
      next
    end

    di, dj = ds[d]
    i2 = i + di
    j2 = j + dj
    pp(di:, dj:, i2:, j2:, AS: AS[i][j], AS_NEXT: AS.dig(i2, j2), board: board[i][j], board_next: board.dig(i2, j2)) if $debug
    if i2 < 0 || N <= i2 || j2 < 0 || N <= j2 || board[i2][j2] || ((n % 2 != 0 && (AS[i][j] <= AS[i2][j2])) || (n % 2 == 0 && (AS[i][j] >= AS[i2][j2])))
      pp(type: '方向を新しくする') if $debug
      steps[-1][3] += 1 # 方向を新しくする
      next
    end

    board[i2][j2] = true
    steps << [i2, j2, n + 1, 0]
  end

  if 0 < ms.length
    ms.min
  else
    -1
  end
end


puts calc

