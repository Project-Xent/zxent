const zx = @import("zxent");
const common = @import("../common.zig");

const titles = [_][]const u8{ "Informational", "Success", "Warning", "Error" };
const severities = [_]zx.InfoBarSeverity{ .informational, .success, .warning, .@"error" };

pub const State = struct {
    open: [4]bool = @splat(true),
    sync_closed: bool = false,
    hide_icon: bool = false,
    actions: i32 = 0,
};

pub const Msg = union(enum) {
    close: usize,
    reset,
    sync_toggle,
    icon: bool,
    action,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .close => |i| s.open[i] = false,
        .reset => s.open = @splat(true),
        .sync_toggle => s.sync_closed = !s.sync_closed,
        .icon => |v| s.hide_icon = !v,
        .action => s.actions += 1,
    }
}

fn bar(s: *const State, ui: anytype, comptime i: usize) ?zx.El {
    if (!s.open[i]) return null;
    return zx.infobar(ui, titles[i], .{
        .key = i,
        .message = "Essential app message; closable like the real control.",
        .severity = severities[i],
        .closable = true,
        .on_close = Msg{ .close = i },
    }, .{});
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "InfoBar", "Use an InfoBar for essential status messages. Closing one just flips a model flag."),
        common.example(ui, "One bar per severity; close them, then restore.", zx.column(ui, .{ .gap = 8, .items = .stretch }, .{
            zx.column(ui, .{ .gap = 8, .items = .stretch }, .{ bar(s, ui, 0), bar(s, ui, 1), bar(s, ui, 2), bar(s, ui, 3) }),
            zx.button(ui, "Restore all info bars", .{ .alignself = .start, .on_invoke = .reset }),
        })),
        common.example(ui, "Controlled Closed, ActionText, custom Icon, HideIcon, and custom Content.", zx.column(ui, .{ .gap = 8, .items = .stretch }, .{
            zx.row(ui, .{ .gap = 12, .items = .center }, .{
                zx.button(ui, if (s.sync_closed) "Open InfoBar" else "Close InfoBar", .{ .on_invoke = .sync_toggle }),
                zx.checkbox(ui, "IsIconVisible", .{ .checked = !s.hide_icon, .on_change = .icon }),
                zx.text(ui, ui.fmt("Action clicks: {d}", .{s.actions}), .{ .fontsize = 13 }),
            }),
            zx.infobar(ui, "Syncing", .{
                .message = "Background workspace sync in progress.",
                .severity = .informational,
                .closable = true,
                .open = !s.sync_closed,
                .iconvisible = !s.hide_icon,
                .icon = "Sync",
                .action = "Retry",
                .on_invoke = .action,
                .on_close = @as(Msg, .sync_toggle),
            }, .{zx.progress(ui, .{ .value = 65, .max = 100 })}),
        })),
    });
}
