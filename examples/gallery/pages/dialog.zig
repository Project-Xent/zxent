const zx = @import("zxent");
const common = @import("../common.zig");

const results = [_][]const u8{ "Cancelled", "Deleted", "Archived" };

pub const State = struct {
    open: bool = false,
    result: i32 = -1,
    no_primary: bool = false,
    full: bool = false,
    lock: bool = false,
    closings: i32 = 0,
};

pub const Msg = union(enum) {
    open,
    result: i32,
    primary: bool,
    full: bool,
    lock: bool,
    closing,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .open => s.open = true,
        .result => |r| {
            s.open = false;
            s.result = r;
        },
        .primary => |v| s.no_primary = !v,
        .full => |v| s.full = v,
        .lock => |v| s.lock = v,
        .closing => s.closings += 1,
    }
}

fn lockBox(s: *const State, ui: anytype) zx.El {
    return zx.checkbox(ui, "Cancel Closing event", .{ .checked = s.lock, .on_change = .lock });
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const result = if (s.result >= 0 and s.result <= 2) results[@intCast(s.result)] else "(none yet)";
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "ContentDialog", "A modal dialog controlled by the model: open while a flag is true."),
        common.example(ui, "A dialog with Delete / Cancel buttons, enabled toggles, FullSizeDesired, and cancellable Closing.", common.demo(ui, .{
            zx.column(ui, .{ .gap = 8 }, .{
                zx.button(ui, "Show dialog", .{ .on_invoke = .open }),
                zx.checkbox(ui, "IsPrimaryButtonEnabled", .{ .checked = !s.no_primary, .on_change = .primary }),
                zx.checkbox(ui, "FullSizeDesired", .{ .checked = s.full, .on_change = .full }),
                lockBox(s, ui),
            }),
        }, ui.fmt("Last result: {s} | Closing events: {d}", .{ result, s.closings }))),
        zx.dialog(ui, "Delete file?", .{
            .open = s.open,
            .primary = "Delete",
            .secondary = "Archive",
            .close = "Cancel",
            .default_button = .close,
            .primary_enabled = !s.no_primary,
            .full_size = s.full,
            .closable = !s.lock,
            .on_closing = .closing,
            .on_close = .result,
        }, .{
            zx.text(ui, "This file will be permanently removed. This cannot be undone.", .{ .fontsize = 14 }),
            lockBox(s, ui),
        }),
    });
}
