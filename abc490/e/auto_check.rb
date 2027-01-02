#!/usr/bin/env ruby

N = 10
K = 5

1000.times do
  as = N.times.map { rand(1..20) }

  File.open('test/auto_check.in', 'w') do |f|
    f.puts [N, K].join(' ')
    f.puts as.join(' ')
  end

  out1 = `ruby main_simple.rb < test/auto_check.in`
  out2 = `ruby main_simple2.rb < test/auto_check.in`
  d = out1.to_i - out2.to_i 

  pp(out1:, out2:, d:)

  if 3 <= d
    exit
  end
end
