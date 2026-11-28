const std = @import("std");
extern "c" fn printf(format: [*:0]const u8, ...) c_int;

pub fn main() !void {
    const block_size: i64 = 1_000_000_000_000;
    var remainder: i64 = 0;
    var completed: i64 = 0;
    var index: i64 = 1;

    var timer = try std.time.Timer.start();
    while (index <= 100_000_000) : (index += 1) {
        remainder += index;
        if (remainder >= block_size) {
            remainder -= block_size;
            completed += block_size;
        }
    }
    const elapsed_ns = timer.read();
    const seconds = @as(f64, @floatFromInt(elapsed_ns)) / std.time.ns_per_s;

    _ = printf("==========================\nZig\n%lld\n%.9f\n",
        @as(c_longlong, completed + remainder), seconds);
}
