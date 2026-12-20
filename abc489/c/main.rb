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

N, Q = STDIN.gets.chomp.split.map(&:to_i)
LRS = (1..N).map do
  STDIN.gets.chomp.split.map(&:to_i)
end
SES = (1..Q).map do
  STDIN.gets.chomp.split.map(&:to_i)
end


ts = []
ls = {}
rs = {}
LRS.each.with_index do |(l, r), i|
  ts << l
  ts << r
  ls[l] ||= []
  ls[l] << i
  rs[r] ||= []
  rs[r] << i
end
ss = {}
es = {}
SES.each.with_index do |(s, e), i|
  ts << s
  ts << e
  ss[s] ||= []
  ss[s] << i
  es[e] ||= []
  es[e] << i
end
pp(ts:) if $debug
pp(ls:, rs:, ss:, es:) if $debug

ts_sorted = ts.uniq.sort
pp(ts_sorted:) if $debug

ans = []
used_rooms = 0
sum_used_rooms = 0
start_used_rooms = []
start_sum_used_rooms = []
ts_sorted.each do |t|
  pp(t:) if $debug

  if es[t]
    es[t].each do |i|
      pp('start_used_rooms[i]' =>  start_used_rooms[i], 'start_sum_used_rooms[i]' => start_sum_used_rooms[i], sum_used_rooms:) if $debug
      ans[i] = N - (start_used_rooms[i] + sum_used_rooms - start_sum_used_rooms[i])
    end
    pp(ans:) if $debug
  end
  if rs[t]
    used_rooms -= rs[t].length
  end
  if ss[t]
    ss[t].each do |i|
      start_used_rooms[i] = used_rooms
      start_sum_used_rooms[i] = sum_used_rooms
    end
  end
  if ls[t]
    used_rooms += ls[t].length
    sum_used_rooms += ls[t].length
  end
end



ans.each do |a|
  puts a
end


