const c = @import("c.zig").c;

pub const SdlError = error{
    InitFailed,
    InitTtfFailed,
    CreateTextEngineFailed,
    CreateTextFailed,
    GetTextSizeFailed,
    OpenFontFailed,
    WindowCreateFailed,
    DrawFailed,
    RendererSetColorFailed,
    WindowGetRendererFailed,
    RendererCreateFailed,
    PollEventFailed,
    RenderPresentFailed,
    WindowGetSizeFailed,
};

pub const ColorRgba = struct {
    r: u8,
    g: u8,
    b: u8,
    a: u8,
};

pub const ColorRgb = struct {
    r: u8,
    g: u8,
    b: u8,
};

pub const Point = c.SDL_Point;
pub const FPoint = c.SDL_FPoint;
pub const Line = struct {
    start: Point,
    end: Point,
};

pub const Rect = c.SDL_FRect;
pub const Event = union(enum) {
    quit: c.SDL_QuitEvent,
    key: c.SDL_KeyboardEvent,
    mouse_button: c.SDL_MouseButtonEvent,
    mouse_motion: c.SDL_MouseMotionEvent,
};

pub const MouseState = struct {
    position: FPoint,
    leftButtonDown: bool,
    rightButtonDown: bool,
    middleButtonDown: bool,
};
