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


def calc
  hopes = {}
  hopes_count = {}
  AS.each.with_index do |a, i|
    pp(a:, i:) if $debug
    #a = a1 - 1
    hopes[a] ||= {}
    hopes[a][i + 1] = true
    hopes_count[a] ||= 0
    hopes_count[a] += 1
  end

  pp(hopes:) if $debug

  ks = hopes.keys
  noks = (1..N).to_a - ks
  noks_count = noks.length

  while 0 < noks.length
    k = noks.shift
    a = AS[k - 1]
    hopes_count[a] -= 1
    if hopes_count[a] == 0
      noks << a
      noks_count += 1
    end
  end

  N - noks_count
end



puts calc


