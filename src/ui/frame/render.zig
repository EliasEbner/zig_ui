const std = @import("std");

const render_functions = @import("render_functions.zig");
const renderButton = render_functions.renderButton;
const renderLabel = render_functions.renderLabel;
const renderTextInput = render_functions.renderTextInput;
const renderContainer = render_functions.renderContainer;

const UiElement = @import("../ui_element.zig").UiElement;
const render_context_types = @import("../render_context.zig");
const general_types = @import("../types/general.zig");

const Vector2 = general_types.Vector2;
const TextCacheEntry = render_context_types.TextCacheEntry;
const TextKey = render_context_types.TextKey;
const FontCacheEntry = render_context_types.FontCacheEntry;
const FontKey = render_context_types.FontKey;

const AppContext = @import("../app_context.zig").AppContext;

pub fn render(
    allocator: std.mem.Allocator,
    context: *AppContext,
) !void {
    try renderHelper(allocator, context.render_context.root, context, .{ .x = 0, .y = 0 });
}

pub fn renderHelper(
    allocator: std.mem.Allocator,
    element: *UiElement,
    context: *AppContext,
    delta_position: Vector2,
) !void {
    // TODO: implement rounded corners with drawGeometry

    switch (element.data) {
        .container => {
            renderContainer(element, delta_position);
        },
        .button => |*button_data| {
            renderButton(element, button_data, delta_position);
        },
        .text_input => |*text_input_data| {
            try renderTextInput(allocator, element, text_input_data, context, delta_position);
        },
        .label => |*label_data| {
            try renderLabel(allocator, element, label_data, context, delta_position);
        },
    }

    for (element.children.items) |child| {
        try renderHelper(allocator, child, context, .{
            .x = delta_position.x + element.position.x,
            .y = delta_position.y + element.position.y,
        });
    }
}
