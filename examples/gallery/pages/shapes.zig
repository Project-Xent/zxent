const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {
    stretch: usize = 2,
};

pub const Msg = union(enum) {
    stretch: usize,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .stretch => |i| s.stretch = i,
    }
}

fn stretchInfo(idx: usize) struct { st: zx.Stretch, label: []const u8 } {
    return switch (idx) {
        0 => .{ .st = .none, .label = "None" },
        1 => .{ .st = .fill, .label = "Fill" },
        3 => .{ .st = .uniform_to_fill, .label = "UniformToFill" },
        else => .{ .st = .uniform, .label = "Uniform" },
    };
}

fn tile(ui: anytype, label: []const u8, shape: zx.El) zx.El {
    return zx.column(ui, .{ .gap = 6, .items = .center }, .{
        common.card(ui, .{ .padding = .{ 8, 8, 8, 8 }, .items = .center }, .{shape}),
        zx.text(ui, label, .{ .fontsize = 12 }),
    });
}

fn buildCanvasBytes(ui: anytype) []const u8 {
    var dl = zx.Dl.init();
    defer dl.deinit();
    const bg: zx.LinearGrad = .{ .x0 = 12, .y0 = 12, .x1 = 348, .y1 = 148, .c0 = 0x0f172aff, .c1 = 0x1e3a8aff };
    const wave_grad: zx.LinearGrad = .{ .x0 = 28, .y0 = 32, .x1 = 326, .y1 = 120, .c0 = 0x38bdf8ff, .c1 = 0xa855f7ff };
    _ = dl.fillRRect(0, 0, 360, 160, 12, 12, 0x0f172aff);
    _ = dl.fillRectGrad(12, 12, 336, 136, bg);
    const p = dl.pathBegin();
    _ = dl.pathMove(28, 120)
        .pathCubic(76, 22, 136, 22, 184, 92)
        .pathArc(48, 48, 0, false, true, 284, 92)
        .pathLine(326, 44);
    const round: u32 = @intCast(@intFromEnum(zx.LineCap.round));
    const miter: u32 = @intCast(@intFromEnum(zx.LineJoin.miter));
    _ = dl.strokePathGrad(p, 3.5, 10, 0, round, round, round, miter, &.{}, wave_grad);
    const q = dl.pathBegin();
    _ = dl.pathMove(220, 126).pathQuad(276, 102, 332, 126);
    _ = dl.strokePath(q, 2.0, 10, 0, round, round, round, miter, &.{ 8.0, 5.0 }, 0xfbbf24ff);
    _ = dl.fillEllipse(22, 114, 12, 12, 0x38bdf8ff).fillEllipse(320, 38, 12, 12, 0xa855f7ff);
    const owned = dl.finish();
    const copy = ui.r.arena.dupe(u8, owned) catch @panic("out of memory");
    return copy;
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const info = stretchInfo(s.stretch);
    const fill_grad: zx.LinearGrad = .{ .x0 = 0, .y0 = 0, .x1 = 120, .y1 = 84, .c0 = 0x0ea5e9ff, .c1 = 0x6366f1ff };
    const stroke_grad: zx.LinearGrad = .{ .x0 = 0, .y0 = 0, .x1 = 120, .y1 = 84, .c0 = 0xf97316ff, .c1 = 0xec4899ff };
    const wave = [_]zx.Point{ .{ .x = 8, .y = 60 }, .{ .x = 32, .y = 16 }, .{ .x = 60, .y = 62 }, .{ .x = 88, .y = 18 }, .{ .x = 112, .y = 48 } };
    const star = [_]zx.Point{ .{ .x = 50, .y = 4 }, .{ .x = 80, .y = 82 }, .{ .x = 6, .y = 32 }, .{ .x = 94, .y = 32 }, .{ .x = 20, .y = 82 } };
    const dashes = [_]f32{ 6.0, 4.0 };
    const btns = ui.alloc(zx.El, 4);
    for (0..4) |i| {
        const binfo = stretchInfo(i);
        btns[i] = zx.button(ui, binfo.label, .{ .style = @as(zx.ButtonStyle, if (i == s.stretch) .accent else .standard), .on_invoke = Msg{ .stretch = i } });
    }
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "Shapes & Canvas", "WinUI vector shapes (Rectangle, Ellipse, Line, Polyline, Polygon, Path) sharing XentDl geometry & gradients, plus an open Canvas recording surface."),
        common.example(ui, "Standard vector shapes with shared Stretch mode.", zx.column(ui, .{ .gap = 12, .items = .stretch }, .{
            zx.row(ui, .{ .gap = 8, .wrap = .wrap }, btns),
            zx.row(ui, .{ .gap = 16, .wrap = .wrap }, .{
                tile(ui, "Rectangle", zx.rectangle(ui, .{ .w = 120, .h = 84, .rx = 14, .ry = 14, .fillgrad = fill_grad, .stroke = 0xffffffff, .strokewidth = 2 })),
                tile(ui, "Ellipse", zx.ellipse(ui, .{ .w = 120, .h = 84, .fill = 0x10b981cc, .strokegrad = stroke_grad, .strokewidth = 3, .stretch = info.st })),
                tile(ui, "Line (dashed)", zx.line(ui, .{
                    .w = 120, .h = 84,
                    .x1 = 8, .y1 = 64, .x2 = 110, .y2 = 16,
                    .stroke = 0xf59e0bff, .strokewidth = 3.5,
                    .startcap = .round, .endcap = .round, .dashcap = .round,
                    .dasharray = &dashes, .stretch = info.st,
                })),
                tile(ui, "Polyline", zx.polyline(ui, .{ .w = 120, .h = 84, .points = &wave, .stroke = 0x38bdf8ff, .strokewidth = 3, .linejoin = .round, .stretch = info.st })),
                tile(ui, "Polygon (EvenOdd)", zx.polygon(ui, .{ .w = 120, .h = 84, .points = &star, .fill = 0xa855f7b0, .stroke = 0xe879f9ff, .strokewidth = 2, .fillrule = .evenodd, .stretch = info.st })),
                tile(ui, "Path (SVG)", zx.path(ui, "F1 M 12 48 C 28 8, 60 8, 60 40 C 60 72, 92 72, 108 32", .{
                    .w = 120, .h = 84, .fillgrad = fill_grad, .stroke = 0xf43f5eff, .strokewidth = 2.5, .stretch = info.st,
                })),
            }),
            zx.text(ui, ui.fmt("Active Stretch: {s}", .{info.label}), .{ .fontsize = 13 }),
        })),
        common.example(ui, "Canvas surface recording custom XentDl commands.", zx.canvas(ui, .{ .w = 360, .h = 160, .dl = buildCanvasBytes(ui) }, .{})),
    });
}
