const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {
    expanded: bool = false,
    checked: bool = false,
};

pub const Msg = union(enum) {
    expand: bool,
    check: bool,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .expand => |b| s.expanded = b,
        .check => |b| s.checked = b,
    }
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "Expander", "An Expander shows a header and reveals a content region when toggled."),
        common.example(ui, "An Expander with interactive content.", zx.expander(ui, "This Expander is bound to the model", .{
            .expanded = s.expanded,
            .on_toggle = .expand,
        }, .{
            zx.text(ui, "Anything can live in here — it is a normal container.", .{}),
            zx.checkbox(ui, "Even this checkbox from the CheckBox page", .{ .checked = s.checked, .on_change = .check }),
        })),
    });
}
