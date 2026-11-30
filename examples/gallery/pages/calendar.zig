const zx = @import("zxent");
const common = @import("../common.zig");

fn ymd(y: i32, m: i32, d: i32) i32 {
    return y * 10000 + m * 100 + d;
}

pub const State = struct {
    date: i32 = 20261014,
    multi_count: i32 = 0,
};

pub const Msg = union(enum) {
    select: struct { i32, bool },
    multi: struct { i32, bool },
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .select => |p| {
            if (p[1]) {
                s.date = p[0];
            } else if (s.date == p[0]) {
                s.date = 0;
            }
        },
        .multi => |p| {
            s.multi_count += if (p[1]) 1 else -1;
            if (s.multi_count < 0) s.multi_count = 0;
        },
    }
}

fn dateText(ui: anytype, date: i32) []const u8 {
    if (date == 0) return "Nothing selected";
    const y: u32 = @intCast(@divTrunc(date, 10000));
    const m: u32 = @intCast(@mod(@divTrunc(date, 100), 100));
    const d: u32 = @intCast(@mod(date, 100));
    return ui.fmt("Selected: {d:0>4}-{d:0>2}-{d:0>2}", .{ y, m, d });
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const multi = ui.fmt("{d} date{s} selected", .{ s.multi_count, if (s.multi_count == 1) "" else "s" });
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "CalendarView", "A month grid that scrolls through MinDate..MaxDate. The header button zooms out to the year and decade views, the arrows page by month, year or decade, and Ctrl+Up / Ctrl+Down switch views from the keyboard."),
        common.example(ui, "A CalendarView with single selection (the default).", common.demo(ui, .{
            zx.calendar(ui, .{ .date = s.date, .mode = .single, .on_date = .select }),
        }, dateText(ui, s.date))),
        common.example(ui, "SelectionMode Multiple: each click toggles a date.", common.demo(ui, .{
            zx.calendar(ui, .{ .mode = .multiple, .on_date = .multi }),
        }, multi)),
        common.example(ui, "MinDate and MaxDate limit the range; the arrows disable at the ends.", common.demo(ui, .{
            zx.calendar(ui, .{ .date = ymd(2026, 4, 15), .mindate = ymd(2026, 3, 10), .maxdate = ymd(2026, 7, 20) }),
        }, null)),
        common.example(ui, "A disabled CalendarView.", common.demo(ui, .{
            zx.calendar(ui, .{ .enabled = false }),
        }, null)),
    });
}
