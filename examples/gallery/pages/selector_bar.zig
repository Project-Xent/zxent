const zx = @import("zxent");
const common = @import("../common.zig");

const items = [_]zx.SelectorItem{
    .{ .text = "All", .icon = "List" },
    .{ .text = "Music", .icon = "MusicNote" },
    .{ .text = "Video", .icon = "Video" },
    .{ .text = "Photos", .icon = "Pictures" },
};

pub const State = struct {
    sel: i32 = 0,
};

pub const Msg = union(enum) {
    select: i32,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .select => |i| s.sel = i,
    }
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const status = if (s.sel >= 0 and s.sel < items.len) ui.fmt("Filter: {s}", .{items[@intCast(s.sel)].text}) else "No filter selected.";
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "SelectorBar", "A horizontal strip of pill toggles — one selected item at a time."),
        common.example(ui, "Icon+text selector items.", common.demo(ui, .{
            zx.selector(ui, .{ .items = &items, .sel = s.sel, .on_select = .select }, .{}),
        }, status)),
    });
}
