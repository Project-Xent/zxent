const zx = @import("zxent");
const common = @import("../common.zig");

const split_modes = [_][]const u8{ "Inline", "CompactInline", "Overlay", "CompactOverlay" };

pub const State = struct {
    open: bool = false,
    mode: i32 = 0,
    right: bool = false,
};

pub const Msg = union(enum) {
    toggle,
    open: bool,
    mode: i32,
    place: bool,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .toggle => s.open = !s.open,
        .open => |b| s.open = b,
        .mode => |m| s.mode = m,
        .place => |b| s.right = b,
    }
}

fn paneItem(ui: anytype, icon: []const u8, label: []const u8) zx.El {
    return zx.row(ui, .{ .h = 40, .items = .center }, .{
        zx.row(ui, .{ .w = 48, .items = .center, .justify = .center }, .{
            zx.fonticon(ui, icon, .{ .fontsize = 16 }),
        }),
        zx.text(ui, label, .{}),
    });
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const pane = zx.column(ui, .{ .gap = 4, .items = .stretch, .py = 8 }, .{
        paneItem(ui, "Home", "Home"),
        paneItem(ui, "Folder", "Documents"),
        paneItem(ui, "Camera", "Pictures"),
        paneItem(ui, "Settings", "Settings"),
    });
    const content = zx.column(ui, .{ .gap = 12, .items = .start, .p = 16 }, .{
        zx.button(ui, "\xE2\x98\xB0 Toggle pane", .{ .on_invoke = .toggle }),
        zx.text(ui, "Main content area", .{ .fontsize = 20, .fontweight = .semi_bold }),
        zx.text(ui, if (s.open) "The pane is open." else "The pane is collapsed.", .{ .fontsize = 13 }),
    });
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "SplitView", "A collapsible side pane beside main content: Inline and CompactInline push the content; Overlay and CompactOverlay float the pane over it."),
        zx.row(ui, .{ .gap = 12, .items = .center, .wrap = .wrap }, .{
            zx.combo(ui, "Display mode", .{ .items = &split_modes, .sel = s.mode, .on_select = .mode }),
            zx.checkbox(ui, "Pane on right", .{ .checked = s.right, .on_change = .place }),
        }),
        zx.splitview(ui, .{
            .h = 320,
            .open = s.open,
            .on_open = .open,
            .display = @as(zx.SplitViewDisplayMode, @fromBackingInt(@intCast(s.mode))),
            .placement = if (s.right) zx.SplitViewPanePlacement.right else zx.SplitViewPanePlacement.left,
        }, .{
            zx.splitbody(ui, .{}, .{content}),
            zx.splitpane(ui, .{}, .{pane}),
        }),
    });
}
