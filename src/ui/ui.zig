pub const UiElement = @import("ui_element.zig").UiElement;

pub const FrameContext = @import("frame_context.zig").FrameContext;

const render_context = @import("render_context.zig");
pub const RenderContext = render_context.RenderContext;
pub const TextCacheEntry = render_context.TextCacheEntry;
pub const TextKey = render_context.TextKey;
pub const FontCacheEntry = render_context.FontCacheEntry;
pub const FontKey = render_context.FontKey;

const ui_context = @import("ui_context.zig");
pub const UiContext = ui_context.UiContext;
pub const KeyState = ui_context.KeyState;
pub const KeyboardState = ui_context.KeyboardState;
pub const MouseState = ui_context.MouseState;

pub const AppContext = @import("app_context.zig").AppContext;

pub const frame = struct {
    pub const processInputs = @import("frame/process_inputs.zig").processInputs;
    pub const hitTest = @import("frame/hit_test.zig").hitTest;
    pub const update = @import("frame/update.zig").update;
    pub const render = @import("frame/render.zig").render;
};

pub const init = @import("app_context.zig").AppContext.init;
