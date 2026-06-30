const general_types = @import("general.zig");
const Vector2 = general_types.Vector2;
const Edges = general_types.Edges;
const Color = general_types.Color;

pub const Style = struct {
    background_color: Color = .{ .r = 255, .g = 255, .b = 255 },
    color: Color = .{ .r = 0, .g = 0, .b = 0 },
    padding: Edges = .{ .top = 0, .right = 0, .bottom = 0, .left = 0 },
    margin: Edges = .{ .top = 0, .right = 0, .bottom = 0, .left = 0 },
    border_radius: f32 = 0,
    font_size: u32 = 12,
    text_spacing: i32 = 0,
    font: [:0]const u8 = "/usr/share/fonts/adwaita-sans-fonts/AdwaitaSans-Regular.ttf", // path
};
