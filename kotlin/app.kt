fun main() {
    val block = 1_000_000_000_000L
    var completed = 0L
    var add = 0L
    val startTime = System.nanoTime()

    for (count in 1..100000000) {
        add += count
        if (add >= block) {
            add -= block
            completed += block
        }
    }

    val endTime = System.nanoTime() - startTime
    
    println("==========================")
    println("kotlin - java");
    println(completed + add)
    println(endTime / 1_000_000_000.0)
}
