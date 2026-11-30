const zx = @import("zxent");
const common = @import("../common.zig");

const results = [_][]const u8{ "Cancelled", "Deleted", "Secondary" };

pub const State = struct {
    open: bool = false,
    result: i32 = -1,
};

pub const Msg = union(enum) {
    open,
    result: i32,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .open => s.open = true,
        .result => |r| {
            s.open = false;
            s.result = r;
        },
    }
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const result = if (s.result >= 0 and s.result <= 2) results[@intCast(s.result)] else "(none yet)";
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "ContentDialog", "A modal dialog controlled by the model: open while a flag is true."),
        common.example(ui, "A dialog with Delete / Cancel buttons. Cancel is the default.", common.demo(ui, .{
            zx.button(ui, "Show dialog", .{ .on_invoke = .open }),
        }, ui.fmt("Last result: {s}", .{result}))),
        zx.dialog(ui, "Delete file?", .{
            .open = s.open,
            .primary = "Delete",
            .close = "Cancel",
            .default_button = .close,
            .w = 400,
            .contenth = 56,
            .on_close = .result,
        }, .{
            zx.text(ui, "This file will be permanently removed. This cannot be undone.", .{ .fontsize = 14 }),
        }),
    });
}
