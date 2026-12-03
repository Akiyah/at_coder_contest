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

def calc_for_v(uvtc_by_c, edge_2_nodes, c, v, tc)
  max_tc = 0
  ucs = edge_2_nodes[v]
  ucs.each do |u2, c2|
    # return max_tc unless c < c2
    next unless c < c2
    next if tc + c2 <= (uvtc_by_c[c2].dig(v, u2) || 0)

    uvtc_by_c[c2] ||= {}
    uvtc_by_c[c2][v] ||= {}
    uvtc_by_c[c2][v][u2] = tc + c2
    pp(type: 'push', c: c2, u: v, v: u2, tc: tc + c2) if $debug

    max_tc = [tc + c2, max_tc].max
  end
  max_tc
end

def calc(n, m, uvcs)
  max_tc = 0

  edge_2_nodes = {}
  cs = []
  uvtc_by_c = {}

  uvcs.sort_by { |u, v, c| c }.reverse.each do |u, v, c|
    edge_2_nodes[u] ||= []
    edge_2_nodes[u] << [v, c]
    edge_2_nodes[v] ||= []
    edge_2_nodes[v] << [u, c]

    cs << c
    uvtc_by_c[c] ||= {}
    uvtc_by_c[c][u] ||= {}
    uvtc_by_c[c][u][v] = c
    uvtc_by_c[c][v] ||= {}
    uvtc_by_c[c][v][u] = c
  end

  max_tc = cs[0]

  cs.reverse.each do |c|
    pp(c:) if $debug

    uvtcs = uvtc_by_c[c].map { |u, vtcs| vtcs.map { |v, tc| [u, v, tc] } }.flatten(1).sort_by { |u, v, tc| -tc }
    uvtcs.each do |u, v, tc|
      pp(u:, v:, tc:) if $debug

      max_tc0 = calc_for_v(uvtc_by_c, edge_2_nodes, c, v, tc)
      max_tc = [max_tc0, max_tc].max if max_tc0
    end
  end

  max_tc
end


T.times do |t|
  n, m = STDIN.gets.chomp.split.map(&:to_i)
  uvcs = (1..m).map do
    STDIN.gets.chomp.split.map(&:to_i)
  end
  puts calc(n, m, uvcs)
end





