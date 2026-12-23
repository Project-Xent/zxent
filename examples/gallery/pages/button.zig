const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {
    clicks: i32 = 0,
    presses: i32 = 0,
    hovers: i32 = 0,
    disabled: bool = false,
};

pub const Msg = union(enum) {
    click,
    press,
    hover,
    disable: bool,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .click => s.clicks += 1,
        .press => s.presses += 1,
        .hover => s.hovers += 1,
        .disable => |v| s.disabled = v,
    }
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "Button", "The Button control provides a Click event to respond to user input. It posts a message; nothing calls back into your code."),
        common.example(ui, "A simple Button with text content.", common.demo(ui, .{
            zx.button(ui, "Standard button", .{ .on_invoke = .click, .enabled = !s.disabled }),
            zx.checkbox(ui, "Disable button", .{ .checked = s.disabled, .on_change = .disable }),
        }, ui.fmt("Clicked {d} time{s}", .{ s.clicks, if (s.clicks == 1) "" else "s" }))),
        common.example(ui, "Built-in styles applied to Button.", common.card(ui, .{}, .{
            zx.row(ui, .{ .gap = 8, .items = .center, .wrap = .wrap }, .{
                zx.button(ui, "Accent style button", .{ .style = .accent }),
                zx.button(ui, "Standard style button", .{}),
                zx.button(ui, "Subtle style button", .{ .style = .subtle }),
                zx.button(ui, "Text style button", .{ .style = .text }),
            }),
        })),
        common.example(ui, "A Button with graphical content.", common.card(ui, .{}, .{
            zx.row(ui, .{ .gap = 8, .items = .center, .wrap = .wrap }, .{
                zx.button(ui, "Save", .{ .icon = "Save" }),
                zx.button(ui, "Share", .{ .icon = "Share" }),
                zx.iconbutton(ui, .{ .icon = "Mail", .a11y = .{ .name = "Mail" } }),
            }),
        })),
        common.example(ui, "ClickMode Press / Hover.", common.demo(ui, .{
            zx.button(ui, "Press mode", .{ .clickmode = .press, .on_invoke = .press }),
            zx.button(ui, "Hover mode", .{ .clickmode = .hover, .on_invoke = .hover }),
        }, ui.fmt("Press: {d} | Hover: {d}", .{ s.presses, s.hovers }))),
    });
}
