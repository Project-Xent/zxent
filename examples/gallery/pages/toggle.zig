const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {
    on: bool = false,
    working: bool = false,
};

pub const Msg = union(enum) {
    light: bool,
    work: bool,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .light => |v| s.on = v,
        .work => |v| s.working = v,
    }
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "ToggleSwitch", "Use a ToggleSwitch for binary on/off settings that take effect immediately."),
        common.example(ui, "A simple ToggleSwitch.", common.demo(ui, .{
            zx.toggleswitch(ui, .{ .checked = s.on, .on_change = .light }),
        }, if (s.on) "The lights are on." else "The lights are off.")),
        common.example(ui, "A ToggleSwitch with custom Header, OnContent, and OffContent.", common.demo(ui, .{
            zx.toggleswitch(ui, .{ .checked = s.working, .header = "Toggle work", .oncontent = "Working", .offcontent = "Do work", .on_change = .work }),
        }, if (s.working) "Working" else "Do work")),
    });
}
