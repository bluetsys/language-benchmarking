use strict;
use warnings;
use Time::HiRes qw(clock_gettime CLOCK_MONOTONIC);

my $block = 1_000_000_000_000;
my $completed = 0;
my $add = 0;
my $index = 0;

my $st = clock_gettime(CLOCK_MONOTONIC);
for $index (1..100000000){
    $add += $index;
    if ($add >= $block) {
        $add -= $block;
        $completed += $block;
    }
}
my $en = clock_gettime(CLOCK_MONOTONIC) - $st;

print("==========================","\n");
print("perl","\n");
print($completed + $add,"\n");
print(sprintf("%.9f", $en),"\n");
