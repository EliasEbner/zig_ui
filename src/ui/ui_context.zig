const std = @import("std");

const UiElement = @import("ui_element.zig").UiElement;

const types = @import("types/general.zig");
const Vector2 = types.Vector2;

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

    scope_stack: std.ArrayList(*UiElement),
    root: *UiElement,

    pub fn init(allocator: std.mem.Allocator, root: *UiElement) !UiContext {
        var scope_stack = try std.ArrayList(*UiElement).initCapacity(allocator, 10);
        try scope_stack.append(allocator, root);
        return UiContext{
            .keyboard = .{},
            .root = root,
            .scope_stack = scope_stack,
        };
    }

    pub fn deinit(_: *UiContext) void {
        // TODO:
    }
};
