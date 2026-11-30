const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {
    invoked: i32 = -1,
};

pub const Msg = union(enum) {
    invoke: i32,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .invoke => |i| s.invoked = i,
    }
}

fn itemsCell(ui: anytype, i: usize) zx.El {
    return zx.card(ui, .{ .p = 12, .items = .center }, .{
        zx.text(ui, ui.fmt("Item {d}", .{i}), .{ .fontweight = .semi_bold }),
        zx.text(ui, "Tap to invoke", .{ .fontsize = 11 }),
    });
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const inv = if (s.invoked >= 0) ui.fmt("Invoked: {d}", .{s.invoked}) else "Tap a cell to invoke.";
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "ItemsView", "ItemsRepeater + layout + ItemContainer chrome. Here: a wrapping flow of 24 cards."),
        common.example(ui, "Flow layout with ItemInvoked (no selection chrome).", zx.column(ui, .{ .gap = 12, .items = .stretch }, .{
            zx.itemsview(ui, .{
                .h = 360,
                .itemh = 96,
                .itemw = 140,
                .gap = 8,
                .mode = .none,
                .invoked = true,
                .on_invoke = .invoke,
                .items = .{ 24, itemsCell },
            }, .{}),
            zx.text(ui, inv, .{ .fontsize = 13 }),
        })),
    });
}
