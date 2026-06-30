const UiElement = @import("../../ui_element.zig").UiElement;
const ContainerData = @import("../../types/element_data.zig").ContainerData;
const AppContext = @import("../../app_context.zig").AppContext;
const Vector2 = @import("../../types/general.zig").Vector2;

const rl = @import("raylib");

pub fn renderContainer(
    element: *UiElement,
    deltaPosition: Vector2,
) void {
    const bg = element.style.background_color;
    rl.drawRectangle(
        @intFromFloat(element.position.x + deltaPosition.x),
        @intFromFloat(element.position.y + deltaPosition.y),
        @intFromFloat(element.size.x),
        @intFromFloat(element.size.y),
        .{
            .r = bg.r,
            .g = bg.g,
            .b = bg.b,
            .a = bg.a,
        }
    );
}
