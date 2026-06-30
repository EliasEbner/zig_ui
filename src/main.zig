const std = @import("std");
const rl = @import("raylib");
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

    rl.initWindow(800, 600, "Hello World");
    const allocator = std.heap.page_allocator;
    rl.setTargetFPS(60);

    var app_context = try ui.init(
        allocator,
        .{
            .x = @floatFromInt(rl.getScreenWidth()),
            .y = @floatFromInt(rl.getScreenHeight()),
        },
    );
    defer app_context.deinit();

    var red_square = try allocator.create(ui.UiElement);
    red_square.* = ui.UiElement{
        .children = try std.ArrayList(*ui.UiElement).initCapacity(allocator, 5),
        .position = .{ .x = 100, .y = 100 },
        .data = .{ .container = .{} },
        .size = .{ .x = 100, .y = 100 },
        .style = .{ .background_color = .{ .r = 255, .g = 0, .b = 0 } },
    };
    try app_context.render_context.root.children.append(allocator, red_square);

    const yellow_square = try allocator.create(ui.UiElement);
    yellow_square.* = ui.UiElement{
        .children = try std.ArrayList(*ui.UiElement).initCapacity(allocator, 5),
        .position = .{ .x = 50, .y = 50 },
        .data = .{ .container = .{} },
        .size = .{ .x = 10, .y = 10 },
        .style = .{ .background_color = .{ .r = 0, .g = 255, .b = 255 } },
    };
    try red_square.children.append(allocator, yellow_square);

    const some_label = try allocator.create(ui.UiElement);
    some_label.* = ui.UiElement{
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
            .color = .{ .r = 0, .g = 0, .b = 0 },
            .font_size = 10,
        },
    };
    try app_context.render_context.root.children.append(allocator, some_label);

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
        try ui.frame.update(allocator, app_context.render_context.root, &app_context);
        rl.beginDrawing();
        try ui.frame.render(allocator, &app_context);
        rl.endDrawing();
    }

    return;
}
