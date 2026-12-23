const std = @import("std");
const zx = @import("zxent");
const common = @import("../common.zig");

const choices = [_][]const u8{ "(nothing yet)", "Send email", "Open calendar", "Print", "File > New", "File > Open...", "File > Exit", "Edit > Undo", "Edit > Redo", "Help > About" };

pub const State = struct {
    choice: usize = 0,
    drop_choice: usize = 0,
    repeats: i32 = 0,
    wrap: bool = false,
    zoom: i32 = 0,
    flyout_open: bool = false,
    flyout_events: i32 = 0,
};

pub const Msg = union(enum) {
    menu: usize,
    drop: usize,
    repeat,
    wrap: bool,
    zoom: i32,
    flyout: bool,
    flyout_event,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .menu => |i| s.choice = i,
        .drop => |i| s.drop_choice = i,
        .repeat => s.repeats += 1,
        .wrap => |v| s.wrap = v,
        .zoom => |i| s.zoom = i,
        .flyout => |v| {
            s.flyout_open = v;
            if (v) s.flyout_events += 1;
        },
        .flyout_event => s.flyout_events += 1,
    }
}

fn item(ui: anytype, comptime i: usize, icon: []const u8, accel: []const u8) zx.El {
    const full = choices[i];
    const label = if (std.mem.indexOf(u8, full, " > ")) |at| full[at + 3 ..] else full;
    return zx.menuitem(ui, label, .{ .icon = icon, .accel = accel, .on_invoke = Msg{ .menu = i } }, .{});
}

fn entry(comptime i: usize, icon: []const u8) struct { label: []const u8, icon: []const u8, on_invoke: Msg } {
    return .{ .label = choices[i], .icon = icon, .on_invoke = Msg{ .drop = i } };
}

fn zoomItem(s: *const State, ui: anytype, comptime i: i32) zx.El {
    return zx.menuitem(ui, std.fmt.comptimePrint("{d}%", .{100 + i * 25}), .{
        .menukind = .radio,
        .groupname = "zoom",
        .checked = s.zoom == i,
        .on_invoke = Msg{ .zoom = i },
    }, .{});
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "Menus & links", "MenuBar and DropDownButton open flyout menus; RepeatButton fires while held; HyperlinkButton opens a URL."),
        common.example(ui, "A MenuBar with File / Edit / Help menus.", common.card(ui, .{ .gap = 12, .items = .stretch }, .{
            zx.menubar(ui, .{}, .{
                zx.menufly(ui, .{ .text = "File" }, .{ item(ui, 4, "", "Ctrl+N"), item(ui, 5, "", "Ctrl+O"), zx.menusep(ui), item(ui, 6, "", "") }),
                zx.menufly(ui, .{ .text = "Edit" }, .{ item(ui, 7, "Undo", "Ctrl+Z"), item(ui, 8, "Redo", "Ctrl+Y") }),
                zx.menufly(ui, .{ .text = "View" }, .{
                    zx.menuitem(ui, "Word Wrap", .{ .accel = "Alt+Z", .menukind = .toggle, .checked = s.wrap, .on_invoke = Msg{ .wrap = !s.wrap } }, .{}),
                    zx.menusep(ui),
                    zoomItem(s, ui, 0),
                    zoomItem(s, ui, 1),
                    zoomItem(s, ui, 2),
                }),
                zx.menufly(ui, .{ .text = "Help" }, .{item(ui, 9, "", "")}),
            }),
            zx.text(ui, ui.fmt("Last choice: {s} | Wrap: {s} | Zoom: {d}%", .{ choices[s.choice], if (s.wrap) "On" else "Off", @as(u32, @intCast(100 + s.zoom * 25)) }), .{ .fontsize = 13 }),
        })),
        common.example(ui, "A DropDownButton with a menu.", common.demo(ui, .{
            zx.dropdown(ui, "Actions", .{ .menu = .{
                entry(1, "Mail"),
                entry(2, "Forward"),
                zx.sep,
                entry(3, "Print"),
            } }),
        }, ui.fmt("Last choice: {s}", .{choices[s.drop_choice]}))),
        common.example(ui, "A custom Flyout with LightDismissOverlayMode and lifecycle events.", common.demo(ui, .{
            zx.button(ui, "Open Flyout", .{ .popup = zx.flyout(ui, .{
                .open = s.flyout_open,
                .placement = .right,
                .overlaymode = .on,
                .on_opening = .flyout_event,
                .on_opened = Msg{ .flyout = true },
                .on_closing = .flyout_event,
                .on_closed = Msg{ .flyout = false },
            }, .{
                zx.text(ui, "Arbitrary controls inside a Flyout.", .{ .fontsize = 13 }),
                zx.button(ui, "Dismiss", .{ .on_invoke = Msg{ .flyout = false } }),
            }) }),
        }, ui.fmt("Flyout open: {s} | Events: {d}", .{ if (s.flyout_open) "yes" else "no", s.flyout_events }))),
        common.example(ui, "A RepeatButton keeps firing while pressed.", common.demo(ui, .{
            zx.row(ui, .{ .gap = 8, .items = .center }, .{
                zx.repeat(ui, "Click and hold", .{ .on_invoke = .repeat }),
                zx.repeat(ui, "Slow repeat", .{ .delay = 800, .interval = 300, .on_invoke = .repeat }),
            }),
        }, ui.fmt("Fired {d} time{s}", .{ s.repeats, if (s.repeats == 1) "" else "s" }))),
        common.example(ui, "A HyperlinkButton opens the project page.", common.card(ui, .{}, .{
            zx.link(ui, "FluXent on GitHub", .{ .url = "https://github.com/Project-Xent" }),
        })),
    });
}
