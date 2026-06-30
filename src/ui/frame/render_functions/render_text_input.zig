const std = @import("std");

const UiElement = @import("../../ui_element.zig").UiElement;
const Vector2 = @import("../../types/general.zig").Vector2;

const renderLabel = @import("render_label.zig").renderLabel;

const element_data = @import("../../types/element_data.zig");
const TextInputData = element_data.TextInputData;
const LabelData = element_data.LabelData;

const render_context_types = @import("../../render_context.zig");

const AppContext = @import("../../app_context.zig").AppContext;

const rl = @import("raylib");

pub fn renderTextInput(
    allocator: std.mem.Allocator,
    element: *UiElement,
    text_input_data:* TextInputData,
    context: *AppContext,
    delta_position: Vector2,
) !void {
    const color = rl.Color {
        .r = element.style.background_color.r,
        .g = element.style.background_color.g,
        .b = element.style.background_color.b,
        .a = element.style.background_color.a,
    };
    rl.drawRectangle(
        @intFromFloat(element.position.x + delta_position.x),
        @intFromFloat(element.position.y + delta_position.y),
        @intFromFloat(element.size.x),
        @intFromFloat(element.size.y),
        color,
    );

    const label_data: LabelData = .{ .text = text_input_data.buffer.items };
    const c_text = try allocator.dupeSentinel(u8, label_data.text, 0);
    // TODO: move away from default font
    const text_width = rl.measureText(c_text, @intCast(element.style.font_size));

    try renderLabel(allocator, element, &label_data, context, .{
        .x = element.position.x + delta_position.x,
        .y = element.position.y + delta_position.y,
    });

    // caret
    // TODO: animation
    // if ()
    rl.drawRectangle(
        @as(i32, @intFromFloat(element.position.x + delta_position.x)) + text_width,
        @intFromFloat(element.position.y + delta_position.y),
        2,
        @intCast(element.style.font_size), // TODO: remove this and replace with actual height
        rl.Color.black,
    );
}
