const std = @import("std");

const UiElement = @import("../uiElement.zig").UiElement;
const canvas_types = @import("../canvas.zig");
const general_types = @import("../types/general.zig");

const Vector2 = general_types.Vector2;
const Canvas = canvas_types.Canvas;
const TextCacheEntry = canvas_types.TextCacheEntry;
const TextKey = canvas_types.TextKey;

const sdl = @import("../../sdl/sdl.zig");

pub fn render(
    allocator: std.mem.Allocator,
    element: *UiElement,
    canvas: *Canvas,
) !void {
    try renderHelper(allocator, element, canvas, .{ .x = 0, .y = 0 });
    try canvas.renderer.present();
}

pub fn renderHelper(
    allocator: std.mem.Allocator,
    element: *UiElement,
    canvas: *Canvas,
    deltaPosition: Vector2,
) !void {
    // TODO: implement rounded corners with drawGeometry

    switch (element.data) {
        .button, .container, .text_input => {
            const bg = element.style.background_color;
            try canvas.renderer.setDrawColor(.{
                .r = bg.r,
                .g = bg.g,
                .b = bg.b,
                .a = bg.a,
            });
            try canvas.renderer.drawFillRect(.{
                .x = element.position.x + deltaPosition.x,
                .y = element.position.y + deltaPosition.y,
                .w = element.size.x,
                .h = element.size.y,
            });
        },
        .label => |*label_data| {
            var text_cache_entry: TextCacheEntry = undefined;
            const text_key: TextKey = .{
                .color = element.style.color,
                .font_size = element.style.font_size,
                .text = label_data.text,
            };

            // check if text is in cache, if not, create a new text
            if (canvas.text_cache.contains(text_key)) {
                text_cache_entry =
                    canvas.text_cache.get(text_key) orelse unreachable;
            } else {
                const text = try canvas.text_engine.createText(
                    allocator,
                    canvas.font,
                    text_key.text,
                );
                const text_size = try text.getSize();

                text_cache_entry = TextCacheEntry{
                    .text = text,
                    .w = @floatFromInt(text_size.x),
                    .h = @floatFromInt(text_size.y),
                };

                try canvas.text_cache.put(text_key, text_cache_entry);
            }

            // drawing logic
            const actual_position: Vector2 = if (label_data.alignment == .left)
                Vector2{
                    .x = element.position.x + deltaPosition.x,
                    .y = element.position.y + deltaPosition.y,
                }
            else if (label_data.alignment == .right)
                Vector2{
                    .x = element.position.x +
                        element.size.x -
                        text_cache_entry.w +
                        deltaPosition.x,
                    .y = element.position.y +
                        element.size.y -
                        text_cache_entry.h +
                        deltaPosition.y,
                }
            else
                Vector2{
                    .x = element.position.x +
                        element.size.x / 2 -
                        text_cache_entry.w / 2 +
                        deltaPosition.x,
                    .y = element.position.y +
                        element.size.y -
                        text_cache_entry.h +
                        deltaPosition.y,
                };
            const color = element.style.color;
            try text_cache_entry.text.setDrawColor(.{
                .r = color.r,
                .g = color.g,
                .b = color.b,
                .a = color.a,
            });

            try text_cache_entry.text.draw(.{
                .x = actual_position.x,
                .y = actual_position.y,
            });
        },
    }

    for (element.children.items) |child| {
        try renderHelper(allocator, child, canvas, .{
            .x = deltaPosition.x + element.position.x,
            .y = deltaPosition.y + element.position.y,
        });
    }
}
