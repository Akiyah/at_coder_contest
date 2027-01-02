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

N, K = STDIN.gets.chomp.split.map(&:to_i)
AS = STDIN.gets.chomp.split.map(&:to_i)

$bss = {}

def calc_1(as, bs)
  # pp(as:, bs:) if $debug
  if as.length == 0
    l = bs.compact.length
    $bss[l] ||= []
    $bss[l] << bs
    return 0
  end

  a0 = as[0]
  as1 = as[1..]
  # pp(a0:, as1:) if $debug

  if a0 == 0
    return calc_1(as1, bs + [nil])
  end

  rs = []
  rs << 1 + calc_1(as1, bs + [1])

  k = [K - 1, as1.length].min
  # pp(k:) if $debug
  k.times.map do |i|
    # pp(i:) if $debug
    break if as1[i] < a0
    as1[i] -= a0
    rs << 1 + calc_1(as1, bs + [2 + i])
  end
  # pp(rs:) if $debug
  rs.min
end


def calc
  calc_1(AS, [])
end

r = calc
puts r

if $debug
  pp($bss)
  pp($bss.length)
  pp($bss.keys)
end
