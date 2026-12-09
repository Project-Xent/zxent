const std = @import("std");
const zx = @import("zxent");
const common = @import("../common.zig");
const backdrop = @import("../backdrop.zig");

const names = [_][]const u8{ "None", "Mica", "Mica Alt", "Acrylic" };
const dwm = [_][]const u8{ "DWMSBT_NONE", "DWMSBT_MAINWINDOW", "DWMSBT_TABBEDWINDOW", "DWMSBT_TRANSIENTWINDOW" };
const what = [_][]const u8{
    "No material: the window paints solid_background and is fully opaque.",
    "Mica: the desktop wallpaper is blurred behind the window.",
    "Mica Alt (Tabbed): Mica with a stronger tint, for tabbed shells.",
    "Acrylic: a live blur of whatever sits behind the window.",
};

pub const State = struct {
    current: i32 = backdrop.default,
};

pub const Msg = union(enum) {
    pick: i32,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .pick => |i| if (i >= 0 and i < names.len) {
            s.current = i;
            backdrop.apply(i);
        },
    }
}

fn choice(s: *const State, ui: anytype, comptime i: i32) zx.El {
    return zx.button(ui, names[i], .{
        .style = if (s.current == i) zx.ButtonStyle.accent else zx.ButtonStyle.standard,
        .on_invoke = Msg{ .pick = i },
    });
}

fn patch(ui: anytype, comptime card: bool, caption: []const u8, note: []const u8) zx.El {
    const opts = .{ .grow = 1, .gap = 6, .padding = .{ 16, 14, 16, 14 } };
    const body = .{
        zx.text(ui, caption, .{ .fontsize = 14, .fontweight = .semi_bold }),
        zx.text(ui, note, .{ .fontsize = 12 }),
    };
    return if (card) zx.card(ui, opts, body) else zx.column(ui, opts, body);
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const cur: usize = @intCast(std.math.clamp(s.current, 0, 3));
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "Materials", "System backdrops (Mica, Mica Alt, Acrylic) applied to the real window. These are DWM materials: FluXent asks for one, then keeps the client area transparent wherever nothing is painted."),
        common.example(ui, "Backdrop", zx.row(ui, .{ .gap = 8, .items = .center, .wrap = .wrap }, .{
            choice(s, ui, 0), choice(s, ui, 1), choice(s, ui, 2), choice(s, ui, 3),
        })),
        zx.column(ui, .{ .gap = 4 }, .{
            zx.text(ui, ui.fmt("Active: {s}  ({s})", .{ names[cur], dwm[cur] }), .{ .fontsize = 13, .fontweight = .semi_bold }),
            zx.text(ui, what[cur], .{ .fontsize = 12 }),
        }),
        common.example(ui, "See-through vs painted", zx.row(ui, .{ .gap = 12, .items = .stretch, .fill = true }, .{
            patch(ui, false, "Bare page", "Nothing paints here - the backdrop is the background."),
            patch(ui, true, "Card", "Cards paint card_bg_default, which hides the material."),
        })),
        zx.text(ui, "The backdrop belongs to the window, not to elements inside it: anything that paints an opaque background covers it. Requires Windows 11 22H2 (build 22621) or newer; below that FluXent clamps the backdrop to None. Your choice is written to fluxent-gallery.ini under LOCALAPPDATA and restored on the next run.", .{ .fontsize = 12 }),
    });
}
