const std = @import("std");
const UiElement = @import("../ui_element.zig").UiElement;
const AppContext = @import("../app_context.zig").AppContext;

const rl = @import("raylib");

pub fn update(context: *AppContext) !void {
    return updateHelper(context.ui_context.root, context);
}

fn updateHelper(
    element: *UiElement,
    context: *AppContext,
) !void {
    const ui_context = context.ui_context;
    switch (element.data) {
        .button => |*button| {
            if (ui_context.focused == element and
                ui_context.hovered == element and
                rl.isMouseButtonReleased(rl.MouseButton.left))
            {
                button.clicked = true;
            } else {
                button.clicked = false;
            }
        },
        .text_input => |*text_input| {
            if (ui_context.focused == element) {
                if (ui_context.keyboard.text_input.len != 0) {
                    for (ui_context.keyboard.text_input) |input_char| {
                        try text_input.buffer.insert(context.allocator, text_input.cursor_position, input_char);
                        text_input.cursor_position += 1;
                    }
                }
                if (rl.isKeyPressedRepeat(rl.KeyboardKey.backspace)) {
                    _ = text_input.buffer.orderedRemove(text_input.cursor_position);
                    text_input.cursor_position -= 1;
                }
                if (rl.isKeyPressedRepeat(rl.KeyboardKey.left)) {
                    text_input.cursor_position = @max(0, text_input.cursor_position - 1);
                }
                if (rl.isKeyPressedRepeat(rl.KeyboardKey.right)) {
                    text_input.cursor_position = @min(
                        text_input.buffer.items.len,
                        text_input.cursor_position + 1,
                    );
                }
            }
        },
        else => {},
    }

    for (element.children.items) |child| {
        try updateHelper(child, context);
    }
}
