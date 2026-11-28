import Foundation

let block: Int64 = 1_000_000_000_000
var completed: Int64 = 0
var add: Int64 = 0
let st = DispatchTime.now()
for index: Int64 in 1...100000000 {
    add += index
    if add >= block {
        add -= block
        completed += block
    }
}
let ed = DispatchTime.now()
let nanoTime = ed.uptimeNanoseconds - st.uptimeNanoseconds

print("==========================")
print("swift")
print(completed + add)
print(Double(nanoTime) / 1_000_000_000 )
