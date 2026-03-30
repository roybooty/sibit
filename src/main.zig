const std = @import("std");
const base64 = @import("base64.zig");

pub fn main() !void {
    var memory_buffer: [1000]u8 = undefined;
    var fba = std.heap.FixedBufferAllocator.init(&memory_buffer);
    const allocator = fba.allocator();

    const text = "Damn i am so tired";
    const b64 = base64.Base64.init();

    const encode_text = try b64.encode(allocator, text);
    const decode_text = try b64.decode(allocator, "RGFtbiBpIGFtIHNvIHRpcmVk");
    std.debug.print("{s}\n", .{encode_text});
    std.debug.print("{s}\n", .{decode_text});
}
