const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {
    t12: i32 = 14 * 60 + 30,
    t24: i32 = 9 * 60,
};

pub const Msg = union(enum) {
    pick12: i32,
    pick24: i32,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .pick12 => |t| s.t12 = t,
        .pick24 => |t| s.t24 = t,
    }
}

fn timeText(ui: anytype, minutes: i32) []const u8 {
    const h: u32 = @intCast(@divTrunc(minutes, 60));
    const m: u32 = @intCast(@mod(minutes, 60));
    return ui.fmt("Picked: {d:0>2}:{d:0>2}", .{ h, m });
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "TimePicker", "Like the DatePicker, a button over a flyout of looping selectors. The clock follows the system unless the control says 12 or 24 hours, and the minutes step by the minute increment."),
        common.example(ui, "A 12-hour TimePicker.", common.demo(ui, .{
            zx.timepicker(ui, .{ .header = "Alarm", .time = s.t12, .clock = .h12, .on_value = .pick12 }),
        }, timeText(ui, s.t12))),
        common.example(ui, "A 24-hour clock with a 15 minute increment.", common.demo(ui, .{
            zx.timepicker(ui, .{ .header = "Departure", .time = s.t24, .clock = .h24, .step = 15, .on_value = .pick24 }),
        }, timeText(ui, s.t24))),
        common.example(ui, "With no time each column shows its name.", common.demo(ui, .{
            zx.timepicker(ui, .{ .header = "Reminder" }),
        }, null)),
        common.example(ui, "A disabled TimePicker.", common.demo(ui, .{
            zx.timepicker(ui, .{ .header = "Disabled", .time = 8 * 60, .enabled = false }),
        }, null)),
    });
}
