const UiElement = @import("ui_element.zig").UiElement;
const Vector2 = @import("types/general.zig").Vector2;

pub const KeyboardState = struct {
    text_input: [64]u8 = undefined,
    text_length: usize = 0,

    pub fn appendCharToText(self: *KeyboardState, char: u8) void {
        if (self.text_length >= self.text_input.len) return;

        self.text_input[self.text_length] = char;
        self.text_length += 1;
    }
};

pub const UiContext = struct {
    keyboard: KeyboardState = .{},

    hovered: ?*UiElement = null,
    active: ?*UiElement = null,
    focused: ?*UiElement = null,

    pub fn init() UiContext {
        return UiContext{
            .keyboard = .{},
        };
    }
};
