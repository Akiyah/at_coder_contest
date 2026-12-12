#!/usr/bin/env ruby


N = 2 * 10 ** 5
PS = [1] + (N - 1).times.map { |i| i + 1 }

puts N
puts PS.join(' ')

