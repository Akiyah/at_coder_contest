#!/usr/bin/env ruby

# acc n ContestID
# oj t -c " ruby main.rb" -d test
# acc s 


# require "ac-library-rb/priority_queue"
# require "ac-library-rb/segtree"
# require "ac-library-rb/dsu"


# require 'prime'
# pd = Prime.prime_division(a)

$debug = !ARGV[0].nil?

T = STDIN.gets.chomp.to_i

def calc(n, m, uvcs)
  max_t = 0

  uvtc_by_c = uvcs.group_by { |u, v, c| c }
  pp(uvtc_by_c:) if $debug
  cs = uvtc_by_c.keys.sort

  ts = {}

  cs.each do |c|
    pp(c:) if $debug
    ts_new = {}

    uvtc_by_c[c].each do |u, v, c|
      # u -> v
      c_new = (ts[u] || 0) + c
      ts_new[v] = [ts_new[v] || 0, c_new].max

      # v -> u
      c_new = (ts[v] || 0) + c
      ts_new[u] = [ts_new[u] || 0, c_new].max
    end
    pp(ts_new:) if $debug
    ts.update(ts_new) {|u, t, t_new| [t, t_new].max }
    pp(ts:) if $debug
  end

  ts.values.max
end


T.times do |t|
  n, m = STDIN.gets.chomp.split.map(&:to_i)
  uvcs = (1..m).map do
    STDIN.gets.chomp.split.map(&:to_i)
  end
  puts calc(n, m, uvcs)
end

