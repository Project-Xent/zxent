const zx = @import("zxent");
const common = @import("../common.zig");

const commands = [_][]const u8{ "Add", "Edit", "Share", "Save", "Delete", "Copy", "Cut", "Paste", "Settings", "Print" };

const share_targets = [_][]const u8{ "Email", "Copy link", "Nearby share" };

pub const State = struct {
    last: i32 = -1,
    open: bool = false,
    fav: bool = false,
    bold: bool = false,
    stage: []const u8 = "Closed",
    stages: i32 = 0,
    overflow: ?zx.DynamicOverflowAction = null,
    overflows: i32 = 0,
    share: i32 = -1,
    filter: common.Str = .{},
};

pub const Msg = union(enum) {
    action: i32,
    open: bool,
    fav: bool,
    bold: bool,
    stage: []const u8,
    overflow: i32,
    share: i32,
    filter: []const u8,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .action => |i| s.last = i,
        .open => |v| s.open = v,
        .fav => |v| s.fav = v,
        .bold => |v| s.bold = v,
        .stage => |name| {
            s.stage = name;
            s.stages += 1;
        },
        .overflow => |a| {
            s.overflow = @fromBackingInt(@intCast(a));
            s.overflows += 1;
        },
        .share => |i| s.share = i,
        .filter => |t| s.filter.set(t),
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

fn shareEntry(comptime i: i32, icon: []const u8) struct { label: []const u8, icon: []const u8, on_invoke: Msg } {
    return .{ .label = share_targets[i], .icon = icon, .on_invoke = Msg{ .share = i } };
}

fn shareButton(ui: anytype) zx.El {
    return zx.appbarbutton(ui, "Share", .{
        .icon = "Share",
        .on_invoke = Msg{ .action = 2 },
        .menu = .{ shareEntry(0, "Mail"), shareEntry(1, "Link"), shareEntry(2, "Share") },
    });
}

fn barStatus(s: *const State, ui: anytype) []const u8 {
    return ui.fmt("Cmd: {s} | Share flyout: {s} | Filter: {s} | Stage: {s} ({d})", .{
        if (s.last >= 0) commands[@intCast(s.last)] else "none",
        if (s.share >= 0) share_targets[@intCast(s.share)] else "none",
        if (s.filter.get().len > 0) s.filter.get() else "empty",
        s.stage,
        s.stages,
    });
}

fn overflowStatus(s: *const State, ui: anytype) []const u8 {
    const action = if (s.overflow) |a| switch (a) {
        .adding => "AddingToOverflow",
        .removing => "RemovingFromOverflow",
    } else "none";
    return ui.fmt("DynamicOverflowItemsChanging: {s} ({d})", .{ action, s.overflows });
}

fn barCard(ui: anytype, bar: zx.El, status: []const u8) zx.El {
    return common.card(ui, .{ .gap = 12, .items = .stretch }, .{
        zx.text(ui, status, .{ .fontsize = 13 }),
        bar,
    });
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const labeled = zx.commandbar(ui, .{
        .open = s.open,
        .on_open = .open,
        .on_opening = Msg{ .stage = "Opening" },
        .on_opened = Msg{ .stage = "Opened" },
        .on_closing = Msg{ .stage = "Closing" },
        .on_closed = Msg{ .stage = "Closed" },
    }, .{
        zx.text(ui, "Now editing: roadmap.docx", .{ .fontsize = 13, .fontweight = .semi_bold, .ml = 8, .mr = 12 }),
        zx.appbarelement(ui, .{ .padding = .{ 4, 8, 4, 0 } }, .{
            zx.textbox(ui, "Quick filter...", .{ .w = 136, .text = s.filter.get(), .on_change = .filter }),
        }),
        command(ui, 0, false, ""),
        command(ui, 1, false, ""),
        shareButton(ui),
        zx.appbarsep(ui, .{}),
        zx.appbartoggle(ui, "Favorite", .{ .icon = "Favorite", .checked = s.fav, .on_change = .fav }),
        command(ui, 8, true, "Ctrl+I"),
        command(ui, 9, true, "Ctrl+P"),
    });
    const dynamic = zx.commandbar(ui, .{ .labels = .right, .dynamic = true, .on_overflowchanging = .overflow }, .{
        zx.text(ui, "Toolbar", .{ .fontsize = 13, .ml = 8, .mr = 12 }),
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
        common.example(ui, "Custom left Content, AppBarElementContainer (TextBox), AppBarButton Menu (Share), Opening/Closing.", barCard(ui, labeled, barStatus(s, ui))),
        common.example(ui, "Labels on the right with dynamic overflow and DynamicOverflowItemsChanging.", barCard(ui, dynamic, overflowStatus(s, ui))),
        common.example(ui, "Minimal closed display mode.", barCard(ui, minimal, barStatus(s, ui))),
    });
}
