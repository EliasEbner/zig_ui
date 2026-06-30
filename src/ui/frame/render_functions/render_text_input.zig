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
    element: *UiElement,
    text_input_data: *TextInputData,
    context: *AppContext,
    delta_position: Vector2,
) !void {
    const color = rl.Color{
        .r = element.style.background_color.r,
        .g = element.style.background_color.g,
        .b = element.style.background_color.b,
        .a = element.style.background_color.a,
    };
    rl.drawRectangle(
        @intFromFloat(element.rect.position.x + delta_position.x),
        @intFromFloat(element.rect.position.y + delta_position.y),
        @intFromFloat(element.rect.size.x),
        @intFromFloat(element.rect.size.y),
        color,
    );

    const label_data: LabelData = .{ .text = text_input_data.buffer.items };
    const c_text = try context.allocator.dupeSentinel(u8, label_data.text, 0);
    // TODO: move away from default font
    const text_width = rl.measureText(c_text, @intCast(element.style.font_size));

    try renderLabel(element, &label_data, context, .{
        .x = element.rect.position.x + delta_position.x,
        .y = element.rect.position.y + delta_position.y,
    });

    // caret
    // TODO: animation
    // if ()
    rl.drawRectangle(
        @as(i32, @intFromFloat(element.rect.position.x + delta_position.x)) + text_width,
        @intFromFloat(element.rect.position.y + delta_position.y),
        2,
        @intCast(element.style.font_size), // TODO: remove this and replace with actual height
        rl.Color.black,
    );
}
