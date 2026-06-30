const std = @import("std");

pub const ContainerData = struct {};

pub const ButtonData = struct {
    clicked: bool,
};

pub const TextInputData = struct {
    buffer: std.ArrayList(u8),
    cursor_position: usize,
    caret_blinking_start_time: ?f32 = null,
};

pub const LabelData = struct {
    text: []const u8,
    alignment: enum { center, left, right } = .left,
};
