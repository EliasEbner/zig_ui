const std = @import("std");

const UiElement = @import("../../ui_element.zig").UiElement;
const LabelData = @import("../../types/element_data.zig").LabelData;
const Vector2 = @import("../../types/general.zig").Vector2;

const render_context_types = @import("../../render_context.zig");
const TextCacheEntry = render_context_types.TextCacheEntry;
const TextKey = render_context_types.TextKey;
const FontCacheEntry = render_context_types.FontCacheEntry;
const FontKey = render_context_types.FontKey;

const rl = @import("raylib");

const AppContext = @import("../../app_context.zig").AppContext;

pub fn renderLabel(
    allocator: std.mem.Allocator,
    element: *UiElement,
    label_data: *const LabelData,
    context: *AppContext,
    delta_position: Vector2,
) !void {
    // check if text is in cache, if not, create a new text
    var font_cache_entry: FontCacheEntry = undefined;
    const font_key: FontKey = .{
        .size = element.style.font_size,
        .path = element.style.font,
    };

    if (context.render_context.font_cache.contains(font_key)) {
        font_cache_entry =
            context.render_context.font_cache.get(font_key) orelse
            unreachable;
    } else {
        const font = try allocator.create(rl.Font);
        font.* = try rl.loadFontEx(
            font_key.path,
            @intCast(font_key.size),
            null
        );

        font_cache_entry = .{
            .font = font,
        };

        try context.render_context.font_cache.put(font_key, font_cache_entry);
    }

    const c_text = try allocator.dupeSentinel(u8, label_data.text, 0);
    defer allocator.free(c_text);
    const text_size = rl.measureTextEx(
        font_cache_entry.font.*,
        c_text,
        @floatFromInt(element.style.font_size),
        @floatFromInt(element.style.text_spacing),
    );

    // drawing logic
    const actual_position: rl.Vector2 = if (label_data.alignment == .left)
        rl.Vector2{
            .x = element.position.x + delta_position.x,
            .y = element.position.y + delta_position.y,
        }
    else if (label_data.alignment == .right)
        rl.Vector2{
            .x = element.position.x +
                element.size.x -
                text_size.x +
                delta_position.x,
            .y = element.position.y +
                element.size.y -
                text_size.y +
                delta_position.y,
        }
    else
        rl.Vector2{
            .x = element.position.x +
                element.size.x / 2 -
                text_size.x / 2 +
                delta_position.x,
            .y = element.position.y +
                element.size.y -
                text_size.y +
                delta_position.y,
        };

    const color = rl.Color{
        .r = element.style.color.r,
        .g = element.style.color.g,
        .b = element.style.color.b,
        .a = element.style.color.a,
    };
    rl.drawTextEx(
        font_cache_entry.font.*,
        c_text,
        actual_position,
        @floatFromInt(element.style.font_size),
        @floatFromInt(element.style.text_spacing),
        color,
    );
}
