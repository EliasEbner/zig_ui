const std = @import("std");
const types = @import("types/general.zig");
const UiElement = @import("ui_element.zig").UiElement;

const Vector2 = types.Vector2;
const UiHandle = types.UiHandle;

pub fn initRoot(allocator: std.mem.Allocator, screen_size: Vector2) !UiElement {
    return UiElement{
        .rect = .{
            .position = .{ .x = 0, .y = 0 },
            .size = .{
                .x = screen_size.x,
                .y = screen_size.y,
            },
        },
        .children = try std.ArrayList(*UiElement).initCapacity(allocator, 5),
        .data = .{ .container = .{} },
        .style = .{},
        .allocator = allocator,
    };
}
