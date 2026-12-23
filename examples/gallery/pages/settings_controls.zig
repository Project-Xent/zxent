const zx = @import("zxent");
const common = @import("../common.zig");

const themes = [_][]const u8{ "Light", "Dark", "Use system setting" };
const narrow_widths = [_]f32{ 560, 420, 260 };

pub const State = struct {
    on: [5]bool = @splat(true),
    theme: i32 = 2,
    clicks: [4]i32 = @splat(0),
    expanded: bool = true,
    checked: bool = false,
};

pub const Msg = union(enum) {
    toggle: struct { usize, bool },
    theme: i32,
    click: usize,
    expand: bool,
    check: bool,
    reset,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .toggle => |p| s.on[p[0]] = p[1],
        .theme => |i| s.theme = i,
        .click => |slot| s.clicks[slot] += 1,
        .expand => |v| s.expanded = v,
        .check => |v| s.checked = v,
        .reset => {
            s.clicks[2] = 0;
            s.clicks[3] = 0;
            s.checked = false;
        },
    }
}

fn section(ui: anytype, title: []const u8) zx.El {
    return zx.text(ui, title, .{ .fontsize = 14, .fontweight = .semi_bold, .margin = .{ 1, 30, 0, 6 } });
}

fn toggle(ui: anytype, s: *const State, comptime slot: usize) zx.El {
    const L = struct {
        fn change(on: bool) Msg {
            return .{ .toggle = .{ slot, on } };
        }
    };
    return zx.toggleswitch(ui, .{ .checked = s.on[slot], .on_change = L.change });
}

fn clicked(ui: anytype, s: *const State, slot: usize) []const u8 {
    return ui.fmt("Clicked {d} times.", .{s.clicks[slot]});
}

fn expander(ui: anytype, s: *const State) zx.El {
    return zx.settingsexpander(ui, "SettingsExpander", .{
        .icon = "\u{e91b}",
        .description = "The header keeps its own control; the items are revealed below it.",
        .expanded = s.expanded,
        .on_toggle = .expand,
    }, .{
        zx.navslot(ui, .{ .key = "content", .settingsslot = .header_content }, .{
            zx.button(ui, "Reset", .{ .style = .accent, .on_invoke = .reset }),
        }),
        zx.settingscard(ui, "A basic SettingsCard within a SettingsExpander", .{ .description = clicked(ui, s, 2) }, .{
            zx.button(ui, "Button", .{ .on_invoke = Msg{ .click = 2 } }),
        }),
        zx.settingscard(ui, "Item can be clicked too", .{
            .description = ui.fmt("The whole row is one button. {s}", .{clicked(ui, s, 3)}),
            .clickable = true,
            .on_invoke = Msg{ .click = 3 },
        }, .{}),
        zx.settingscard(ui, "", .{ .@"align" = .left }, .{
            zx.checkbox(ui, "Left-aligned content", .{ .checked = s.checked, .on_change = .check }),
        }),
    });
}

fn narrow(ui: anytype, s: *const State, comptime i: usize) zx.El {
    return zx.settingscard(ui, ui.fmt("{d:.0} px wide", .{narrow_widths[i]}), .{
        .icon = "\u{e701}",
        .w = narrow_widths[i],
        .description = "Below 476 the content wraps; below 286 the icon hides.",
    }, .{toggle(ui, s, 2 + i)});
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 4, .items = .stretch }, .{
        common.header(ui, "SettingsCard & SettingsExpander", "Rows for a settings page, with a header and a control."),
        section(ui, "Cards"),
        zx.settingscard(ui, "Toggle card", .{ .icon = "\u{e716}", .description = "A card that hosts a ToggleSwitch." }, .{toggle(ui, s, 0)}),
        zx.settingscard(ui, "App theme", .{ .icon = "\u{e799}", .description = "A card that hosts a ComboBox." }, .{
            zx.combo(ui, "", .{ .items = &themes, .sel = s.theme, .on_select = .theme }),
        }),
        zx.settingscard(ui, "Clickable card", .{
            .icon = "\u{e768}",
            .description = clicked(ui, s, 0),
            .clickable = true,
            .on_invoke = Msg{ .click = 0 },
        }, .{}),
        zx.settingscard(ui, "Clickable card without the action icon", .{
            .icon = "\u{e72e}",
            .description = clicked(ui, s, 1),
            .clickable = true,
            .actionvisible = false,
            .on_invoke = Msg{ .click = 1 },
        }, .{}),
        zx.settingscard(ui, "Disabled card", .{
            .icon = "\u{e701}",
            .description = "Its content is disabled with it.",
            .enabled = false,
        }, .{toggle(ui, s, 1)}),
        section(ui, "Expander"),
        expander(ui, s),
        section(ui, "Narrow widths"),
        narrow(ui, s, 0),
        narrow(ui, s, 1),
        narrow(ui, s, 2),
    });
}
