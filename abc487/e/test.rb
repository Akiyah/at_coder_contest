#!/usr/bin/env ruby

(2..100).each do |a|
  (2..100).each do |b|

    File.open('test/sample.in', 'w') do |f|
      f.puts [a, b, 1].join(' ')
    end
    
    o1 = `ruby main.rb < test/sample.in`
    o2 = `ruby main_simple.rb < test/sample.in`

    pp(a:, b:, o1:, o2:, 'o1 == o2' => o1 == o2)
    unless o1 == o2
      break
    end
  end
end


