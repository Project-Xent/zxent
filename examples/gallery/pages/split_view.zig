const zx = @import("zxent");
const common = @import("../common.zig");

const split_modes = [_][]const u8{ "Inline", "CompactInline", "Overlay", "CompactOverlay" };
const nav_labels = [_][]const u8{ "People", "Globe", "Message", "Mail" };

pub const State = struct {
    open: bool = true,
    mode: i32 = 0,
    right: bool = false,
    open_len: f32 = 256,
    compact_len: f32 = 48,
    nav: i32 = -1,
    scrim: bool = false,
    events: i32 = 0,
};

pub const Msg = union(enum) {
    toggle,
    open: bool,
    mode: i32,
    place: bool,
    open_len: f32,
    compact_len: f32,
    nav: i32,
    scrim: bool,
    event,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .toggle => s.open = !s.open,
        .open => |b| s.open = b,
        .mode => |m| s.mode = m,
        .place => |b| s.right = b,
        .open_len => |v| s.open_len = v,
        .compact_len => |v| s.compact_len = v,
        .nav => |i| s.nav = i,
        .scrim => |v| s.scrim = v,
        .event => s.events += 1,
    }
}

fn navRow(ui: anytype, right: *const bool, i: usize) zx.El {
    const icon = zx.fonticon(ui, nav_labels[i], .{});
    const label = zx.text(ui, nav_labels[i], .{});
    if (right.*) return zx.row(ui, .{ .gap = 24, .items = .center, .pr = 2 }, .{ zx.text(ui, nav_labels[i], .{ .grow = 1 }), icon });
    return zx.row(ui, .{ .gap = 24, .items = .center, .pl = 2 }, .{ icon, label });
}

fn pane(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 12, .fill = true, .items = .stretch, .pt = 12 }, .{
        zx.text(ui, "PANE CONTENT", .{ .fontsize = 14, .fontweight = .semi_bold, .ml = 60 }),
        zx.list(ui, .{ .grow = 1, .itemh = 40, .sel = s.nav, .on_select = .nav, .items = .{ nav_labels.len, &s.right, navRow } }, .{}),
    });
}

fn content(s: *const State, ui: anytype) zx.El {
    const label = if (s.nav >= 0) ui.fmt("{s} Page", .{nav_labels[@intCast(s.nav)]}) else "";
    return zx.column(ui, .{ .gap = 12, .pl = 12, .pt = 12 }, .{
        zx.text(ui, "SPLITVIEW CONTENT", .{ .fontsize = 14, .fontweight = .semi_bold }),
        zx.text(ui, label, .{ .fontsize = 14 }),
    });
}

fn option(ui: anytype, header: []const u8, control: zx.El) zx.El {
    return zx.column(ui, .{ .gap = 4 }, .{ zx.text(ui, header, .{ .fontsize = 14 }), control });
}

fn options(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 12, .items = .start }, .{
        zx.button(ui, "IsPaneOpen", .{ .style = if (s.open) zx.ButtonStyle.accent else zx.ButtonStyle.standard, .on_invoke = .toggle }),
        zx.toggleswitch(ui, .{ .checked = s.right, .header = "Placement", .oncontent = "Right", .offcontent = "Left", .on_change = .place }),
        option(ui, "DisplayMode", zx.combo(ui, "", .{ .w = 196, .items = &split_modes, .sel = s.mode, .on_select = .mode })),
        option(ui, "OpenPaneLength", zx.slider(ui, .{ .w = 196, .min = 128, .max = 500, .value = s.open_len, .step = 8, .on_change = .open_len })),
        option(ui, "CompactPaneLength", zx.slider(ui, .{ .w = 196, .min = 24, .max = 128, .value = s.compact_len, .step = 8, .on_change = .compact_len })),
        zx.checkbox(ui, "LightDismissOverlayMode: On", .{ .checked = s.scrim, .on_change = .scrim }),
        zx.text(ui, ui.fmt("Pane events: {d}", .{s.events}), .{ .fontsize = 13 }),
    });
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "SplitView", "A collapsible side pane beside main content: Inline and CompactInline push the content; Overlay and CompactOverlay float the pane over it."),
        common.example(ui, "A basic SplitView.", zx.row(ui, .{ .gap = 24, .wrap = .wrap }, .{
            zx.splitview(ui, .{
                .w = 400,
                .h = 300,
                .open = s.open,
                .on_open = .open,
                .display = @as(zx.SplitViewDisplayMode, @fromBackingInt(@intCast(s.mode))),
                .placement = if (s.right) zx.SplitViewPanePlacement.right else zx.SplitViewPanePlacement.left,
                .openlen = s.open_len,
                .compactlen = s.compact_len,
                .overlaymode = if (s.scrim) zx.LightDismissOverlay.on else zx.LightDismissOverlay.auto,
                .on_opening = .event,
                .on_opened = .event,
                .on_closing = .event,
                .on_closed = .event,
            }, .{
                zx.splitbody(ui, .{}, .{content(s, ui)}),
                zx.splitpane(ui, .{}, .{pane(s, ui)}),
            }),
            options(s, ui),
        })),
    });
}
