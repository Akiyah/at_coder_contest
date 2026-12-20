#!/usr/bin/env ruby

# acc n ContestID
# oj t -c " ruby main.rb" -d test
# acc s 


N = 2 * 10 ** 4
Q = 2 * 10 ** 4
LRS = (1..N).map do
  l = rand(0..10 ** 8)
  r = rand((l + 1)..10 ** 9)
  [l, r]
end
SES = (1..Q).map do
  s = rand(0..10 ** 8)
  e = rand((s + 1)..10 ** 9)
  [s, e]
end

puts [N, Q].join(' ')
LRS.each do |x|
  puts x.join(' ')
end
SES.each do |x|
  puts x.join(' ')
end
