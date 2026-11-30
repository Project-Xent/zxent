const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {
    two: bool = false,
    three: i32 = zx.c.XTK_CHECK_INDETERMINATE,
    enabled: bool = false,
};

pub const Msg = union(enum) {
    two: bool,
    three: i32,
    enabled: bool,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .two => |v| s.two = v,
        .three => |v| s.three = v,
        .enabled => |v| s.enabled = v,
    }
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const three = if (s.three == zx.c.XTK_CHECK_CHECKED) "Checked" else if (s.three == zx.c.XTK_CHECK_INDETERMINATE) "Indeterminate" else "Unchecked";
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "CheckBox", "CheckBox controls let the user select a combination of binary options."),
        common.example(ui, "A 2-state CheckBox.", common.demo(ui, .{
            zx.checkbox(ui, "Two-state CheckBox", .{ .checked = s.two, .on_change = .two }),
        }, if (s.two) "Checked" else "Unchecked")),
        common.example(ui, "A 3-state CheckBox: a click cycles unchecked, checked, indeterminate.", common.demo(ui, .{
            zx.checkbox(ui, "Three-state CheckBox", .{
                .checked = s.three == zx.c.XTK_CHECK_CHECKED,
                .indeterminate = s.three == zx.c.XTK_CHECK_INDETERMINATE,
                .threestate = true,
                .on_state = .three,
            }),
        }, three)),
        common.example(ui, "CheckBoxes can be disabled.", common.card(ui, .{}, .{
            zx.checkbox(ui, "Enabled option", .{ .checked = s.enabled, .on_change = .enabled }),
            zx.checkbox(ui, "Disabled option", .{ .enabled = false }),
            zx.checkbox(ui, "Disabled and checked", .{ .checked = true, .enabled = false }),
        })),
    });
}
