const zx = @import("zxent");
const common = @import("../common.zig");

const commands = [_][]const u8{ "Add", "Edit", "Share", "Save", "Delete", "Copy", "Cut", "Paste", "Settings", "Print" };

pub const State = struct {
    last: i32 = -1,
    open: bool = false,
    fav: bool = false,
    bold: bool = false,
};

pub const Msg = union(enum) {
    action: i32,
    open: bool,
    fav: bool,
    bold: bool,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .action => |i| s.last = i,
        .open => |v| s.open = v,
        .fav => |v| s.fav = v,
        .bold => |v| s.bold = v,
    }
}

fn command(ui: anytype, comptime i: i32, secondary: bool, accel: []const u8) zx.El {
    return zx.appbarbutton(ui, commands[i], .{
        .icon = commands[i],
        .accel = accel,
        .secondary = secondary,
        .on_invoke = Msg{ .action = i },
    });
}

fn barCard(ui: anytype, bar: zx.El, status: []const u8) zx.El {
    return common.card(ui, .{ .gap = 12, .items = .stretch }, .{
        zx.text(ui, status, .{ .fontsize = 14 }),
        bar,
    });
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const last = if (s.last >= 0) ui.fmt("You clicked: {s}", .{commands[@intCast(s.last)]}) else "Click a command.";
    const labeled = zx.commandbar(ui, .{ .open = s.open, .on_open = .open }, .{
        command(ui, 0, false, ""),
        command(ui, 1, false, ""),
        command(ui, 2, false, ""),
        zx.appbarsep(ui, .{}),
        zx.appbartoggle(ui, "Favorite", .{ .icon = "Favorite", .checked = s.fav, .on_change = .fav }),
        command(ui, 8, true, "Ctrl+I"),
        command(ui, 9, true, "Ctrl+P"),
    });
    const dynamic = zx.commandbar(ui, .{ .labels = .right, .dynamic = true }, .{
        command(ui, 0, false, ""),
        command(ui, 1, false, ""),
        command(ui, 2, false, ""),
        command(ui, 3, false, ""),
        zx.appbarsep(ui, .{}),
        command(ui, 4, false, ""),
        command(ui, 5, false, ""),
        command(ui, 6, false, ""),
        command(ui, 7, false, ""),
        zx.appbartoggle(ui, "Bold", .{ .icon = "Font", .checked = s.bold, .secondary = true, .on_change = .bold }),
        command(ui, 8, true, "Ctrl+I"),
    });
    const minimal = zx.commandbar(ui, .{ .mode = .minimal }, .{
        command(ui, 0, false, ""),
        command(ui, 1, false, ""),
        command(ui, 9, true, "Ctrl+P"),
    });
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "CommandBar", "A toolbar for primary commands, with secondary commands in an overflow menu."),
        common.example(ui, "Labels show when the bar is open; secondary commands go to the overflow menu.", barCard(ui, labeled, last)),
        common.example(ui, "Labels on the right with dynamic overflow. Narrow the window to move commands into the menu.", barCard(ui, dynamic, last)),
        common.example(ui, "Minimal closed display mode.", barCard(ui, minimal, last)),
    });
}
