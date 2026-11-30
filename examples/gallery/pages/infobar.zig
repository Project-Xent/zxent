const zx = @import("zxent");
const common = @import("../common.zig");

const titles = [_][]const u8{ "Informational", "Success", "Warning", "Error" };
const severities = [_]zx.InfoBarSeverity{ .informational, .success, .warning, .@"error" };

pub const State = struct {
    open: [4]bool = .{ true, true, true, true },
};

pub const Msg = union(enum) {
    close: usize,
    reset,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .close => |i| s.open[i] = false,
        .reset => s.open = .{ true, true, true, true },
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
    });
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "InfoBar", "Use an InfoBar for essential status messages. Closing one just flips a model flag."),
        common.example(ui, "One bar per severity; close them, then restore.", zx.column(ui, .{ .gap = 8, .items = .stretch }, .{
            zx.column(ui, .{ .gap = 8, .items = .stretch }, .{ bar(s, ui, 0), bar(s, ui, 1), bar(s, ui, 2), bar(s, ui, 3) }),
            zx.button(ui, "Restore all info bars", .{ .alignself = .start, .on_invoke = .reset }),
        })),
    });
}
