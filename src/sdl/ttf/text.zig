const std = @import("std");

const c = @import("../c.zig").c;
const types = @import("../types.zig");

const FPoint = types.FPoint;
const Point = types.Point;
const SdlError = types.SdlError;
const ColorRgba = types.ColorRgba;

pub const Text = struct {
    handle: *c.TTF_Text,
    allocator: std.mem.Allocator,

    pub fn draw(self: *const Text, point: FPoint) SdlError!void {
        const success = c.TTF_DrawRendererText(self.handle, point.x, point.y);
        if (!success) {
            return SdlError.DrawFailed;
        }
    }

    pub fn setDrawColor(self: *Text, color: ColorRgba) !void {
        const success = c.TTF_SetTextColor(
            self.handle,
            color.r,
            color.g,
            color.b,
            color.a,
        );
        if (!success) {
            return error.SetTextColorFailed;
        }
    }

    pub fn getSize(self: *const Text) !Point {
        var size: Point = undefined;
        const success = c.TTF_GetTextSize(self.handle, &size.x, &size.y);
        if (!success) {
            return error.GetTextSizeFailed;
        }

        return size;
    }

    pub fn destroy(self: *Text) void {
        c.TTF_DestroyText(self.handle);
    }
};
