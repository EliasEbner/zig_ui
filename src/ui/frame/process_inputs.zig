const AppContext = @import("../app_context.zig").AppContext;

const rl = @import("raylib");

pub fn processInputs(context: *AppContext) void {
    const ui_ctx = context.ui_context;

    while (true) {
        const pressed_char = rl.getCharPressed();
        if (pressed_char == 0) return;

        ui_ctx.keyboard.appendCharToText(
            @intCast(pressed_char)
        );
    }
}
