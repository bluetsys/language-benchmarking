
const block = 1_000_000_000_000;
let add = 0;
let completed = 0;
const st = process.hrtime.bigint();

for (let index = 1; index <= 100000000; index++) {
    add += index;
    if (add >= block) {
        add -= block;
        completed += block;
    }
}

const ed = process.hrtime.bigint() - st;

console.log("==========================")
console.log("nodejs")
console.log(completed + add);
console.log(Number(ed) / 1_000_000_000);
