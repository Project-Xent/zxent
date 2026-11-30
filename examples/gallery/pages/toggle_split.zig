const zx = @import("zxent");
const common = @import("../common.zig");

const Align = enum { primary, left, center, right };

pub const State = struct {
    checked: bool = false,
    last: Align = .primary,
};

pub const Msg = union(enum) {
    toggle: bool,
    click,
    menu: Align,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .toggle => |v| s.checked = v,
        .click => s.last = .primary,
        .menu => |a| s.last = a,
    }
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const last = switch (s.last) {
        .primary => "(primary click)",
        .left => "Align left",
        .center => "Align center",
        .right => "Align right",
    };
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "ToggleSplitButton", "The left zone toggles checked state; the chevron opens a menu of secondary actions."),
        common.example(ui, "Toggle + menu split button.", common.demo(ui, .{
            zx.togglesplit(ui, "Bold", .{ .icon = "Bold", .checked = s.checked, .on_change = .toggle, .on_invoke = .click, .menu = .{
                .{ .label = "Align left", .on_invoke = Msg{ .menu = .left } },
                .{ .label = "Align center", .on_invoke = Msg{ .menu = .center } },
                .{ .label = "Align right", .on_invoke = Msg{ .menu = .right } },
            } }),
        }, ui.fmt("{s} — {s}", .{ if (s.checked) "On" else "Off", last }))),
    });
}
