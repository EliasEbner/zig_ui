const std = @import("std");
const sdl = @import("sdl/sdl.zig");
const ui = @import("ui/ui.zig");

const test_url = "https://efa.sta.bz.it/web/XML_TRIP_REQUEST2?sessionID=0&requestID=0&command=&useRealtime=1&coordOutputFormat=WGS84[DD.ddddd]&locationServerActive=1&useHouseNumberList=true&useSuburb=1&ptOptionsActive=1&imparedOptionsActive=0&changeSpeed=normal&lineRestriction=401&maxChanges=9&routeType=leasttime&itOptionsActive=1&includedMeans=checkbox&inclMOT_ZUG=true&inclMOT_BUS=true&inclMOT_8=true&name_origin=66000998&type_origin=stop&name_destination=66000468&type_destination=stop&itdDate=20260509&itdTime=1806&itdTripDateTimeDepArr=dep&language=it&odvMacro=true&outputFormat=JSON&outputEncoding=UTF-8";

pub fn main() !void {
    // const page_allocator = std.heap.page_allocator;
    // var threaded = std.Io.Threaded.init_single_threaded;
    // defer threaded.deinit();
    // const io = threaded.io();

    // var allocating_writer = std.Io.Writer.Allocating.init(page_allocator);
    // defer allocating_writer.deinit();

    // var http_client = std.http.Client{
    //     .allocator = page_allocator,
    //     .io = io,
    // };
    // defer http_client.deinit();

    // _ = try http_client.fetch(.{
    //     .method = .GET,
    //     .location = std.http.Client.FetchOptions.Location{ .url = test_url },
    //     .response_writer = &allocating_writer.writer,
    // });

    // std.debug.print("{s}\n", .{allocating_writer.written()});
    // std.debug.print("DONE\n", .{});

    // TODO: you pass the type and a json string to parse
    // const parsedResponse = std.json.parseFromSlice();

    try sdl.core.init(sdl.c.SDL_INIT_VIDEO);
    defer sdl.core.quit();
    try sdl.ttf.core.init();
    defer sdl.ttf.core.quit();

    const font = try sdl.ttf.core.openFont(
        "/usr/share/fonts/adwaita-mono-fonts/AdwaitaMono-Regular.ttf",
        42,
    );

    var window = try sdl.Window.init("Hello World", 800, 600);
    var renderer = try sdl.Renderer.init(&window);

    var text_engine = try renderer.createTextEngine();

    const allocator = std.heap.page_allocator;

    var ui_context = ui.ui_context.UiContext.init();
    var canvas = ui.canvas.Canvas.init(allocator, &renderer, font, &text_engine);

    const window_size = try window.getSize();
    var root = try ui.initRoot(allocator, .{
        .x = @floatFromInt(window_size.x),
        .y = @floatFromInt(window_size.y),
    });
    var red_square = ui.UiElement{
        .children = try std.ArrayList(*ui.UiElement).initCapacity(allocator, 5),
        .position = .{ .x = 100, .y = 100 },
        .data = .{ .container = .{} },
        .size = .{ .x = 100, .y = 100 },
        .style = .{ .background_color = .{ .r = 255, .g = 0, .b = 0 } },
    };
    try root.children.append(allocator, &red_square);

    var yellow_square = ui.UiElement{
        .children = try std.ArrayList(*ui.UiElement).initCapacity(allocator, 5),
        .position = .{ .x = 50, .y = 50 },
        .data = .{ .container = .{} },
        .size = .{ .x = 10, .y = 10 },
        .style = .{ .background_color = .{ .r = 0, .g = 255, .b = 255 } },
    };
    try red_square.children.append(allocator, &yellow_square);

    var some_label = ui.UiElement{
        .children = try std.ArrayList(*ui.UiElement).initCapacity(allocator, 5),
        .position = .{ .x = 200, .y = 200 },
        .data = .{
            .label = .{
                .alignment = .left,
                .text = "something",
            },
        },
        .size = .{ .x = 200, .y = 50 },
        .style = .{
            .color = .{ .r = 255, .g = 0, .b = 0 },
            .font_size = 32,
        },
    };
    try root.children.append(allocator, &some_label);

    while (ui_context.running) {
        if (red_square.isFocused(&ui_context)) {
            red_square.style.background_color = .{
                .r = 0,
                .g = 0,
                .b = 255,
            };
        } else {
            red_square.style.background_color = .{
                .r = 255,
                .g = 0,
                .b = 0,
            };
        }

        ui.frame.processInputs(&ui_context);
        ui.frame.hitTest(&root, &ui_context);
        try ui.frame.update(allocator, &root, &ui_context);
        try ui.frame.render(allocator, &root, &canvas);

        sdl.core.delay(16);
    }

    return;
}
