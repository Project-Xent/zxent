const zx = @import("zxent");
const common = @import("../common.zig");
const assets = @import("../assets.zig");

pub const State = struct {
    badge: i32 = 0,
    group: bool = false,
};

pub const Msg = union(enum) {
    badge: i32,
    group: bool,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .badge => |delta| {
            s.badge += delta;
            if (s.badge < 0) s.badge = 0;
        },
        .group => |b| s.group = b,
    }
}

fn labeled(ui: anytype, caption: []const u8, opts: anytype) zx.El {
    return zx.column(ui, .{ .gap = 8, .items = .center }, .{
        zx.avatar(ui, opts),
        zx.text(ui, caption, .{ .fontsize = 12 }),
    });
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "PersonPicture", "A circular avatar that shows a profile photo, initials derived from a display name, or a placeholder glyph — with an optional badge."),
        common.example(ui, "Content modes.", zx.row(ui, .{ .gap = 24, .items = .start, .wrap = .wrap }, .{
            labeled(ui, "Display name", .{ .text = "John Smith" }),
            labeled(ui, "Initials", .{ .initials = "AB" }),
            labeled(ui, "Placeholder", .{}),
            labeled(ui, "Group", .{ .group = true }),
        })),
        common.example(ui, "Badges.", zx.row(ui, .{ .gap = 24, .items = .start, .wrap = .wrap }, .{
            labeled(ui, "Number", .{ .text = "Ada Lovelace", .badgevalue = 4, .badgetext = "messages" }),
            labeled(ui, "Overflow", .{ .text = "Grace Hopper", .badgevalue = 128 }),
            labeled(ui, "Glyph", .{ .text = "Alan Turing", .badgeglyph = "Mail" }),
            labeled(ui, "Image", .{ .text = "Katherine Johnson", .badgeimage = assets.wallpaper(), .badgetext = "landscape photo" }),
        })),
        common.example(ui, "Live badge + group toggle.", common.card(ui, .{ .gap = 16, .items = .center }, .{
            zx.avatar(ui, .{ .w = 96, .h = 96, .text = "Fluxent User", .badgevalue = s.badge, .group = s.group }),
            zx.row(ui, .{ .gap = 12, .items = .center, .wrap = .wrap }, .{
                zx.button(ui, "Badge -", .{ .on_invoke = Msg{ .badge = -1 } }),
                zx.text(ui, ui.fmt("Badge: {d}", .{s.badge}), .{ .fontsize = 13 }),
                zx.button(ui, "Badge +", .{ .on_invoke = Msg{ .badge = 1 } }),
            }),
            zx.checkbox(ui, "Group mode", .{ .checked = s.group, .on_change = .group }),
        })),
    });
}
