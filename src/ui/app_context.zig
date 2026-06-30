const std = @import("std");

const UiContext = @import("ui_context.zig").UiContext;
const RenderContext = @import("render_context.zig").RenderContext;
const FrameContext = @import("frame_context.zig").FrameContext;

const Vector2 = @import("types/general.zig").Vector2;

const UiElement = @import("ui_element.zig").UiElement;

const initRoot = @import("init.zig").initRoot;

pub const AppContext = struct {
    ui_context: *UiContext,
    render_context: *RenderContext,
    frame_context: *FrameContext,

    allocator: std.mem.Allocator,

    pub fn init(
        allocator: std.mem.Allocator,
        window_size: Vector2,
    ) !AppContext {
        const root = try allocator.create(UiElement);
        root.* = try initRoot(allocator, .{
            .x = window_size.x,
            .y = window_size.y,
        });

        const frame_context = try allocator.create(FrameContext);
        frame_context.* = FrameContext.init();
        const ui_context = try allocator.create(UiContext);
        ui_context.* = UiContext.init();
        const render_context = try allocator.create(RenderContext);
        render_context.* = RenderContext.init(allocator, root);

        return .{
            .frame_context = frame_context,
            .ui_context = ui_context,
            .render_context = render_context,
            .allocator = allocator,
        };
    }

    pub fn deinit(self: *AppContext) void {
        self.allocator.destroy(self.frame_context);
        self.allocator.destroy(self.ui_context);
        self.allocator.destroy(self.render_context.root);
        self.allocator.destroy(self.render_context);
    }
};
