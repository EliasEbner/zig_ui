const UiElement = @import("uiElement.zig").UiElement;
const Vector2 = @import("types/general.zig").Vector2;

pub const KeyState = struct {
    down: bool = false,
    pressed: bool = false,
    released: bool = false,
};

pub const MouseState = struct {
    left: KeyState = .{},
    middle: KeyState = .{},
    right: KeyState = .{},

    position: Vector2 = .{ .x = 0, .y = 0 },
};

pub const KeyboardState = struct {
    text_input: [64]u8 = undefined,
    text_length: usize = 0,

    backspace: KeyState = .{},
    enter: KeyState = .{},
    left_shift: KeyState = .{},
    right_shift: KeyState = .{},
    up: KeyState = .{},
    right: KeyState = .{},
    down: KeyState = .{},
    left: KeyState = .{},

    pub fn appendCharToText(self: *KeyboardState, char: u8) void {
        if (self.text_length >= self.text_input.len) return;

        self.text_input[self.text_length] = char;
        self.text_length += 1;
    }
};

pub const UiContext = struct {
    mouse: MouseState = .{},
    keyboard: KeyboardState = .{},

    hovered: ?*UiElement = null,
    active: ?*UiElement = null,
    focused: ?*UiElement = null,

    running: bool = true,

    pub fn init() UiContext {
        return UiContext{
            .mouse = .{},
            .keyboard = .{},
        };
    }
};
