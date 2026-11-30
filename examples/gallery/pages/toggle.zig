const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {
    on: bool = false,
};

pub const Msg = union(enum) {
    light: bool,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .light => |v| s.on = v,
    }
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "ToggleSwitch", "Use a ToggleSwitch for binary on/off settings that take effect immediately."),
        common.example(ui, "A simple ToggleSwitch.", common.demo(ui, .{
            zx.row(ui, .{ .gap = 12, .items = .center }, .{
                zx.toggleswitch(ui, .{ .checked = s.on, .on_change = .light }),
                zx.text(ui, if (s.on) "On" else "Off", .{}),
            }),
        }, if (s.on) "The lights are on." else "The lights are off.")),
    });
}
