const c = @import("c.zig").c;
const types = @import("types.zig");
const Window = @import("window.zig").Window;
const TextEngine = @import("ttf/text_engine.zig").TextEngine;

const SdlError = types.SdlError;
const ColorRgba = types.ColorRgba;
const Rect = types.Rect;
const Line = types.Line;
const Point = types.Point;

pub const Renderer = struct {
    const Self = @This();

    handle: *c.SDL_Renderer,

    pub fn init(window: *Window) SdlError!Self {
        const result = c.SDL_CreateRenderer(window.handle, null);
        if (result == null) {
            return SdlError.RendererCreateFailed;
        }

        return Self{ .handle = result.? };
    }

    pub fn clear(self: *Self) SdlError!void {
        const success = c.SDL_RenderClear(self.handle);
        if (!success) {
            return SdlError.DrawFailed;
        }
    }

    pub fn createTextEngine(self: *Self) SdlError!TextEngine {
        const textEngine = c.TTF_CreateRendererTextEngine(self.handle);
        if (textEngine == null) {
            return SdlError.CreateTextEngineFailed;
        }

        return TextEngine{ .handle = textEngine.? };
    }

    pub fn drawRect(self: *Self, rect: Rect) SdlError!void {
        const success = c.SDL_RenderRect(self.handle, &rect);
        if (!success) {
            return SdlError.DrawFailed;
        }
    }

    pub fn drawFillRect(self: *Self, rect: Rect) SdlError!void {
        const success = c.SDL_RenderFillRect(self.handle, &rect);
        if (!success) {
            return SdlError.DrawFailed;
        }
    }

    pub fn drawLine(self: *Self, line: Line) SdlError!void {
        const success = c.SDL_RenderLine(
            self.handle,
            line.start.x,
            line.start.y,
            line.end.x,
            line.end.y,
        );
        if (!success) {
            return SdlError.DrawFailed;
        }
    }

    pub fn drawPoint(self: *Self, point: Point) SdlError!void {
        const success = c.SDL_RenderPoint(
            self.handle,
            point.x,
            point.y,
        );
        if (!success) {
            return SdlError.DrawFailed;
        }
    }

    pub fn setDrawColor(self: *Self, color: ColorRgba) SdlError!void {
        const success = c.SDL_SetRenderDrawColor(
            self.handle,
            color.r,
            color.g,
            color.b,
            color.a,
        );
        if (!success) {
            return SdlError.RendererSetColorFailed;
        }
    }

    pub fn present(self: *Self) SdlError!void {
        const success = c.SDL_RenderPresent(self.handle);
        if (!success) {
            return SdlError.RenderPresentFailed;
        }
    }

    pub fn drawGeometry(
        self: *Self,
        vertices: []const c.SDL_Vertex,
        indices: []const usize,
    ) SdlError!void {
        const success = c.SDL_RenderGeometry(
            self.handle,
            null,
            vertices,
            vertices.len,
            indices,
            indices.len,
        );
        if (!success) {
            return SdlError.DrawFailed;
        }
    }
};
