//! By convention, root.zig is the root source file when making a library. If
//! you are making an executable, the convention is to delete this file and
//! start with main.zig instead.
const std = @import("std");
const testing = std.testing;

export fn add_one(number: i64) i64 {
    return number + 1;
}

test "basic add functionality" {
    try testing.expect(add_one(3) == 4);
}
