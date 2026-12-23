const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {
    back: i32 = 0,
    pane: i32 = 0,
    slots: bool = false,
};

pub const Msg = union(enum) {
    back,
    pane,
    slots,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .back => s.back += 1,
        .pane => s.pane += 1,
        .slots => s.slots = !s.slots,
    }
}

fn slotsDemo(ui: anytype, visible: bool) zx.El {
    const left: ?zx.El = if (visible) zx.navslot(ui, .{ .key = "left-header", .titleslot = .left_header }, .{
        zx.text(ui, "Left header", .{ .fontsize = 12 }),
    }) else null;
    const content: ?zx.El = if (visible) zx.navslot(ui, .{ .key = "content", .titleslot = .content }, .{
        zx.button(ui, "Remove slots", .{ .on_invoke = .slots }),
    }) else null;
    const right: ?zx.El = if (visible) zx.navslot(ui, .{ .key = "right-header", .titleslot = .right_header }, .{
        zx.text(ui, "Right header", .{ .fontsize = 12 }),
    }) else null;
    return zx.titlebar(ui, "FluXent Gallery", .{ .subtitle = "Preview" }, .{ left, content, right });
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "TitleBar", "A window title-bar band: an app icon, title and subtitle, plus optional back and pane-toggle buttons. Opt into window integration to make the band drag the window."),
        common.example(ui, "Icon, title, subtitle, back and pane-toggle buttons.", zx.card(ui, .{ .gap = 0, .items = .stretch, .padding = .{ 0, 0, 0, 0 } }, .{
            zx.titlebar(ui, "FluXent Gallery", .{
                .subtitle = "Preview",
                .icon = "Home",
                .showback = true,
                .showtoggle = true,
                .on_invoke = .back,
                .on_toggle = @as(Msg, .pane),
            }, .{}),
        })),
        common.example(ui, "Content, left header, and right header", zx.column(ui, .{ .gap = 8, .items = .stretch }, .{
            zx.button(ui, "Toggle title bar slots", .{ .on_invoke = .slots }),
            slotsDemo(ui, s.slots),
        })),
        common.example(ui, "Button events.", common.card(ui, .{}, .{
            zx.text(ui, ui.fmt("Back clicks: {d}.  Pane-toggle clicks: {d}.", .{ s.back, s.pane }), .{ .fontsize = 13 }),
        })),
    });
}
