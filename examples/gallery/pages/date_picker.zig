const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {
    date: i32 = 20261012,
};

pub const Msg = union(enum) {
    pick: i32,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .pick => |d| s.date = d,
    }
}

fn dateText(ui: anytype, date: i32) []const u8 {
    if (date == 0) return "(no date)";
    const y: u32 = @intCast(@divTrunc(date, 10000));
    const m: u32 = @intCast(@mod(@divTrunc(date, 100), 100));
    const d: u32 = @intCast(@mod(date, 100));
    return ui.fmt("Picked: {d:0>4}-{d:0>2}-{d:0>2}", .{ y, m, d });
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "DatePicker", "A button that shows the date in the system locale's order. It opens a flyout of looping selectors, and the date is only committed when the check button (or Enter) accepts it."),
        common.example(ui, "A DatePicker with a header. Escape or a click outside dismisses it unchanged.", common.demo(ui, .{
            zx.datepicker(ui, .{ .header = "Pick a date", .date = s.date, .on_value = .pick }),
        }, dateText(ui, s.date))),
        common.example(ui, "With no date each column shows its name.", common.demo(ui, .{
            zx.datepicker(ui, .{ .header = "Birthday" }),
        }, null)),
        common.example(ui, "Years are limited to a range with MinYear and MaxYear.", common.demo(ui, .{
            zx.datepicker(ui, .{ .header = "2024 to 2030", .date = 20270615, .minyear = 2024, .maxyear = 2030 }),
        }, null)),
        common.example(ui, "A disabled DatePicker.", common.demo(ui, .{
            zx.datepicker(ui, .{ .header = "Disabled", .date = s.date, .enabled = false }),
        }, null)),
    });
}
