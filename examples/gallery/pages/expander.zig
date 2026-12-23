const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {
    expanded: bool = false,
    checked: bool = false,
    expanded_up: bool = false,
    expanding: i32 = 0,
    collapsed: i32 = 0,
};

pub const Msg = union(enum) {
    expand: bool,
    check: bool,
    expand_up: bool,
    expanding,
    collapsed,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .expand => |b| s.expanded = b,
        .check => |b| s.checked = b,
        .expand_up => |b| s.expanded_up = b,
        .expanding => s.expanding += 1,
        .collapsed => s.collapsed += 1,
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
            zx.checkbox(ui, "A checkbox inside the Expander", .{ .checked = s.checked, .on_change = .check }),
        })),
        common.example(ui, "ExpandDirectionUp with separate Expanding / Collapsed events.", common.demo(ui, .{
            zx.expander(ui, "Expands upward above the header", .{
                .expanded = s.expanded_up,
                .direction = .up,
                .on_toggle = .expand_up,
                .on_expanding = .expanding,
                .on_collapsed = .collapsed,
            }, .{zx.text(ui, "Upward content panel above the header.", .{})}),
        }, ui.fmt("Expanding: {d} | Collapsed: {d}", .{ s.expanding, s.collapsed }))),
    });
}
