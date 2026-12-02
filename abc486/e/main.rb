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
  max_tc = 0

  edge_2_nodes = {}
  cs = []
  uvtc_by_c = {}

  uvcs.sort_by { |u, v, c| c }.reverse.each do |u, v, c|
    edge_2_nodes[u] ||= []
    edge_2_nodes[u] << [u, v, c]
    edge_2_nodes[v] ||= []
    edge_2_nodes[v] << [u, v, c]

    cs << c
    uvtc_by_c[c] ||= []
    uvtc_by_c[c] << [u, v, c]
    uvtc_by_c[c] << [v, u, c]
  end

  # edge_2_nodes.each do |u, nodes|
  #   nodes.sort_by! { |u, v, c| -c }
  # end

  # cs.sort!
  max_tc = cs.max

  used_edges = {}

  cs.reverse.each do |c|
    pp(c:) if $debug

    uvtcs = uvtc_by_c[c].sort_by { |u, v, tc| -tc }
    uvtcs.each do |u, v, tc|
      pp(u:, v:, tc:) if $debug
      next if used_edges.dig(u, v)
      used_edges[u] ||= {}
      used_edges[u][v] = true
      pp('next') if $debug

      edge_2_nodes[v].each do |u2, v2, c2|
        # next unless c < c2
        break unless c < c2

        v3 = (u2 == v ? v2 : u2)
        next if used_edges.dig(v, v3)

        uvtc_by_c[c2] << [v, v3, tc + c2]
        pp(type: 'push', c: c2, u: v, v: v3, tc: tc + c2) if $debug

        max_tc = [tc + c2, max_tc].max
      end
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





