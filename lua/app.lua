local clock = require('socket').gettime
local block = 1000000000000
local completed = 0
local add = 0
local st = clock()

for index = 1, 100000000, 1 do
    add = add + index
    if add >= block then
        add = add - block
        completed = completed + block
    end
end

local ed = clock() - st

print("==========================")
print("lua")
print(string.format("%.0f", completed + add))
print(ed)
