const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {
    busy: bool = false,
    count: i32 = 0,
};

pub const Msg = union(enum) {
    refresh: i32,
    done,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .refresh => {
            s.busy = true;
            s.count += 1;
        },
        .done => s.busy = false,
    }
}

fn refreshRow(ui: anytype, i: usize) zx.El {
    return zx.text(ui, ui.fmt("Row {d}", .{i}), .{});
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "PullToRefresh", "A RefreshContainer wrapping scrollable content. Pull from the top edge to refresh."),
        common.example(ui, "List inside a top-edge pull container.", zx.column(ui, .{ .gap = 12, .items = .stretch }, .{
            zx.refresh(ui, .{ .h = 360, .refreshing = s.busy, .on_refresh = .refresh }, .{
                zx.list(ui, .{ .grow = 1, .itemh = 40, .items = .{ 40, refreshRow } }, .{}),
            }),
            zx.text(ui, ui.fmt("Refresh count: {d}. {s}", .{ s.count, if (s.busy) "Refreshing…" else "Idle" }), .{ .fontsize = 13 }),
            zx.button(ui, "End refresh", .{ .on_invoke = .done, .enabled = s.busy }),
        })),
    });
}
