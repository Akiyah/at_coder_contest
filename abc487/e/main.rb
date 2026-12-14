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




def first_divide_by_a
  used_qas = {}
  na = 1
  qa = 9 % A
  qb = 9 % B
  used_qas[qa] = true
  while qa % A != 0
    na += 1
    qa = (qa * 10 + 9) % A
    qb = (qb * 10 + 9) % B
    return nil if used_qas[qa]
    used_qas[qa] = true
  end
  [na, qb]
end

def list_divide_by_b(na, qb)
  used_qb2s = {}
  count_all = 0
  count_non_zero_b = 0
  is_non_zero_b = []

  qb2 = 0
  i = 0
  # x = (10 ** na)
  xb = 10.pow(na, B)
  while true
    qb2 = (qb2 * xb + qb) % B
    return [count_all, count_non_zero_b, is_non_zero_b] if used_qb2s[qb2]
    used_qb2s[qb2] = true

    count_all += 1
    count_non_zero_b += 1 if qb2 != 0
    is_non_zero_b << i if qb2 != 0
    i += 1
  end
end

def calc

  na, qb = first_divide_by_a()
  pp(na:, qb:) if $debug
  return -1 if na == nil

  count_all, count_non_zero_b, is_non_zero_b = list_divide_by_b(na, qb)
  pp(count_all:, count_non_zero_b:, is_non_zero_b: is_non_zero_b[..10]) if $debug
  # pp(list_all:, list_non_zero_b:, is_non_zero_b:) if $debug
  return -1 if count_non_zero_b == 0

  l1 = count_all
  l2 = count_non_zero_b
  pp(l1:, l2:) if $debug

  k = K - 1
  l = na * ((k / l2) * l1 + is_non_zero_b[k % l2] + 1)
  pp(l:) if $debug
  (10.pow(l, MOD) - 1) % MOD
end



puts calc
