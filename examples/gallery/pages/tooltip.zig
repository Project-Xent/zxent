const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {};

pub const Msg = union(enum) { none };

pub fn update(_: *State, _: Msg) void {}

pub fn view(_: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "ToolTip", "Give any element a `tip`; it shows after a short hover."),
        common.example(ui, "A Button with a ToolTip.", common.card(ui, .{}, .{
            zx.row(ui, .{ .gap = 8, .items = .center, .wrap = .wrap }, .{
                zx.button(ui, "Hover me", .{ .tip = "A simple ToolTip on a Button" }),
                zx.iconbutton(ui, .{ .icon = "Save", .tip = "Icon-only buttons especially need one", .a11y = .{ .name = "Save" } }),
            }),
        })),
    });
}
