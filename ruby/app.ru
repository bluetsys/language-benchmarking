block = 1_000_000_000_000
completed = 0
sum = 0
st = Process.clock_gettime(Process::CLOCK_MONOTONIC)
for index in 1..100000000
    sum += index
    if sum >= block
        sum -= block
        completed += block
    end
end

ed = Process.clock_gettime(Process::CLOCK_MONOTONIC) - st

puts "=========================="
puts "ruby"
puts completed + sum
puts ed
