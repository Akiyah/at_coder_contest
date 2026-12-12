#!/usr/bin/env ruby


# N = 2 * 10 ** 5
N = 2 * 10 ** 4
PS = [1] + (N - 1).times.map { |i| i + 1 }

puts N
puts PS.join(' ')

