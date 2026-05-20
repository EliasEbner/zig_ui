const std = @import("std");

const c = @import("../c.zig").c;
const types = @import("../types.zig");
const Text = @import("text.zig").Text;

pub const TextEngine = struct {
    const Self = @This();

    handle: *c.TTF_TextEngine,

    pub fn createText(
        self: *Self,
        allocator: std.mem.Allocator,
        font: *c.TTF_Font,
        text: []const u8,
    ) !*Text {
        const result = c.TTF_CreateText(self.handle, font, text.ptr, text.len);
        if (result == null) {
            return error.CreateTextFailed;
        }

        const newText = try allocator.create(Text);
        newText.* = .{
            .handle = result,
            .allocator = allocator,
        };

        return newText;
    }
};
