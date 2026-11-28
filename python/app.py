import time
import sys

block = 1_000_000_000_000
completed = 0
add = 0
st = time.perf_counter()

for index in range(1, 100000001):
    add += index
    if add >= block:
        add -= block
        completed += block
 
en = time.perf_counter() - st

print("==========================")
if( len(sys.argv) > 1):
     print("python - ", sys.argv[1] )
else:
    print("python")
print(completed + add)
print(format(en,'.8f'))
