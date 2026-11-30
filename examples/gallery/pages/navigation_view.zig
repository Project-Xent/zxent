const zx = @import("zxent");
const common = @import("../common.zig");

const settings_index: i32 = zx.c.XTK_NAV_SETTINGS;
const home_index: i32 = 1;

const mode_names = [_][]const u8{ "LeftCompact", "LeftMinimal", "Top", "Left", "Auto" };
const mode_values = [_]zx.NavPaneMode{ .left_compact, .left_minimal, .top, .left, .auto };

const demo_items = [_]zx.NavItem{
    .{ .kind = .header, .label = "Tools" },
    .{ .kind = .item, .icon = "Home", .label = "Home" },
    .{ .kind = .item, .icon = "Folder", .label = "Documents" },
    .{ .kind = .item, .icon = "Favorite", .label = "Favorites" },
    .{ .kind = .footer_header, .label = "Info" },
    .{ .kind = .footer, .icon = "Help", .label = "Help" },
};

const suggestions = [_][]const u8{ "Documents", "Favorites" };

pub const State = struct {
    sel: i32 = home_index,
    hide_settings: bool = false,
    mode: i32 = 0,
    hide_header: bool = false,
};

pub const Msg = union(enum) {
    select: i32,
    back,
    hide_settings: bool,
    mode: i32,
    pick_settings,
    hide_header: bool,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .select => |i| s.sel = i,
        .back => s.sel = home_index,
        .hide_settings => |v| s.hide_settings = v,
        .mode => |i| if (i >= 0 and i < mode_values.len) {
            s.mode = i;
        },
        .pick_settings => s.sel = settings_index,
        .hide_header => |v| s.hide_header = v,
    }
}

fn title(sel: i32) []const u8 {
    if (sel == settings_index) return "Settings";
    if (sel >= 0 and sel < demo_items.len) return demo_items[@intCast(sel)].label orelse "";
    return "None";
}

fn options(s: *const State, ui: anytype) zx.El {
    return zx.row(ui, .{ .gap = 12, .items = .center, .wrap = .wrap }, .{
        zx.combo(ui, "Pane display mode", .{ .items = &mode_names, .sel = s.mode, .on_select = .mode }),
        zx.checkbox(ui, "Hide Settings", .{ .checked = s.hide_settings, .on_change = .hide_settings }),
        zx.button(ui, "Select Settings", .{ .on_invoke = .pick_settings }),
        zx.checkbox(ui, "Hide page header outside Minimal", .{ .checked = s.hide_header, .on_change = .hide_header }),
    });
}

fn paneHeader(ui: anytype) zx.El {
    return zx.navslot(ui, .{ .slot = .header }, .{
        zx.row(ui, .{ .h = 48, .items = .center }, .{zx.text(ui, "Menu", .{ .fontsize = 14, .textwrap = false })}),
    });
}

fn preview(s: *const State, ui: anytype) zx.El {
    const mode = mode_values[@intCast(s.mode)];
    return zx.nav(ui, .{
        .h = 440,
        .items = &demo_items,
        .sel = s.sel,
        .display = mode,
        .pane_title = "Navigation",
        .settings_visible = !s.hide_settings,
        .always_show_header = !s.hide_header,
        .back_enabled = s.sel != home_index,
        .on_backrequested = .back,
        .on_select = .select,
    }, .{
        if (mode == .top) paneHeader(ui) else null,
        zx.navslot(ui, .{ .slot = .search }, .{
            zx.suggest(ui, "Find a page", .{ .items = &suggestions, .icon = "Search" }),
        }),
        zx.navslot(ui, .{ .slot = .page_header }, .{
            zx.text(ui, "Page header", .{ .fontsize = 28, .fontweight = .semi_bold, .margin = .{ 16, 8, 16, 0 } }),
        }),
        zx.navslot(ui, .{ .slot = .content_overlay }, .{
            zx.text(ui, "Navigation preview", .{ .fontsize = 12, .margin = .{ 8, 6, 8, 6 } }),
        }),
        zx.column(ui, .{ .padding = .{ 16, 12, 16, 12 } }, .{
            zx.text(ui, ui.fmt("Selected: {s}", .{title(s.sel)}), .{ .fontsize = 14 }),
        }),
    });
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 16, .items = .stretch }, .{
        common.header(ui, "NavigationView", "Try the pane modes, Back, and the built-in Settings item."),
        options(s, ui),
        preview(s, ui),
    });
}
