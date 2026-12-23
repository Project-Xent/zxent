const zx = @import("zxent");
const common = @import("../common.zig");

const titles = [_][]const u8{ "Sunrise", "Forest", "Ocean", "Dunes", "Aurora" };

pub const State = struct {
    page: i32 = 0,
    wrap: i32 = 0,
    endless: i32 = 0,
};

pub const Msg = union(enum) {
    select: i32,
    wrap: i32,
    endless: i32,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .select => |i| s.page = i,
        .wrap => |i| s.wrap = i,
        .endless => |i| s.endless = i,
    }
}

fn flipPage(ui: anytype, i: usize) zx.El {
    return zx.card(ui, .{ .items = .center, .justify = .center }, .{
        zx.text(ui, titles[i], .{ .fontsize = 32, .fontweight = .semi_bold }),
        zx.text(ui, ui.fmt("Page {d} of 5", .{i + 1}), .{ .fontsize = 13 }),
    });
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "FlipView", "One page at a time: hover for the nav arrows, use the wheel or arrow keys, or drive it from the PipsPager below — both post the same message."),
        common.example(ui, "FlipView + PipsPager sharing one selected index.", zx.column(ui, .{ .gap = 12, .items = .center }, .{
            zx.flip(ui, .{ .w = 560, .h = 300, .sel = s.page, .on_select = .select }, .{
                flipPage(ui, 0),
                flipPage(ui, 1),
                flipPage(ui, 2),
                flipPage(ui, 3),
                flipPage(ui, 4),
            }),
            zx.pips(ui, .{ .nitem = 5, .sel = s.page, .nav = .on_hover, .on_select = .select }),
        })),
        common.example(ui, "PipsPager with Wrap, PreviousButton=Visible, NextButton=OnHover.", common.demo(ui, .{
            zx.pips(ui, .{ .nitem = 5, .sel = s.wrap, .wrap = .wrap, .prevvis = .visible, .nextvis = .on_hover, .on_select = .wrap }),
        }, ui.fmt("Page {d} of 5", .{s.wrap + 1}))),
        common.example(ui, "PipsPager without a known page count: a negative count keeps adding pages.", common.demo(ui, .{
            zx.pips(ui, .{ .nitem = -1, .sel = s.endless, .prevvis = .visible, .nextvis = .visible, .on_select = .endless }),
        }, ui.fmt("Page {d}", .{s.endless + 1}))),
    });
}
