using Printf

function main()
    
    block = Int64(1_000_000_000_000)
    completed = Int64(0)
    add = Int64(0)
    st = time_ns();

    for index in 1:100000000
        add += index
        if add >= block
            add -= block
            completed += block
        end
    end
    elapsed = (time_ns() - st) / 1_000_000_000

    println("==========================")
    println("julia")
    println(completed + add)
    @printf("%.9f\n", elapsed)
end;

main()
