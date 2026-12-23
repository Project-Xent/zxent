const std = @import("std");
const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {
    quantity: f64 = 1,
};

pub const Msg = union(enum) {
    quantity: f64,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .quantity => |v| s.quantity = v,
    }
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "NumberBox", "Use a NumberBox for numeric input with spin buttons, wheel, and keyboard support."),
        common.example(ui, "A NumberBox that evaluates expressions.", common.demo(ui, .{
            zx.number(ui, .{ .header = "Enter an expression:", .value = std.math.nan(f64), .placeholder = "1 + 2^2", .expression = true }),
        }, null)),
        common.example(ui, "A NumberBox with spin buttons (0–100).", common.demo(ui, .{
            zx.number(ui, .{ .header = "Enter an integer:", .min = 0, .max = 100, .step = 1, .value = s.quantity, .spin = .@"inline", .on_change = .quantity }),
        }, ui.fmt("Quantity: {d:.0}", .{s.quantity}))),
        common.example(ui, "A NumberBox with compact spin buttons.", common.demo(ui, .{
            zx.number(ui, .{
                .header = "Enter an integer:",
                .description = "The spin buttons appear while the box has focus.",
                .value = std.math.nan(f64),
                .step = 1,
                .largestep = 10,
                .spin = .compact,
            }),
        }, null)),
    });
}
