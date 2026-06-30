const std = @import("std");
const sdl = @import("../sdl/sdl.zig");
const Style = @import("types/style.zig").Style;
const AppContext = @import("app_context.zig").AppContext;

const types = @import("types/general.zig");
const Edges = types.Edges;
const Rectangle = types.Rectangle;

const ElementData = @import("types/element_data.zig").ElementData;

pub const UiElement = struct {
    allocator: std.mem.Allocator,

    rect: Rectangle,
    style: Style,
    children: std.ArrayList(*UiElement),
    data: ElementData,

    pub fn init(
        allocator: std.mem.Allocator,
        context: *AppContext,
        rect: Rectangle,
        data: ElementData,
        style: Style,
    ) !*UiElement {
        const element = try allocator.create(UiElement);
        element.* = UiElement{
            .rect = rect,
            .style = style,
            .data = data,
            .children = try std.ArrayList(*UiElement).initCapacity(allocator, 8),
            .allocator = allocator,
        };
        try context.ui_context.scope_stack.getLast().children.append(allocator, element);

        return element;
    }

    pub fn begin(self: *UiElement, context: *AppContext) !void {
        try context.ui_context.scope_stack.append(context.allocator, self);
    }

    pub fn end(self: *const UiElement, context: *AppContext) !void {
        if (context.ui_context.scope_stack.getLast() == self) {
            _ = context.ui_context.scope_stack.pop();
            return;
        }
        return error.WrongUiScope;
    }

    pub fn isHovered(self: *const UiElement, context: *AppContext) bool {
        return self == context.ui_context.hovered;
    }
    pub fn containsHover(self: *const UiElement, context: *AppContext) bool {
        for (self.children.items) |child| {
            if (child.containsHover(context)) {
                return true;
            }
        }
        return self == context.ui_context.hovered;
    }

    pub fn isActive(self: *const UiElement, context: *AppContext) bool {
        return self == context.ui_context.active;
    }
    pub fn containsActive(self: *const UiElement, context: *AppContext) bool {
        for (self.children.items) |child| {
            if (child.containsActive(context)) {
                return true;
            }
        }
        return self == context.ui_context.active;
    }

    pub fn isFocused(self: *const UiElement, context: *AppContext) bool {
        return self == context.ui_context.focused;
    }
    pub fn containsFocused(self: *const UiElement, context: *AppContext) bool {
        for (self.children.items) |child| {
            if (child.containsFocused(context)) {
                return true;
            }
        }
        return self == context.ui_context.focused;
    }

    pub fn deinit(self: *UiElement) void {
        for (self.children.items) |child| {
            child.deinit();
        }
        self.children.deinit();
    }
};
