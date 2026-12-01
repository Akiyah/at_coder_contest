#!/usr/bin/env ruby

T = 1

# N = 2 * 10 ** 5
# M = 2 * 10 ** 5
N = 2 * 10 ** 4
M = 2 * 10 ** 4

used = {}
UVCS = []
while UVCS.length < M
  u = rand(N) + 1
  v = rand(N) + 1
  c = rand(10 ** 9) + 1
  next if u == v
  u, v = v, u unless u < v

  used[u] ||= {}
  next if used[u][v]

  used[u][v] = true

  UVCS << [u, v, c]
end

puts T
puts [N, M].join(' ')
UVCS.each do |u, v, c|
  puts [u, v, c].join(' ')
end
