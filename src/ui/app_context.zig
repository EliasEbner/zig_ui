const std = @import("std");

const UiContext = @import("ui_context.zig").UiContext;
const RenderContext = @import("render_context.zig").RenderContext;
const FrameContext = @import("frame_context.zig").FrameContext;

const types = @import("types/general.zig");
const Vector2 = types.Vector2;

const UiElement = @import("ui_element.zig").UiElement;

const initRoot = @import("init.zig").initRoot;

pub const AppContext = struct {
    allocator: std.mem.Allocator,

    ui_context: *UiContext,
    render_context: *RenderContext,
    frame_context: *FrameContext,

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
        ui_context.* = try UiContext.init(allocator, root);
        const render_context = try allocator.create(RenderContext);
        render_context.* = RenderContext.init(allocator);

        return .{
            .frame_context = frame_context,
            .ui_context = ui_context,
            .render_context = render_context,
            .allocator = allocator,
        };
    }

    pub fn deinit(self: *AppContext) void {
        self.allocator.destroy(self.frame_context);
        self.ui_context.deinit();
        self.allocator.destroy(self.ui_context);
        self.render_context.deinit();
        self.allocator.destroy(self.render_context);
    }
};
