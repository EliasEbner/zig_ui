const c = @import("c.zig").c;
const types = @import("types.zig");

const SdlError = types.SdlError;
const Event = types.Event;
const FPoint = types.FPoint;
const MouseState = types.MouseState;
const KeyboardState = types.KeyboardState;

pub fn init(flags: c.SDL_InitFlags) SdlError!void {
    const init_result = c.SDL_Init(flags);
    if (!init_result) {
        return SdlError.InitFailed;
    }
}

pub fn quit() void {
    c.SDL_Quit();
}

pub fn pollEvent() ?Event {
    var event: c.SDL_Event = undefined;
    const has_event = c.SDL_PollEvent(&event);
    if (!has_event) {
        return null;
    }

    switch (event.type) {
        c.SDL_EVENT_KEY_DOWN => {
            return Event{ .key = event.key };
        },
        c.SDL_EVENT_MOUSE_MOTION => {
            return Event{ .mouse_motion = event.motion };
        },
        c.SDL_EVENT_MOUSE_BUTTON_DOWN, c.SDL_EVENT_MOUSE_BUTTON_UP => {
            return Event{ .mouse_button = event.button };
        },
        c.SDL_EVENT_QUIT => {
            return Event{ .quit = event.quit };
        },
        else => {
            return null;
        },
    }
}

pub fn delay(milliseconds: u32) void {
    c.SDL_Delay(milliseconds);
}

pub fn getTicks() u64 {
    return c.SDL_GetTicks();
}

pub fn getError() ?[]const u8 {
    return c.SDL_GetError();
}

pub fn getMouseState() MouseState {
    var mousePosition: FPoint = undefined;

    const buttonsState = c.SDL_GetMouseState(
        &mousePosition.x,
        &mousePosition.y,
    );

    const leftButtonPressed: bool = buttonsState & c.SDL_BUTTON_LMASK != 0;
    const middleButtonPressed: bool = buttonsState & c.SDL_BUTTON_MMASK != 0;
    const rightButtonPressed: bool = buttonsState & c.SDL_BUTTON_RMASK != 0;

    return MouseState{
        .position = mousePosition,
        .leftButtonDown = leftButtonPressed,
        .middleButtonDown = middleButtonPressed,
        .rightButtonDown = rightButtonPressed,
    };
}

pub fn getKeyboardState() []const bool {
    var numKeys: i32 = undefined;

    const keyboardState = c.SDL_GetKeyboardState(&numKeys);

    return keyboardState[0..@intCast(numKeys)];
}
