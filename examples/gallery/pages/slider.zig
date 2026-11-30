const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {
    basic: f32 = 50,
    step: f32 = 800,
    tick: f32 = 40,
    vert: f32 = 40,
    lo: f32 = 30,
    hi: f32 = 70,
};

pub const Msg = union(enum) {
    basic: f32,
    step: f32,
    tick: f32,
    vert: f32,
    range: struct { f32, f32 },
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .basic => |v| s.basic = v,
        .step => |v| s.step = v,
        .tick => |v| s.tick = v,
        .vert => |v| s.vert = v,
        .range => |r| {
            s.lo = r[0];
            s.hi = r[1];
        },
    }
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "Slider", "Use a Slider when users should be able to set a value along a continuous or stepped range."),
        common.example(ui, "A simple Slider.", common.demo(ui, .{
            zx.slider(ui, .{ .w = 300, .value = s.basic, .on_change = .basic }),
        }, ui.fmt("{d:.0}", .{s.basic}))),
        common.example(ui, "A Slider with range and steps specified.", common.demo(ui, .{
            zx.slider(ui, .{ .w = 300, .min = 500, .max = 1000, .value = s.step, .step = 10, .smallchange = 10, .largechange = 100, .on_change = .step }),
        }, ui.fmt("{d:.0}", .{s.step}))),
        common.example(ui, "A Slider with tick marks.", common.demo(ui, .{
            zx.slider(ui, .{ .w = 300, .value = s.tick, .tick = 20, .tickplace = .outside, .snapsto = .ticks, .on_change = .tick }),
        }, ui.fmt("{d:.0}", .{s.tick}))),
        common.example(ui, "A vertical Slider: arrow keys move it, the minimum sits at the bottom.", common.demo(ui, .{
            zx.slider(ui, .{ .h = 180, .value = s.vert, .dir = .column, .tick = 20, .tickplace = .outside, .on_change = .vert }),
        }, ui.fmt("{d:.0}", .{s.vert}))),
        common.example(ui, "A range Slider: two thumbs that cannot cross, each reachable with Tab.", common.demo(ui, .{
            zx.slider(ui, .{ .w = 300, .range = true, .rangestart = s.lo, .rangeend = s.hi, .tick = 10, .tickplace = .outside, .on_range = .range }),
        }, ui.fmt("{d:.0} - {d:.0}", .{ s.lo, s.hi }))),
    });
}
