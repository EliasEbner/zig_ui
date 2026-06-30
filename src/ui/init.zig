const std = @import("std");
const types = @import("types/general.zig");
const UiElement = @import("ui_element.zig").UiElement;

const Vector2 = types.Vector2;

pub fn initRoot(allocator: std.mem.Allocator, screen_size: Vector2) !UiElement {
    return UiElement{
        .position = .{ .x = 0, .y = 0 },
        .size = screen_size,
        .children = try std.ArrayList(*UiElement).initCapacity(allocator, 5),
        .data = .{ .container = .{} },
        .style = .{},
    };
}
