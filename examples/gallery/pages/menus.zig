const std = @import("std");
const zx = @import("zxent");
const common = @import("../common.zig");

const choices = [_][]const u8{ "(nothing yet)", "Send email", "Open calendar", "Print", "File > New", "File > Open...", "File > Exit", "Edit > Undo", "Edit > Redo", "Help > About" };

pub const State = struct {
    choice: usize = 0,
    repeats: i32 = 0,
};

pub const Msg = union(enum) {
    menu: usize,
    repeat,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .menu => |i| s.choice = i,
        .repeat => s.repeats += 1,
    }
}

fn item(ui: anytype, comptime i: usize, icon: []const u8) zx.El {
    const full = choices[i];
    const label = if (std.mem.indexOf(u8, full, " > ")) |at| full[at + 3 ..] else full;
    return zx.menuitem(ui, label, .{ .icon = icon, .on_invoke = Msg{ .menu = i } }, .{});
}

fn entry(comptime i: usize, icon: []const u8) struct { label: []const u8, icon: []const u8, on_invoke: Msg } {
    return .{ .label = choices[i], .icon = icon, .on_invoke = Msg{ .menu = i } };
}

fn separator(ui: anytype) zx.El {
    return zx.menuitem(ui, "", .{}, .{});
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "Menus & links", "MenuBar and DropDownButton open flyout menus; RepeatButton fires while held; HyperlinkButton opens a URL."),
        common.example(ui, "A MenuBar with File / Edit / Help menus.", common.card(ui, .{ .items = .stretch }, .{
            zx.menubar(ui, .{}, .{
                zx.menufly(ui, .{ .text = "File" }, .{ item(ui, 4, ""), item(ui, 5, ""), separator(ui), item(ui, 6, "") }),
                zx.menufly(ui, .{ .text = "Edit" }, .{ item(ui, 7, "Undo"), item(ui, 8, "Redo") }),
                zx.menufly(ui, .{ .text = "Help" }, .{item(ui, 9, "")}),
            }),
        })),
        common.example(ui, "A DropDownButton with a menu.", common.demo(ui, .{
            zx.dropdown(ui, "Actions", .{ .menu = .{
                entry(1, "Mail"),
                entry(2, "Forward"),
                zx.sep,
                entry(3, "Print"),
            } }),
        }, ui.fmt("Last choice: {s}", .{choices[s.choice]}))),
        common.example(ui, "A RepeatButton keeps firing while pressed.", common.demo(ui, .{
            zx.repeat(ui, "Click and hold", .{ .on_invoke = .repeat }),
        }, ui.fmt("Fired {d} time{s}", .{ s.repeats, if (s.repeats == 1) "" else "s" }))),
        common.example(ui, "A HyperlinkButton opens the project page.", common.card(ui, .{}, .{
            zx.link(ui, "FluXent on GitHub", .{ .url = "https://github.com/Project-Xent" }),
        })),
    });
}
