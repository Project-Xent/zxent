const std = @import("std");
const zx = @import("zxent");
const common = @import("../common.zig");

const settings_index: i32 = zx.c.XTK_NAV_SETTINGS;
const max_entries = 9;
const max_history = 64;

const mode_names = [_][]const u8{ "LeftCompact", "LeftMinimal", "Top", "Left", "Auto" };
const mode_values = [_]zx.NavPaneMode{ .left_compact, .left_minimal, .top, .left, .auto };

const suggestions = [_][]const u8{ "Documents", "Favorites" };

const Page = enum {
    none,
    home,
    documents,
    specs,
    drafts,
    favorites,
    help,
    settings,

    fn label(self: Page) []const u8 {
        return switch (self) {
            .none => "None",
            .home => "Home",
            .documents => "Documents",
            .specs => "Specs",
            .drafts => "Drafts",
            .favorites => "Favorites",
            .help => "Help",
            .settings => "Settings",
        };
    }
};

const Visit = struct { page: Page, transition: zx.NavTransitionKind };

const Option = enum { hide_settings, hide_header, hide_toggle, narrow_pane, follow_focus };

const Entries = struct {
    pages: [max_entries]Page = undefined,
    items: [max_entries]zx.NavItem = undefined,
    len: usize = 0,

    fn add(self: *Entries, page: Page, item: zx.NavItem) void {
        self.pages[self.len] = page;
        self.items[self.len] = item;
        self.len += 1;
    }
};

pub const State = struct {
    history: [max_history]Visit = @splat(.{ .page = .home, .transition = .suppress }),
    count: usize = 1,
    at: usize = 0,
    went_back: bool = false,
    mode: i32 = 0,
    display: zx.NavDisplayMode = .compact,
    pane_events: i32 = 0,
    docs_loaded: bool = false,
    docs_expanded: bool = false,
    options: std.EnumArray(Option, bool) = .initFill(false),
};

pub const Msg = union(enum) {
    select: i32,
    back,
    forward,
    mode: i32,
    pick_settings,
    display: i32,
    pane_event,
    expand: struct { i32, bool },
    option: struct { Option, bool },
};

fn entries(s: *const State) Entries {
    var out: Entries = .{};
    out.add(.none, .{ .kind = .header, .label = "Tools" });
    out.add(.home, .{ .kind = .item, .icon = "Home", .label = "Home" });
    out.add(.documents, .{ .kind = .item, .icon = "Folder", .label = "Documents", .unrealized = !s.docs_loaded, .expanded = s.docs_expanded });
    if (s.docs_loaded) {
        out.add(.specs, .{ .kind = .child, .icon = "Document", .label = "Specs" });
        out.add(.drafts, .{ .kind = .child, .icon = "Edit", .label = "Drafts" });
    }
    out.add(.favorites, .{ .kind = .item, .icon = "Favorite", .label = "Favorites", .badge = .{ .mode = .number, .value = 3 } });
    out.add(.none, .{ .kind = .footer_header, .label = "Info" });
    out.add(.help, .{ .kind = .footer, .icon = "Help", .label = "Help", .badge = .{ .mode = .dot } });
    return out;
}

fn indexOf(s: *const State, page: Page) i32 {
    if (page == .settings) return settings_index;
    const all = entries(s);
    const at = std.mem.indexOfScalar(Page, all.pages[0..all.len], page) orelse return -1;
    return @intCast(at);
}

fn pageAt(s: *const State, index: i32) Page {
    if (index == settings_index) return .settings;
    const all = entries(s);
    if (index < 0 or index >= all.len) return .none;
    return all.pages[@intCast(index)];
}

fn paneMode(s: *const State) zx.NavPaneMode {
    return mode_values[@intCast(s.mode)];
}

fn navigate(s: *State, page: Page) void {
    const current = s.history[s.at].page;
    if (page == .none or page == current) return;
    const transition = zx.navTransition(indexOf(s, current), indexOf(s, page), paneMode(s));
    if (s.at + 1 == max_history) {
        std.mem.copyForwards(Visit, s.history[0 .. max_history - 1], s.history[1..]);
        s.at -= 1;
    }
    s.at += 1;
    s.history[s.at] = .{ .page = page, .transition = transition };
    s.count = s.at + 1;
    s.went_back = false;
}

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .select => |i| navigate(s, pageAt(s, i)),
        .pick_settings => navigate(s, .settings),
        .back => if (s.at > 0) {
            s.history[s.at - 1].transition = s.history[s.at].transition;
            s.at -= 1;
            s.went_back = true;
        },
        .forward => if (s.at + 1 < s.count) {
            s.at += 1;
            s.went_back = false;
        },
        .mode => |i| if (i >= 0 and i < mode_values.len) {
            s.mode = i;
        },
        .expand => |p| if (pageAt(s, p[0]) == .documents) {
            s.docs_expanded = p[1];
            s.docs_loaded = s.docs_loaded or p[1];
        },
        .display => |m| s.display = @fromBackingInt(@intCast(m)),
        .pane_event => s.pane_events += 1,
        .option => |p| s.options.set(p[0], p[1]),
    }
}

fn checkBox(s: *const State, ui: anytype, label: []const u8, comptime option: Option) zx.El {
    const L = struct {
        fn change(on: bool) Msg {
            return .{ .option = .{ option, on } };
        }
    };
    return zx.checkbox(ui, label, .{ .checked = s.options.get(option), .on_change = L.change });
}

fn options(s: *const State, ui: anytype) zx.El {
    return zx.row(ui, .{ .gap = 12, .items = .center, .wrap = .wrap }, .{
        zx.combo(ui, "Pane display mode", .{ .items = &mode_names, .sel = s.mode, .on_select = .mode }),
        zx.button(ui, "Forward", .{ .enabled = s.at + 1 < s.count, .on_invoke = .forward }),
        checkBox(s, ui, "Hide Settings", .hide_settings),
        zx.button(ui, "Select Settings", .{ .on_invoke = .pick_settings }),
        checkBox(s, ui, "Hide page header outside Minimal", .hide_header),
        checkBox(s, ui, "Hide pane toggle", .hide_toggle),
        checkBox(s, ui, "OpenPaneLength 240", .narrow_pane),
        checkBox(s, ui, "SelectionFollowsFocus", .follow_focus),
    });
}

fn paneHeader(ui: anytype) zx.El {
    return zx.navslot(ui, .{ .key = "pane-header", .slot = .header }, .{
        zx.row(ui, .{ .h = 48, .items = .center }, .{zx.text(ui, "Menu", .{ .fontsize = 14, .textwrap = false })}),
    });
}

fn displayName(mode: zx.NavDisplayMode) []const u8 {
    return switch (mode) {
        .minimal => "Minimal",
        .compact => "Compact",
        .expanded => "Expanded",
    };
}

fn body(s: *const State, ui: anytype) zx.El {
    const now = s.history[s.at];
    const status = ui.fmt("DisplayMode: {s} | Pane events: {d} | BackStack: {d} | ForwardStack: {d}", .{
        displayName(s.display), s.pane_events, s.at, s.count - s.at - 1,
    });
    return zx.frame(ui, .{
        .key = "frame",
        .grow = 1,
        .page_key = @as(i32, @backingInt(now.page)),
        .transition = now.transition,
        .is_back = s.went_back,
    }, .{
        zx.column(ui, .{ .key = @backingInt(now.page), .gap = 6, .padding = .{ 16, 12, 16, 12 } }, .{
            zx.text(ui, ui.fmt("Selected: {s}", .{now.page.label()}), .{ .fontsize = 14 }),
            zx.text(ui, status, .{ .fontsize = 12 }),
        }),
    });
}

fn preview(s: *const State, ui: anytype) zx.El {
    const mode = paneMode(s);
    const all = entries(s);
    const items = ui.alloc(zx.NavItem, all.len);
    @memcpy(items, all.items[0..all.len]);
    return zx.nav(ui, .{
        .h = 440,
        .items = items,
        .sel = indexOf(s, s.history[s.at].page),
        .display = mode,
        .pane_title = "Navigation",
        .settings_visible = !s.options.get(.hide_settings),
        .always_show_header = !s.options.get(.hide_header),
        .showtoggle = !s.options.get(.hide_toggle),
        .openlen = @as(?f32, if (s.options.get(.narrow_pane)) 240 else null),
        .followfocus = s.options.get(.follow_focus),
        .back_enabled = s.at > 0,
        .on_backrequested = .back,
        .on_select = .select,
        .on_expand = .expand,
        .on_opening = .pane_event,
        .on_opened = .pane_event,
        .on_closing = .pane_event,
        .on_closed = .pane_event,
        .on_displaychanged = .display,
    }, .{
        if (mode == .top) paneHeader(ui) else null,
        zx.navslot(ui, .{ .key = "pane-footer", .slot = .footer }, .{
            zx.text(ui, "Pane footer", .{ .fontsize = 12, .margin = .{ 12, 4, 12, 4 } }),
        }),
        zx.navslot(ui, .{ .key = "search", .slot = .search }, .{
            zx.suggest(ui, "Find a page", .{ .items = &suggestions, .icon = "Search" }),
        }),
        zx.navslot(ui, .{ .key = "page-header", .slot = .page_header }, .{
            zx.text(ui, "Page header", .{ .fontsize = 28, .fontweight = .semi_bold, .margin = .{ 16, 8, 16, 0 } }),
        }),
        zx.navslot(ui, .{ .key = "content-overlay", .slot = .content_overlay }, .{
            zx.text(ui, "Navigation preview", .{ .fontsize = 12, .margin = .{ 8, 6, 8, 6 } }),
        }),
        body(s, ui),
    });
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 16, .items = .stretch }, .{
        common.header(ui, "NavigationView", "Try the pane modes, Back, and the built-in Settings item."),
        options(s, ui),
        preview(s, ui),
    });
}
