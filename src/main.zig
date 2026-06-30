const std = @import("std");
const rl = @import("raylib");
const ui = @import("ui/ui.zig");

const test_url = "https://efa.sta.bz.it/web/XML_TRIP_REQUEST2?sessionID=0&requestID=0&command=&useRealtime=1&coordOutputFormat=WGS84[DD.ddddd]&locationServerActive=1&useHouseNumberList=true&useSuburb=1&ptOptionsActive=1&imparedOptionsActive=0&changeSpeed=normal&lineRestriction=401&maxChanges=9&routeType=leasttime&itOptionsActive=1&includedMeans=checkbox&inclMOT_ZUG=true&inclMOT_BUS=true&inclMOT_8=true&name_origin=66000998&type_origin=stop&name_destination=66000468&type_destination=stop&itdDate=20260509&itdTime=1806&itdTripDateTimeDepArr=dep&language=it&odvMacro=true&outputFormat=JSON&outputEncoding=UTF-8";

const VIRTUAL_WIDTH = 1920;
const VIRTUAL_HEIGHT = 1080;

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

    rl.setConfigFlags(.{
        .window_highdpi = true,
        .msaa_4x_hint = false,
        .fullscreen_mode = true,
        .vsync_hint = true,
    });

    rl.initWindow(0, 0, "Hello World");
    rl.setTargetFPS(60);
    var target = try rl.loadRenderTexture(VIRTUAL_WIDTH, VIRTUAL_HEIGHT);
    rl.setTextureFilter(target.texture, .bilinear);
    const allocator = std.heap.page_allocator;

    var app_context = try ui.init(
        allocator,
        .{
            .x = @floatFromInt(rl.getScreenWidth()),
            .y = @floatFromInt(rl.getScreenHeight()),
        },
    );
    defer app_context.deinit();

    try app_context.ui_context.root.begin(&app_context);
    var red_square = try ui.UiElement.init(
        allocator,
        &app_context,
        .{
            .position = .{ .x = 100, .y = 100 },
            .size = .{ .x = 100, .y = 100 },
        },
        .{ .container = .{} },
        .{
            .background_color = .{ .r = 255, .g = 0, .b = 0 },
            .border_radius = 400,
        },
    );
    try red_square.begin(&app_context);
    _ = try ui.UiElement.init(
        allocator,
        &app_context,
        .{
            .position = .{ .x = 50, .y = 50 },
            .size = .{ .x = 10, .y = 10 },
        },
        .{ .container = .{} },
        .{ .background_color = .{ .r = 0, .g = 255, .b = 255 } },
    );
    try red_square.end(&app_context);

    _ = try ui.UiElement.init(
        allocator,
        &app_context,
        .{
            .position = .{ .x = 200, .y = 200 },
            .size = .{ .x = 200, .y = 50 },
        },
        .{
            .label = .{
                .alignment = .left,
                .text = "something",
            },
        },
        .{
            .color = .{ .r = 0, .g = 0, .b = 0 },
            .font_size = 40,
        },
    );

    try app_context.ui_context.root.end(&app_context);

    while (!rl.windowShouldClose()) {
        if (red_square.containsFocused(&app_context)) {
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

        ui.frame.processInputs(&app_context);
        ui.frame.hitTest(&app_context);
        try ui.frame.update(&app_context);
        target.begin();

        rl.clearBackground(rl.Color.white);
        try ui.frame.render(&app_context);

        target.end();

        rl.beginDrawing();
        rl.clearBackground(rl.Color.white);

        const scale: f32 = @min(
            @as(f32, @floatFromInt(rl.getScreenWidth())) / VIRTUAL_WIDTH,
            @as(f32, @floatFromInt(rl.getScreenHeight())) / VIRTUAL_HEIGHT,
        );

        rl.drawTexturePro(
            target.texture,
            .{
                .x = 0,
                .y = 0,
                .width = @floatFromInt(target.texture.width),
                .height = @floatFromInt(-target.texture.height),
            },
            .{
                .x = (@as(f32, @floatFromInt(rl.getScreenWidth())) - VIRTUAL_WIDTH * scale) * 0.5,
                .y = (@as(f32, @floatFromInt(rl.getScreenHeight())) - VIRTUAL_HEIGHT * scale) * 0.5,
                .width = VIRTUAL_WIDTH * scale,
                .height = VIRTUAL_HEIGHT * scale,
            },
            .{ .x = 0, .y = 0 },
            0,
            rl.Color.white,
        );
        rl.endDrawing();
    }

    return;
}
