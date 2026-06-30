const UiElement = @import("../../ui_element.zig").UiElement;
const ButtonData = @import("../../types/element_data.zig").ButtonData;
const AppContext = @import("../../app_context.zig").AppContext;
const Vector2 = @import("../../types/general.zig").Vector2;

const rl = @import("raylib");

pub fn renderButton(
    element: *UiElement,
    _: *ButtonData,
    delta_position: Vector2,
) void {
    const bg = element.style.background_color;

    rl.drawRectangle(
        @intFromFloat(element.rect.position.x + delta_position.x),
        @intFromFloat(element.rect.position.y + delta_position.y),
        @intFromFloat(element.rect.size.x),
        @intFromFloat(element.rect.size.y),
        .{
            .r = bg.r,
            .g = bg.g,
            .b = bg.b,
            .a = bg.a,
        },
    );
}
