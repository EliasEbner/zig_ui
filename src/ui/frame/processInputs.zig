const sdl = @import("../../sdl/sdl.zig");

const ui_context = @import("../uiContext.zig");
const UiContext = ui_context.UiContext;

pub fn processInputs(context: *UiContext) void {
    context.keyboard = .{};
    context.mouse = .{};

    const keyboardState = sdl.core.getKeyboardState();

    context.keyboard.left_shift.down = keyboardState[sdl.c.SDL_SCANCODE_LSHIFT];
    context.keyboard.right_shift.down = keyboardState[sdl.c.SDL_SCANCODE_RSHIFT];
    context.keyboard.up.down = keyboardState[sdl.c.SDL_SCANCODE_UP];
    context.keyboard.right.down = keyboardState[sdl.c.SDL_SCANCODE_RIGHT];
    context.keyboard.down.down = keyboardState[sdl.c.SDL_SCANCODE_DOWN];
    context.keyboard.left.down = keyboardState[sdl.c.SDL_SCANCODE_LEFT];

    const mouseState = sdl.core.getMouseState();
    context.mouse.left.down = mouseState.leftButtonDown;
    context.mouse.right.down = mouseState.rightButtonDown;
    context.mouse.middle.down = mouseState.middleButtonDown;
    context.mouse.position = .{
        .x = mouseState.position.x,
        .y = mouseState.position.y,
    };

    while (true) {
        const event = sdl.core.pollEvent();
        if (event == null) {
            break;
        }
        switch (event.?) {
            .quit => {
                context.running = false;
            },
            .key => |key_event| {
                if (key_event.key == sdl.c.SDLK_LSHIFT) {
                    context.keyboard.left_shift.pressed = key_event.down;
                    context.keyboard.left_shift.released = !key_event.down;
                } else if (key_event.key == sdl.c.SDLK_RSHIFT) {
                    context.keyboard.right_shift.pressed = key_event.down;
                    context.keyboard.right_shift.released = !key_event.down;
                } else if (key_event.key == sdl.c.SDLK_UP) {
                    context.keyboard.up.pressed = key_event.down;
                    context.keyboard.up.released = !key_event.down;
                } else if (key_event.key == sdl.c.SDLK_RIGHT) {
                    context.keyboard.right.pressed = key_event.down;
                    context.keyboard.right.released = !key_event.down;
                } else if (key_event.key == sdl.c.SDLK_DOWN) {
                    context.keyboard.down.pressed = key_event.down;
                    context.keyboard.down.released = !key_event.down;
                } else if (key_event.key == sdl.c.SDLK_LEFT) {
                    context.keyboard.left.pressed = key_event.down;
                    context.keyboard.left.released = !key_event.down;
                }

                if (key_event.down) {
                    if (key_event.key == sdl.c.SDLK_A) {
                        context.keyboard.appendCharToText(
                            if (key_event.mod & sdl.c.SDL_KMOD_SHIFT != 0) 'A' else 'a',
                        );
                    } else if (key_event.key == sdl.c.SDLK_B) {
                        context.keyboard.appendCharToText(
                            if (key_event.mod & sdl.c.SDL_KMOD_SHIFT != 0) 'B' else 'b',
                        );
                    } else if (key_event.key == sdl.c.SDLK_C) {
                        context.keyboard.appendCharToText(
                            if (key_event.mod & sdl.c.SDL_KMOD_SHIFT != 0) 'C' else 'c',
                        );
                    } else if (key_event.key == sdl.c.SDLK_D) {
                        context.keyboard.appendCharToText(
                            if (key_event.mod & sdl.c.SDL_KMOD_SHIFT != 0) 'D' else 'd',
                        );
                    } else if (key_event.key == sdl.c.SDLK_E) {
                        context.keyboard.appendCharToText(
                            if (key_event.mod & sdl.c.SDL_KMOD_SHIFT != 0) 'E' else 'e',
                        );
                    } else if (key_event.key == sdl.c.SDLK_F) {
                        context.keyboard.appendCharToText(
                            if (key_event.mod & sdl.c.SDL_KMOD_SHIFT != 0) 'F' else 'f',
                        );
                    } else if (key_event.key == sdl.c.SDLK_G) {
                        context.keyboard.appendCharToText(
                            if (key_event.mod & sdl.c.SDL_KMOD_SHIFT != 0) 'G' else 'g',
                        );
                    } else if (key_event.key == sdl.c.SDLK_H) {
                        context.keyboard.appendCharToText(
                            if (key_event.mod & sdl.c.SDL_KMOD_SHIFT != 0) 'H' else 'h',
                        );
                    } else if (key_event.key == sdl.c.SDLK_I) {
                        context.keyboard.appendCharToText(
                            if (key_event.mod & sdl.c.SDL_KMOD_SHIFT != 0) 'I' else 'i',
                        );
                    } else if (key_event.key == sdl.c.SDLK_J) {
                        context.keyboard.appendCharToText(
                            if (key_event.mod & sdl.c.SDL_KMOD_SHIFT != 0) 'J' else 'j',
                        );
                    } else if (key_event.key == sdl.c.SDLK_K) {
                        context.keyboard.appendCharToText(
                            if (key_event.mod & sdl.c.SDL_KMOD_SHIFT != 0) 'K' else 'k',
                        );
                    } else if (key_event.key == sdl.c.SDLK_L) {
                        context.keyboard.appendCharToText(
                            if (key_event.mod & sdl.c.SDL_KMOD_SHIFT != 0) 'L' else 'l',
                        );
                    } else if (key_event.key == sdl.c.SDLK_M) {
                        context.keyboard.appendCharToText(
                            if (key_event.mod & sdl.c.SDL_KMOD_SHIFT != 0) 'M' else 'm',
                        );
                    } else if (key_event.key == sdl.c.SDLK_N) {
                        context.keyboard.appendCharToText(
                            if (key_event.mod & sdl.c.SDL_KMOD_SHIFT != 0) 'N' else 'n',
                        );
                    } else if (key_event.key == sdl.c.SDLK_O) {
                        context.keyboard.appendCharToText(
                            if (key_event.mod & sdl.c.SDL_KMOD_SHIFT != 0) 'O' else 'o',
                        );
                    } else if (key_event.key == sdl.c.SDLK_P) {
                        context.keyboard.appendCharToText(
                            if (key_event.mod & sdl.c.SDL_KMOD_SHIFT != 0) 'P' else 'p',
                        );
                    } else if (key_event.key == sdl.c.SDLK_Q) {
                        context.keyboard.appendCharToText(
                            if (key_event.mod & sdl.c.SDL_KMOD_SHIFT != 0) 'Q' else 'q',
                        );
                    } else if (key_event.key == sdl.c.SDLK_R) {
                        context.keyboard.appendCharToText(
                            if (key_event.mod & sdl.c.SDL_KMOD_SHIFT != 0) 'R' else 'r',
                        );
                    } else if (key_event.key == sdl.c.SDLK_S) {
                        context.keyboard.appendCharToText(
                            if (key_event.mod & sdl.c.SDL_KMOD_SHIFT != 0) 'S' else 's',
                        );
                    } else if (key_event.key == sdl.c.SDLK_T) {
                        context.keyboard.appendCharToText(
                            if (key_event.mod & sdl.c.SDL_KMOD_SHIFT != 0) 'T' else 't',
                        );
                    } else if (key_event.key == sdl.c.SDLK_U) {
                        context.keyboard.appendCharToText(
                            if (key_event.mod & sdl.c.SDL_KMOD_SHIFT != 0) 'U' else 'u',
                        );
                    } else if (key_event.key == sdl.c.SDLK_V) {
                        context.keyboard.appendCharToText(
                            if (key_event.mod & sdl.c.SDL_KMOD_SHIFT != 0) 'V' else 'v',
                        );
                    } else if (key_event.key == sdl.c.SDLK_W) {
                        context.keyboard.appendCharToText(
                            if (key_event.mod & sdl.c.SDL_KMOD_SHIFT != 0) 'W' else 'w',
                        );
                    } else if (key_event.key == sdl.c.SDLK_X) {
                        context.keyboard.appendCharToText(
                            if (key_event.mod & sdl.c.SDL_KMOD_SHIFT != 0) 'X' else 'x',
                        );
                    } else if (key_event.key == sdl.c.SDLK_Y) {
                        context.keyboard.appendCharToText(
                            if (key_event.mod & sdl.c.SDL_KMOD_SHIFT != 0) 'Y' else 'y',
                        );
                    } else if (key_event.key == sdl.c.SDLK_Z) {
                        context.keyboard.appendCharToText(
                            if (key_event.mod & sdl.c.SDL_KMOD_SHIFT != 0) 'Z' else 'z',
                        );
                    }
                }
            },
            .mouse_button => |mouse_button| {
                if (mouse_button.button == sdl.c.SDL_BUTTON_LEFT) {
                    if (mouse_button.down) {
                        context.mouse.left.pressed = true;
                        context.mouse.left.released = false;
                    } else {
                        context.mouse.left.pressed = false;
                        context.mouse.left.released = true;
                    }
                } else if (mouse_button.button == sdl.c.SDL_BUTTON_MIDDLE) {
                    if (mouse_button.down) {
                        context.mouse.middle.pressed = true;
                        context.mouse.middle.released = false;
                    } else {
                        context.mouse.middle.pressed = false;
                        context.mouse.middle.released = true;
                    }
                } else if (mouse_button.button == sdl.c.SDL_BUTTON_RIGHT) {
                    if (mouse_button.down) {
                        context.mouse.right.pressed = true;
                        context.mouse.right.released = false;
                    } else {
                        context.mouse.right.pressed = false;
                        context.mouse.right.released = true;
                    }
                }
            },
            else => {},
        }
    }
}
