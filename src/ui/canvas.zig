const std = @import("std");
const sdl = @import("../sdl/sdl.zig");
const general_types = @import("types/general.zig");

const Renderer = sdl.Renderer;

const Color = general_types.Color;

pub const TextKeyContext = struct {
    pub fn hash(_: TextKeyContext, key: TextKey) u64 {
        var hasher = std.hash.Wyhash.init(0);

        hasher.update(key.text);
        hasher.update(std.mem.asBytes(&key.font_size));
        hasher.update(std.mem.asBytes(&key.color));

        return hasher.final();
    }
    pub fn eql(_: TextKeyContext, value1: TextKey, value2: TextKey) bool {
        return value1.color.r == value2.color.r and
            value1.color.g == value2.color.g and
            value1.color.b == value2.color.b and
            value1.color.a == value2.color.a and
            value1.font_size == value2.font_size and
            std.mem.eql(u8, value1.text, value2.text);
    }
};

pub const TextKey = struct {
    text: []const u8,
    font_size: u32,
    color: Color,
};

pub const TextCacheEntry = struct {
    text: *sdl.ttf.Text,
    w: f32,
    h: f32,
};

pub const Canvas = struct {
    renderer: *Renderer,
    font: *sdl.c.TTF_Font,
    text_cache: std.HashMap(
        TextKey,
        TextCacheEntry,
        TextKeyContext,
        std.hash_map.default_max_load_percentage,
    ),
    text_engine: *sdl.ttf.TextEngine,

    pub fn init(
        allocator: std.mem.Allocator,
        renderer: *Renderer,
        font: *sdl.c.TTF_Font,
        text_engine: *sdl.ttf.TextEngine,
    ) Canvas {
        return Canvas{
            .renderer = renderer,
            .font = font,
            .text_engine = text_engine,
            .text_cache = std.HashMap(
                TextKey,
                TextCacheEntry,
                TextKeyContext,
                std.hash_map.default_max_load_percentage,
            ).init(allocator),
        };
    }
};
