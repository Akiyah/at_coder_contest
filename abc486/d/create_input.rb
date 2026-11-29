#!/usr/bin/env ruby

N = 6000

LPS = []
LPS << [1, rand(10 ** 9)]
LPS << [2, rand(10 ** 9)]

(N - 2).times do |i|
  LPS << [3, rand(10 ** 9)]
end

puts N
LPS.each do |l, p|
  puts [l, p].join(' ')
end
