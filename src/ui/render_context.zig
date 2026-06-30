const std = @import("std");
const general_types = @import("types/general.zig");

const UiElement = @import("ui_element.zig").UiElement;

const Color = general_types.Color;
const UiHandle = general_types.UiHandle;
const rl = @import("raylib");

pub const FontKeyContext = struct {
    pub fn hash(_: FontKeyContext, key: FontKey) u64 {
        var hasher = std.hash.Wyhash.init(0);

        hasher.update(key.path);
        hasher.update(std.mem.asBytes(&key.size));

        return hasher.final();
    }

    pub fn eql(_: FontKeyContext, value1: FontKey, value2: FontKey) bool {
        return value1.size == value2.size and
            std.mem.eql(u8, value1.path, value2.path);
    }
};

pub const FontKey = struct {
    path: [:0]const u8,
    size: u32,
};

pub const FontCacheEntry = struct {
    font: *const rl.Font,
};

pub const RenderContext = struct {
    font_cache: std.HashMap(
        FontKey,
        FontCacheEntry,
        FontKeyContext,
        std.hash_map.default_max_load_percentage,
    ),

    pub fn init(allocator: std.mem.Allocator) RenderContext {
        return RenderContext{
            .font_cache = std.HashMap(
                FontKey,
                FontCacheEntry,
                FontKeyContext,
                std.hash_map.default_max_load_percentage,
            ).init(allocator),
        };
    }

    pub fn deinit(self: *RenderContext) void {
        self.font_cache.deinit();
    }
};
