#!/usr/bin/env ruby

# acc n ContestID
# oj t -c " ruby main.rb" -d test
# acc s 


# require "ac-library-rb/priority_queue"
# require "ac-library-rb/segtree"
require "ac-library-rb/dsu"

# pq = AcLibraryRb::PriorityQueue.new

# require 'prime'
# pd = Prime.prime_division(a)

$debug = !ARGV[0].nil?

N = STDIN.gets.chomp.to_i
PS = STDIN.gets.chomp.split.map(&:to_i)
pp(N:, PS:) if $debug
ps = PS.map { |p| p - 1 }
pp(ps:) if $debug

rev = {}
ps.each.with_index do |p, i|
  rev[p] ||= []
  rev[p] << i
end
pp(rev:) if $debug

def calc(ps, rev)
  dsu = AcLibraryRb::DSU.new(N)

  dp = []
  rev.each do |p, is|
    if 1 < is.length
      i0 = is[0]
      is[1..].each do |i|
        dsu.merge(i0, i)
      end
      dp << is
    end
  end

  pp(dsu: dsu.groups) if $debug
  pp(dp:) if $debug

  while 0 < dp.length
    is = dp.shift
    pp(is:) if $debug
    j0 = nil
    jss = []
    is.each do |i|
      js = rev[i]
      pp(i:, js:) if $debug
      if js
        j = js[0]
        jss << js
        if j0
          dsu.merge(j0, js[0])
        else
          j0 = j
        end
      end
    end
    pp(jss:) if $debug
    js_new = jss.flatten
    if 1 < js_new.length
      dp << js_new
      pp(dp:) if $debug
    end
  end

  pp(dsu: dsu.groups) if $debug

  ans = 0
  dsu.groups.each do |group|
    n = group.length
    ans += n * (n - 1) / 2
  end
  ans
end




r = calc(ps, rev)
puts r



