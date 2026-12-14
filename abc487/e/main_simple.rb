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

MOD = 998244353
A, B, K = STDIN.gets.chomp.split.map(&:to_i)


pp(A:, B:, K:) if $debug



def calc
  x = 0
  k = 0
  qas = {}
  10000.times do |i|
    x = x * 10 + 9
    # pp(i:, 'x % A': x % A, 'x % B': x % B, x:) if $debug
    # pp(i:, 'x % A': x % A, 'qas[x % A]': qas[x % A],  'x % B': x % B) if $debug
    # if x % A == 0 && x % B != 0
      pp(i:, 'x % A': x % A, 'qas[x % A]': qas[x % A],  'x % B': x % B) if $debug
    # end
    # if qas[x % A]
    #   pp(i:, 'qas[x % A]': qas[x % A]) if $debug
    # end
    k += 1 if x % A == 0 && x % B != 0
    qas[x % A] = true
    return x % MOD if k == K
  end

  -1
end

puts calc
