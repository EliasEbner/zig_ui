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
    rl.drawRectangleRounded(
        .{
            .x = element.rect.position.x + deltaPosition.x,
            .y = element.rect.position.y + deltaPosition.y,
            .width = element.rect.size.x,
            .height = element.rect.size.y,
        },
        @min(1, element.style.border_radius / @min(element.rect.size.x, element.rect.size.y)),
        @intFromFloat(element.style.border_radius),
        .{
            .r = bg.r,
            .g = bg.g,
            .b = bg.b,
            .a = bg.a,
        },
    );
}
