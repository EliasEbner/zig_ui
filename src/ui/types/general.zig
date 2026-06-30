pub const Vector2 = struct {
    x: f32,
    y: f32,
};

pub const Rectangle = struct {
    position: Vector2,
    size: Vector2,
};

pub const Edges = struct {
    top: f32,
    right: f32,
    bottom: f32,
    left: f32,
};

pub const Color = struct {
    r: u8,
    g: u8,
    b: u8,
    a: u8 = 255,
};
