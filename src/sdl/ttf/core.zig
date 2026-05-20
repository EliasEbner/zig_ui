const c = @import("../c.zig").c;
const types = @import("../types.zig");

const Point = types.Point;
const SdlError = types.SdlError;

pub fn init() SdlError!void {
    const success = c.TTF_Init();
    if (!success) {
        return SdlError.InitTtfFailed;
    }
}

pub fn quit() void {
    c.TTF_Quit();
}

pub fn drawText(text: [:0]const u8, position: Point) SdlError!void {
    const success = c.TTF_DrawRendererText(
        text.ptr,
        position.x,
        position.y,
    );
    if (!success) {
        return SdlError.DrawFailed;
    }
}

pub fn openFont(path: [:0]const u8, size: f32) SdlError!*c.TTF_Font {
    const font = c.TTF_OpenFont(path, size);
    if (font == null) {
        return SdlError.OpenFontFailed;
    }

    return font.?;
}
