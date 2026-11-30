const zx = @import("zxent");
const common = @import("../common.zig");

const grid_groups = [_]i32{ 7, 12, 3, 18, 5, 9, 14, 2, 11, 6 };

pub const State = struct {
    sel: i32 = -1,
};

pub const Msg = union(enum) {
    select: i32,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .select => |i| s.sel = i,
    }
}

fn gridCell(ui: anytype, i: usize) zx.El {
    return zx.column(ui, .{ .items = .center, .justify = .center }, .{
        zx.text(ui, ui.fmt("{d}", .{i}), .{ .fontsize = 20, .fontweight = .semi_bold }),
        zx.text(ui, ui.fmt("Item {d}", .{i}), .{ .fontsize = 11 }),
    });
}

fn gridHeader(ui: anytype, group: usize) zx.El {
    return zx.text(ui, ui.fmt("Group {d}", .{group + 1}), .{});
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const status = if (s.sel >= 0) ui.fmt("Selected cell: {d}", .{s.sel}) else "Nothing selected yet.";
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "GridView", "The same virtualized items host wrapping cells across auto-fit columns. Arrow keys navigate in 2D; the selection ring is the WinUI accent border."),
        common.example(ui, "10,000 uniform cells; columns follow the width.", zx.column(ui, .{ .gap = 12, .items = .stretch }, .{
            zx.gridview(ui, .{ .h = 420, .itemh = 104, .itemw = 152, .sel = s.sel, .on_select = .select, .items = .{ 10_000, gridCell } }, .{}),
            zx.text(ui, status, .{ .fontsize = 13 }),
        })),
        common.example(ui, "Grouped: each group starts a new row under its header; headers stick while the group is in view.", zx.gridview(ui, .{
            .h = 420,
            .itemh = 104,
            .itemw = 152,
            .sel = -1,
            .groups = .{ &grid_groups, gridHeader },
            .items = .{ 0, gridCell },
        }, .{})),
    });
}
