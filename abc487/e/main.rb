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
  qm = 9 % MOD
  used_qas[qa] = true
  while qa % A != 0
    na += 1
    qa = (qa * 10 + 9) % A
    qb = (qb * 10 + 9) % B
    qm = (qm * 10 + 9) % MOD
    return nil if used_qas[qa]
    used_qas[qa] = true
  end
  [na, qa, qb, qm]
end

def list_divide_by_b(na, qa, qb, qm)
  used_qb2s = {}
  list_all = []
  list_non_zero_b = []
  is_non_zero_b = []

  qa2 = 0
  qb2 = 0
  qm2 = 0
  i = 0
  x = (10 ** na)
  while true
    qa2 = (qa2 * x + qa) % A
    qb2 = (qb2 * x + qb) % B
    qm2 = (qm2 * x + qm) % MOD
    return [list_all, list_non_zero_b, is_non_zero_b] if used_qb2s[qa]
    used_qb2s[qb2] = true

    list_all << qm2
    list_non_zero_b << qm2 if qb2 != 0
    is_non_zero_b << i if qb2 != 0
    i += 1
  end
end

def calc

  na, qa, qb, qm = first_divide_by_a()
  pp(na:, qa:, qb:, qm:) if $debug
  return -1 if na == nil

  list_all, list_non_zero_b, is_non_zero_b = list_divide_by_b(na, qa, qb, qm)
  pp(list_all: list_all[..10], list_non_zero_b: list_non_zero_b[..10], is_non_zero_b: is_non_zero_b[..10]) if $debug
  # pp(list_all:, list_non_zero_b:, is_non_zero_b:) if $debug
  return -1 if list_non_zero_b.length == 0

  l1 = list_all.length
  l2 = list_non_zero_b.length
  pp(l1:, l2:) if $debug

  l = na * ((K / l2) * l1 + is_non_zero_b[K % l2])
  pp(l:) if $debug
  (10.pow(l, MOD) - 1) % MOD
end



puts calc
