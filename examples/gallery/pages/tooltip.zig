const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {
    events: i32 = 0,
};

pub const Msg = union(enum) { tip };

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .tip => s.events += 1,
    }
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "ToolTip", "Give any element a `tip`; it shows after a short hover."),
        common.example(ui, "A Button with a ToolTip.", common.card(ui, .{}, .{
            zx.row(ui, .{ .gap = 8, .items = .center, .wrap = .wrap }, .{
                zx.button(ui, "Hover me", .{ .tip = "A simple ToolTip on a Button" }),
                zx.iconbutton(ui, .{ .icon = "Save", .tip = "Icon-only buttons especially need one", .a11y = .{ .name = "Save" } }),
            }),
        })),
        common.example(ui, "ToolTip with custom Placement, Offset, TargetID, and Opened/Closed events.", common.demo(ui, .{
            zx.row(ui, .{ .gap = 12, .items = .center }, .{
                zx.button(ui, "Hover (points to target)", .{ .popup = zx.tooltip(ui, .{
                    .text = "Below the pointer, or below [Anchor] on keyboard focus",
                    .placement = .bottom,
                    .offsetx = 12,
                    .offsety = 6,
                    .targetid = "tip-anchor",
                    .on_opened = .tip,
                    .on_closed = .tip,
                }, .{}) }),
                zx.text(ui, "[Anchor]", .{ .fontweight = .semi_bold, .a11y = .{ .id = "tip-anchor" } }),
            }),
        }, ui.fmt("Opened/Closed events: {d}", .{s.events}))),
    });
}
