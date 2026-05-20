const c = @import("c.zig").c;
const SdlError = @import("types.zig").SdlError;
const Renderer = @import("renderer.zig").Renderer;
const Point = @import("types.zig").Point;

pub const Window = struct {
    const Self = @This();
    handle: *c.SDL_Window,

    pub fn init(
        title: [:0]const u8,
        width: i32,
        height: i32,
    ) SdlError!Self {
        const ptr = c.SDL_CreateWindow(
            title.ptr,
            width,
            height,
            0,
        ) orelse {
            return SdlError.WindowCreateFailed;
        };

        return .{
            .handle = ptr,
        };
    }

    pub fn destroy(self: *Self) void {
        c.SDL_DestroyWindow(self.handle);
    }

    pub fn setTitle(
        self: *Self,
        title: [:0]const u8,
    ) void {
        c.SDL_SetWindowTitle(
            self.handle,
            title.ptr,
        );
    }

    pub fn raw(self: *Self) *c.SDL_Window {
        return self.handle;
    }

    pub fn getRenderer(self: *Self) SdlError!Renderer {
        const result = c.SDL_GetRenderer(self.handle);
        if (result == null) {
            return SdlError.WindowGetRendererFailed;
        }

        return Renderer{ .handle = result.? };
    }

    pub fn getSize(self: *Self) SdlError!Point {
        var size: Point = undefined;
        const success = c.SDL_GetWindowSize(self.handle, &size.x, &size.y);
        if (!success) {
            return SdlError.WindowGetSizeFailed;
        }

        return size;
    }
};
