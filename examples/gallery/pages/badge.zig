const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {
    value: i32 = 5,
};

pub const Msg = union(enum) {
    delta: i32,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .delta => |d| s.value = @max(0, s.value + d),
    }
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "InfoBadge", "InfoBadges are non-intrusive notification indicators: dot, number, or icon."),
        common.example(ui, "Dot, numeric, and icon badges sharing one counter.", common.demo(ui, .{
            zx.row(ui, .{ .gap = 24, .items = .center, .wrap = .wrap }, .{
                zx.badge(ui, .{}),
                zx.badge(ui, .{ .badgemode = .number, .value = s.value }),
                zx.badge(ui, .{ .badgemode = .icon, .icon = "Mail" }),
                zx.iconbutton(ui, .{ .icon = "Add", .on_invoke = Msg{ .delta = 1 }, .a11y = .{ .name = "Add" } }),
                zx.iconbutton(ui, .{ .icon = "Minus", .on_invoke = Msg{ .delta = -1 }, .a11y = .{ .name = "Minus" } }),
            }),
        }, ui.fmt("Badge value: {d}", .{s.value}))),
    });
}
