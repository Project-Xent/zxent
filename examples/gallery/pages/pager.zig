const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {
    page: i32 = 0,
    number: i32 = 0,
    combo: i32 = 0,
};

pub const Msg = union(enum) {
    select: i32,
    number: i32,
    combo: i32,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .select => |i| s.page = i,
        .number => |i| s.number = i,
        .combo => |i| s.combo = i,
    }
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "PagerControl", "A numeric/arrow pager (distinct from the dot PipsPager): First/Previous/Next/Last buttons around a number panel with ellipses, a NumberBox, or a ComboBox."),
        common.example(ui, "Number panel (32 pages) with First/Last buttons.", common.card(ui, .{ .gap = 12, .items = .start }, .{
            zx.pager(ui, .{
                .nitem = 32,
                .sel = s.page,
                .display = .button_panel,
                .first = .visible,
                .last = .visible,
                .on_select = .select,
            }),
            zx.text(ui, ui.fmt("Page {d} of 32", .{s.page + 1}), .{ .fontsize = 13 }),
        })),
        common.example(ui, "NumberBox display.", zx.pager(ui, .{
            .nitem = 32,
            .sel = s.number,
            .display = .number_box,
            .on_select = .number,
        })),
        common.example(ui, "ComboBox display.", zx.pager(ui, .{
            .nitem = 32,
            .sel = s.combo,
            .display = .combo_box,
            .on_select = .combo,
        })),
    });
}
