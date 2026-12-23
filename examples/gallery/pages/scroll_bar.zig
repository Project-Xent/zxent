const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {
    v: f64 = 200.0,
    h: f64 = 0.0,
    done: i32 = 0,
};

pub const Msg = union(enum) {
    v: f64,
    h: f64,
    scroll_done,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .v => |x| s.v = x,
        .h => |x| s.h = x,
        .scroll_done => s.done += 1,
    }
}

fn wideContent(ui: anytype, label: []const u8) zx.El {
    return zx.card(ui, .{ .w = 600, .h = 400, .p = 12 }, .{zx.text(ui, label, .{})});
}

fn scrolled(_: zx.ScrollPos) Msg {
    return .scroll_done;
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "ScrollBar", "A ScrollBar reports where the user asked to scroll to; it moves nothing on its own. ViewportSize is in the same units as the range and decides how much of the track the thumb covers."),
        common.example(ui, "A vertical ScrollBar over a range of 1000 with a viewport of 200.", common.demo(ui, .{
            zx.scrollbar(ui, .{ .h = 200, .max = 1000, .value = s.v, .viewport = 200, .on_change = .v }),
        }, ui.fmt("{d:.0}", .{s.v}))),
        common.example(ui, "A horizontal ScrollBar. Page steps come from LargeChange, the line buttons from SmallChange.", common.demo(ui, .{
            zx.scrollbar(ui, .{
                .w = 300,
                .dir = .row,
                .max = 500,
                .value = s.h,
                .viewport = 100,
                .smallchange = 5,
                .largechange = 100,
                .on_change = .h,
            }),
        }, ui.fmt("{d:.0}", .{s.h}))),
        common.example(ui, "A disabled ScrollBar.", common.demo(ui, .{
            zx.scrollbar(ui, .{ .h = 200, .max = 1000, .value = 300, .viewport = 200, .enabled = false }),
        }, null)),
        common.example(ui, "ScrollViewer: visible horizontal bar, hidden vertical bar with VerticalAnchorRatio=1 (left) vs VerticalScrollMode=Disabled (right).", common.demo(ui, .{
            zx.row(ui, .{ .gap = 16 }, .{
                zx.scroll(ui, .{
                    .w = 260,
                    .h = 160,
                    .a11y = .{ .id = "scroll-sv-main", .name = "ScrollViewer Anchor" },
                    .hbar = .visible,
                    .vbar = .hidden,
                    .vanchor = 1,
                    .on_scrollend = scrolled,
                }, .{wideContent(ui, "H Visible / V Hidden / VAnchor=1.0")}),
                zx.scroll(ui, .{
                    .w = 260,
                    .h = 160,
                    .a11y = .{ .id = "scroll-sv-locked", .name = "ScrollViewer VLocked" },
                    .vmode = .disabled,
                }, .{wideContent(ui, "VScrollMode=Disabled")}),
            }),
        }, ui.fmt("Scroll completed: {d}", .{s.done}))),
    });
}
