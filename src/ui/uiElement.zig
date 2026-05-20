const std = @import("std");
const sdl = @import("../sdl/sdl.zig");
const element_data = @import("types/elementData.zig");
const types = @import("types/general.zig");
const Style = @import("types/style.zig").Style;
const UiContext = @import("uiContext.zig").UiContext;

const Vector2 = types.Vector2;
const Edges = types.Edges;

const ButtonData = element_data.ButtonData;
const TextInputData = element_data.TextInputData;
const ContainerData = element_data.ContainerData;
const LabelData = element_data.LabelData;

pub const UiElement = struct {
    position: Vector2,
    size: Vector2,

    style: Style,
    children: std.ArrayList(*UiElement),

    data: union(enum) {
        container: ContainerData,
        button: ButtonData,
        text_input: TextInputData,
        label: LabelData,
    },

    pub fn isHovered(self: *const UiElement, context: *UiContext) bool {
        return self == context.hovered;
    }
    pub fn containsHover(self: *const UiElement, context: *UiContext) bool {
        for (self.children.items) |child| {
            if (child.containsHover(context)) {
                return true;
            }
        }
        return self == context.hovered;
    }

    pub fn isActive(self: *const UiElement, context: *UiContext) bool {
        return self == context.active;
    }
    pub fn containsActive(self: *const UiElement, context: *UiContext) bool {
        for (self.children.items) |child| {
            if (child.containsActive(context)) {
                return true;
            }
        }
        return self == context.active;
    }

    pub fn isFocused(self: *const UiElement, context: *UiContext) bool {
        return self == context.focused;
    }
    pub fn containsFocused(self: *const UiElement, context: *UiContext) bool {
        for (self.children.items) |child| {
            if (child.containsFocused(context)) {
                return true;
            }
        }
        return self == context.focused;
    }
};
