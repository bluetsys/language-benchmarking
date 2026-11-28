<?php

const BLOCK_SIZE = 1_000_000_000_000;
$remainder = 0;
$completed = 0;

$start = hrtime(true);
for ($index = 1; $index <= 100_000_000; ++$index) {
    $remainder += $index;
    if ($remainder >= BLOCK_SIZE) {
        $remainder -= BLOCK_SIZE;
        $completed += BLOCK_SIZE;
    }
}
$finish = hrtime(true);

printf(
    "==========================\nPHP (CLI, JIT off)\n%d\n%.9F\n",
    $completed + $remainder,
    ($finish - $start) / 1_000_000_000
);
