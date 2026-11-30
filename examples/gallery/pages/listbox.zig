const zx = @import("zxent");
const common = @import("../common.zig");

const fonts = [_][]const u8{
    "Arial", "Calibri", "Cambria", "Consolas", "Courier New", "Georgia", "Segoe UI", "Tahoma", "Times New Roman", "Verdana",
};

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

fn listboxRow(ui: anytype, i: usize) zx.El {
    return zx.text(ui, fonts[i], .{});
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const status = if (s.sel >= 0) ui.fmt("Font: {s}", .{fonts[@intCast(s.sel)]}) else "Pick a font.";
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "ListBox", "The bordered list surface with accent-filled selection."),
        common.example(ui, "Selection fills the row with the accent at WinUI's 0.6/0.8/0.9 opacities.", zx.row(ui, .{ .gap = 16, .wrap = .wrap }, .{
            zx.listbox(ui, .{ .w = 260, .h = 320, .itemh = 40, .sel = s.sel, .on_select = .select, .items = .{ fonts.len, listboxRow } }, .{}),
            zx.text(ui, status, .{ .fontsize = 13 }),
        })),
    });
}
