const std = @import("std");
const print = std.debug.print;

pub fn main() !void {
    const str = [_]u8{0xff};
    const bit_array_length = @divFloor(str.len * 8, 6) * 6 + 6;
    var bit_array = [_]u8{0} ** bit_array_length;

    for (str, 0..str.len) |byte, i| {
        for ([8]u3{ 0, 1, 2, 3, 4, 5, 6, 7 }) |j| {
            const k = 7 - j;
            bit_array[i * 8 + j] = (byte & (@as(u8, 1) << k)) >> k;
        }
    }

    print("{any}\n", .{bit_array});
    print("{d}\n", .{bit_array_length});
}
