#!/usr/bin/env ruby

N = 10 ** 5
# N = 10 ** 4
K = N / 2
AS = N.times.map { rand(1..(10 ** 9)) }

puts [N, K].join(' ')
puts AS.join(' ')
