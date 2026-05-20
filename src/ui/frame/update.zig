const std = @import("std");
const UiElement = @import("../uiElement.zig").UiElement;
const UiContext = @import("../uiContext.zig").UiContext;

pub fn update(
    allocator: std.mem.Allocator,
    element: *UiElement,
    context: *UiContext,
) !void {
    switch (element.data) {
        .button => |*button| {
            if (context.focused == element and
                context.hovered == element and
                context.mouse.left.released)
            {
                button.clicked = true;
            } else {
                button.clicked = false;
            }
        },
        .text_input => |*text_input| {
            if (context.focused == element) {
                if (context.keyboard.text_input.len != 0) {
                    for (context.keyboard.text_input) |input_char| {
                        try text_input.buffer.insert(allocator, text_input.cursor_position, input_char);
                        text_input.cursor_position += 1;
                    }
                }
                if (context.keyboard.backspace.pressed) {
                    _ = text_input.buffer.orderedRemove(text_input.cursor_position);
                    text_input.cursor_position -= 1;
                }
                if (context.keyboard.left.pressed) {
                    text_input.cursor_position = @max(0, text_input.cursor_position - 1);
                }
                if (context.keyboard.right.pressed) {
                    text_input.cursor_position = @min(
                        text_input.buffer.items.len,
                        text_input.cursor_position + 1,
                    );
                }
            }
        },
        else => {},
    }
}
