const zx = @import("zxent");
const common = @import("../common.zig");

const items = [_][]const u8{ "Option A", "Option B", "Option C" };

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
    const status = if (s.sel >= 0 and s.sel < items.len) items[@intCast(s.sel)] else "Nothing selected";
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "RadioButtons", "A grouped set of mutually exclusive radio options — one control, one selection index."),
        common.example(ui, "A RadioButtons group with a header.", common.demo(ui, .{
            zx.radiogroup(ui, .{ .sel = s.sel, .on_select = .select, .header = "Background", .items = &items }, .{}),
        }, ui.fmt("Selected: {s}", .{status}))),
    });
}
