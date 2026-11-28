/* Online Scala Compiler */
object HelloWorld {
   def main(args: Array[String]) {
       
       val block = 1000000000000L
       var completed = 0L
       var add = 0L
       var index = 1
       
       val st = System.nanoTime()
       while (index <= 100000000) {
          add += index
          if (add >= block) {
             add -= block
             completed += block
          }
          index += 1
       }
       val et = System.nanoTime() - st
       
       println("==========================");
       println("scala");
       println(completed + add)
       println(et / 1000000000.0)
   }
}
