const UiElement = @import("../ui_element.zig").UiElement;
const AppContext = @import("../app_context.zig").AppContext;
const Vector2 = @import("../types/general.zig").Vector2;

const rl = @import("raylib");

pub fn hitTest(context: *AppContext) void {
    _ = hitTestHelper(context.ui_context.root, context, .{ .x = 0, .y = 0 });
}

// returns true when the current element is hovered,
// thus meaning that the search should stop
fn hitTestHelper(element: *UiElement, context: *AppContext, deltaPosition: Vector2) bool {
    // test children first
    for (element.children.items) |child| {
        if (hitTestHelper(
            child,
            context,
            .{
                .x = deltaPosition.x + element.rect.position.x,
                .y = deltaPosition.y + element.rect.position.y,
            },
        )) {
            return true;
        }
    }

    const mouse_pos = rl.getMousePosition();

    const x1 = element.rect.position.x + deltaPosition.x;
    const y1 = element.rect.position.y + deltaPosition.y;
    const x2 = element.rect.position.x + deltaPosition.x + element.rect.size.x;
    const y2 = element.rect.position.y + deltaPosition.y + element.rect.size.y;

    if (mouse_pos.x > x1 and mouse_pos.y > y1 and mouse_pos.x < x2 and mouse_pos.y < y2) {
        context.ui_context.hovered = element;
        if (rl.isMouseButtonPressed(rl.MouseButton.left)) {
            context.ui_context.active = element;
            context.ui_context.focused = element;
        } else if (rl.isMouseButtonReleased(rl.MouseButton.left)) {
            context.ui_context.active = null;
        }

        // if this element is hovered, stop searching
        return true;
    }

    // otherwise keep searching for a hovered element
    return false;
}
