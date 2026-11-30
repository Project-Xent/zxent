const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {
    open: bool = false,
    actions: i32 = 0,
    reason: i32 = -1,
};

pub const Msg = union(enum) {
    toggle,
    action,
    close: i32,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .toggle => s.open = !s.open,
        .action => s.actions += 1,
        .close => |r| {
            s.open = false;
            s.reason = r;
        },
    }
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "TeachingTip", "A lightweight teaching surface with subtitle, action, and close affordances."),
        common.example(ui, "Untargeted tip toggled from the model.", common.demo(ui, .{
            zx.button(ui, if (s.open) "Hide tip" else "Show tip", .{ .on_invoke = .toggle }),
        }, if (s.open) "Tip is open." else "Tip is closed.")),
        zx.teachtip(ui, "Welcome to FluXent", .{
            .open = s.open,
            .subtitle = "Explore the WinUI 3 control gallery.",
            .icon = "Lightbulb",
            .action = "Got it",
            .actionaccent = true,
            .untargeted = true,
            .on_invoke = .action,
            .on_close = .close,
        }, .{}),
        common.example(ui, "Tip events.", common.card(ui, .{}, .{
            zx.text(ui, ui.fmt("Action clicks: {d}. Last close reason: {d}.", .{ s.actions, s.reason }), .{ .fontsize = 13 }),
        })),
    });
}
