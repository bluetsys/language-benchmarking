package main

import (
	"fmt"
	"time"
)

func main() {
	const block int64 = 1_000_000_000_000
	var add, completed int64
	st := time.Now()

	for i := int64(1); i <= 100000000; i++ {
		add += i
		if add >= block {
			add -= block
			completed += block
		}
	}

	ed := time.Since(st).Seconds()

	fmt.Println("==========================")
	fmt.Println("go")
	fmt.Println(completed + add)
	fmt.Println(ed)
}
