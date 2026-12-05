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

N, M = STDIN.gets.chomp.split.map(&:to_i)
SRCS = (1..N).map do
  STDIN.gets.chomp.split.map(&:to_i)
end
TRCS = (1..M).map do
  STDIN.gets.chomp.split.map(&:to_i)
end



def calc
  trcs = TRCS.sort
  srcs = SRCS.sort
  pp(trcs:) if $debug
  pp(srcs:) if $debug
  # 左上を取る
  tr0, tc0 = trcs[0]
  sr0, sc0 = srcs[0]
  pp(tr0:, tc0:) if $debug
  pp(sr0:, sc0:) if $debug
  # 右下を取る
  tr_1, tc_1 = trcs[-1]
  sr_1, sc_1 = srcs[-1]
  pp(tr_1:, tc_1:) if $debug
  pp(sr_1:, sc_1:) if $debug

  board = {}
  trcs.each do |tr, tc|
    board[tr] ||= {}
    board[tr][tc] = 2
  end
  pp(board:) if $debug

  board2 = {}
  srcs.each do |sr, sc|
    r = sr - sr0 + tr0
    c = sc - sc0 + tc0
    pp(sr:, sc:) if $debug
    if !board.dig(r, c)
      pp(r:, c:) if $debug
      return false
    end
    board2[r] ||= {}
    board2[r][c] = 1
  end
  pp(board2:) if $debug

  board3 = {}
  srcs.each do |sr, sc|
    r = sr - sr_1 + tr_1
    c = sc - sc_1 + tc_1
    if !board.dig(r, c)
      return false
    end
    board3[r] ||= {}
    board3[r][c] = 1
  end
  pp(board3:) if $debug

  board.each do |r, cs|
    cs.each do |c, v|
      unless (board2.dig(r, c) || board3.dig(r, c))
        pp(r:, c:) if $debug
        return false
      end
    end
  end


  return [
    [tr0 - sr0, tc0 - sc0],
    [tr_1 - sr_1, tc_1 - sc_1]
  ]
end









rs = calc
if rs
  puts rs.length
  rs.each do |r, c|
    puts [r, c].join(' ')
  end
else
  puts -1
end
