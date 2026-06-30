pub const FrameContext = struct {
    time: f32,
    delta_time: f32,

    pub fn init() FrameContext {
        return .{
            .delta_time = 0,
            .time = 0,
        };
    }
};
