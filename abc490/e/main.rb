#!/usr/bin/env ruby

# acc n ContestID
# oj t -c " ruby main.rb" -d test
# acc s 


# require "ac-library-rb/priority_queue"
# require "ac-library-rb/segtree"
# require "ac-library-rb/dsu"
require "ac-library-rb/lazy_segtree"

$debug = !ARGV[0].nil?

N, K = STDIN.gets.chomp.split.map(&:to_i)
AS = STDIN.gets.chomp.split.map(&:to_i)
pp(N:, K:, AS:) if $debug

MOD = 10 ** 6
INF = 10 ** 10 * MOD


def seg_to_s(seg)
  n = seg.instance_variable_get(:@n)
  n.times.map { |i| seg.get(i) }
end

def calc
  e = INF
  id = 0
  op = proc { |x, y| [x, y].min }
  mapping = proc { |f, x| f + x }
  composition = proc { |f, g| f + g }
  ais = AS.map.with_index { |a, i| a * MOD + i }
  seg = AcLibraryRb::LazySegtree.new(ais, e, id, op, mapping, composition)
  pp(seg: seg_to_s(seg)) if $debug

  ds = []
  r = 0
  N.times do |i|
    k = [K, N - i].min
    pp(i:, k:) if $debug
    a_i = seg.get(i) / MOD
    while 0 < a_i
      aj = seg.prod(i, i + k) # 区間内の最小
      pp(aj:) if $debug
      a_j = aj / MOD
      j = aj % MOD

      seg.apply(i, i + k, -a_j * MOD)
      k = j - i
      a_i -= a_j
      r += 1
      pp(i:, k:, a_i:, a_j:, j:, seg: seg_to_s(seg), r:) if $debug
    end
  end

  r
end



puts calc

