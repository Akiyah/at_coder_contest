#!/usr/bin/env ruby

while true
  a = rand(2..2000)
  b = rand(2..2000)
  k = rand(1..2)

  File.open('test/sample.in', 'w') do |f|
    f.puts [a, b, k].join(' ')
  end
  
  o1 = `ruby main.rb < test/sample.in`
  o2 = `ruby main_simple.rb < test/sample.in`

  pp(a:, b:, k:, o1:, o2:, 'o1 == o2' => o1 == o2)
  unless o1 == o2
    break
  end
end


