//! By convention, root.zig is the root source file when making a library. If
//! you are making an executable, the convention is to delete this file and
//! start with main.zig instead.
const std = @import("std");
const testing = std.testing;

pub fn leftpad(str: []const u8, len: usize, ch: u8, alloc: std.mem.Allocator) ![]u8 {
    if (str.len >= len) {
        return alloc.dupe(u8, str);
    }

    var result = try alloc.alloc(u8, len);
    errdefer alloc.free(result);

    @memset(result[0 .. len - str.len], ch);
    @memcpy(result[len - str.len ..], str);

    return result;
}

test {
    const result = try leftpad("larg test", 3, ' ', testing.allocator);
    defer testing.allocator.free(result);
    std.debug.print("Test: '{s}'\n", .{result});
    if (!std.mem.eql(u8, result, "larg test")) return error.FailedTest;
}

test {
    const result = try leftpad("abc", 5, ' ', testing.allocator);
    defer testing.allocator.free(result);
    std.debug.print("Test: '{s}'\n", .{result});
    if (!std.mem.eql(u8, result, "  abc")) return error.FailedTest;
}
