const UiElement = @import("../uiElement.zig").UiElement;
const UiContext = @import("../uiContext.zig").UiContext;
const Vector2 = @import("../types/general.zig").Vector2;

pub fn hitTest(element: *UiElement, context: *UiContext) void {
    _ = hitTestHelper(element, context, .{ .x = 0, .y = 0 });
}

// returns true when the current element is hovered,
// thus meaning that the search should stop
fn hitTestHelper(element: *UiElement, context: *UiContext, deltaPosition: Vector2) bool {
    // test children first
    for (element.children.items) |child| {
        if (hitTestHelper(
            child,
            context,
            .{
                .x = deltaPosition.x + element.position.x,
                .y = deltaPosition.y + element.position.y,
            },
        )) {
            return true;
        }
    }

    const mouseX = context.mouse.position.x;
    const mouseY = context.mouse.position.y;

    const x1 = element.position.x + deltaPosition.x;
    const y1 = element.position.y + deltaPosition.y;
    const x2 = element.position.x + deltaPosition.x + element.size.x;
    const y2 = element.position.y + deltaPosition.y + element.size.y;

    if (mouseX > x1 and mouseY > y1 and mouseX < x2 and mouseY < y2) {
        context.hovered = element;
        if (context.mouse.left.pressed) {
            context.active = element;
            context.focused = element;
        } else if (context.mouse.left.released) {
            context.active = null;
        }

        // if this element is hovered, stop searching
        return true;
    }

    // otherwise keep searching for a hovered element
    return false;
}
