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

W = STDIN.gets.chomp.to_i
S1S = STDIN.gets.chomp
S2S = STDIN.gets.chomp

def calc
  dp = [0, 0, 0]

  # i == 0
  if S1S[0] == '.'
    dp[0] = 1 # 'o-'
  end
  if S2S[0] == '.'
    dp[1] = 1 # '-o'
  end
  dp[2] = 0 # '--'
  pp(dp:) if $debug

  (1...W).each do |i|
    dp_new = [0, 0, 0]

    if S1S[i] == '.'
      dp_new[0] = [dp[1], dp[2]].max + 1 # 'o-'
    end
    if S2S[i] == '.'
      dp_new[1] = [dp[0], dp[2]].max + 1 # '-o'
    end
    dp_new[2] = dp.max # '--'

    dp = dp_new
    pp(dp:) if $debug
  end


  dp.max
end


puts calc


