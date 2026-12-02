#!/usr/bin/env ruby

require 'rblineprof'
require 'rblineprof-report'


# カレントディレクトリ以下のRubyファイルを対象にする
target = /#{Dir.pwd}\/./

profile = lineprof(target) do

  N = 5 * 10 ** 5

  require "ac-library-rb/priority_queue"

  # u : 10 ** 5
  # v : 10 ** 5
  # c : 10 ** 5
  # tc : 10 ** 5

  data = N.times.map do
    [
      rand(10 ** 5),
      rand(10 ** 5),
      rand(10 ** 5),
      rand(10 ** 5),
    ]
  end


  pq1 = AcLibraryRb::PriorityQueue.new { |(u1, v1, c1, tc1), (u2, v2, c2, tc2)|
    c1 == c2 ? tc1 < tc2 : c1 < c2
  }

  data.each do |u, v, c, tc|
    pq1 << [u, v, c, tc]
  end

  while !pq1.empty?
    pq1.pop
  end


  data2 = data.map { |u, v, c, tc| u * (10 ** 15) + v * (10 ** 10) + c * (10 ** 5) + tc }

  pq2 = AcLibraryRb::PriorityQueue.new { |z1, z2|
    z1 < z2
  }

  data2.each do |z|
    pq2 << z
  end

  while !pq2.empty?
    pq2.pop
  end

end

LineProf.report(profile)
