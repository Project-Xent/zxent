const std = @import("std");
const zx = @import("zxent");
const common = @import("../common.zig");

const max_dates = 64;

const Dates = struct {
    items: [max_dates]i32 = @splat(0),
    len: usize = 0,

    fn slice(self: *const Dates) []const i32 {
        return self.items[0..self.len];
    }

    fn add(self: *Dates, date: i32) void {
        if (self.len == max_dates) return;
        self.items[self.len] = date;
        self.len += 1;
    }

    fn remove(self: *Dates, date: i32) void {
        const at = std.mem.indexOfScalar(i32, self.slice(), date) orelse return;
        std.mem.copyForwards(i32, self.items[at .. self.len - 1], self.items[at + 1 .. self.len]);
        self.len -= 1;
    }
};

const blackout = [_]i32{ 20260412, 20260418 };

const densities = [_]zx.Density{
    .{ .date = 20260415, .colors = &.{ 0x3b82f6ff, 0x10b981ff, 0xf59e0bff } },
    .{ .date = 20260420, .colors = &.{ 0xef4444ff, 0x8b5cf6ff } },
};

pub const State = struct {
    date: i32 = 20261014,
    multi: Dates = .{},
    display: zx.CalendarDisplayMode = .month,
    loaded_first: i32 = 0,
    loaded_last: i32 = 0,
    loaded_off: Dates = .{},
};

pub const Msg = union(enum) {
    select: struct { i32, bool },
    multi: struct { i32, bool },
    preset,
    clear,
    display: i32,
    range: struct { i32, i32 },
};

fn blackoutFor(first: i32, last: i32) Dates {
    var out: Dates = .{};
    var month = @divTrunc(first, 100);
    while (month <= @divTrunc(last, 100)) : (month += if (@mod(month, 100) == 12) 89 else 1) {
        for ([_]i32{ 5, 15, 25 }) |day| out.add(month * 100 + day);
    }
    return out;
}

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
            s.multi.remove(p[0]);
            if (p[1]) s.multi.add(p[0]);
        },
        .preset => {
            s.multi = .{};
            for ([_]i32{ 20260410, 20260415, 20260422 }) |date| s.multi.add(date);
        },
        .clear => s.multi = .{},
        .display => |m| s.display = @fromBackingInt(@intCast(m)),
        .range => |r| {
            s.loaded_first = r[0];
            s.loaded_last = r[1];
            s.loaded_off = blackoutFor(r[0], r[1]);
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

fn displayButton(ui: anytype, label: []const u8, mode: zx.CalendarDisplayMode) zx.El {
    return zx.button(ui, label, .{ .on_invoke = Msg{ .display = @intCast(@backingInt(mode)) } });
}

fn modeName(mode: zx.CalendarDisplayMode) []const u8 {
    return switch (mode) {
        .month => "Month",
        .year => "Year",
        .decade => "Decade",
    };
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const multi = ui.fmt("{d} date{s} selected", .{ s.multi.len, if (s.multi.len == 1) "" else "s" });
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "CalendarView", "A month grid that scrolls through MinDate..MaxDate. The header button zooms out to the year and decade views, the arrows page by month, year or decade, and Ctrl+Up / Ctrl+Down switch views from the keyboard."),
        common.example(ui, "A CalendarView with single selection (the default).", common.demo(ui, .{
            zx.calendar(ui, .{ .date = s.date, .mode = .single, .on_date = .select }),
        }, dateText(ui, s.date))),
        common.example(ui, "SelectionMode Multiple with controlled SelectedDates.", common.demo(ui, .{
            zx.column(ui, .{ .gap = 12 }, .{
                zx.row(ui, .{ .gap = 8 }, .{
                    zx.button(ui, "Select 3 dates", .{ .on_invoke = .preset }),
                    zx.button(ui, "Clear dates", .{ .on_invoke = .clear }),
                }),
                zx.calendar(ui, .{ .mode = .multiple, .selecteddates = s.multi.slice(), .on_date = .multi }),
            }),
        }, multi)),
        common.example(ui, "Controlled DisplayMode, 4 weeks in view, group labels, blackout dates, and density bars.", common.demo(ui, .{
            zx.column(ui, .{ .gap = 12 }, .{
                zx.row(ui, .{ .gap = 8 }, .{
                    displayButton(ui, "Month", .month),
                    displayButton(ui, "Year", .year),
                    displayButton(ui, "Decade", .decade),
                }),
                zx.calendar(ui, .{
                    .date = 20260415,
                    .mindate = 20260310,
                    .maxdate = 20260720,
                    .weeks = 4,
                    .grouplabel = true,
                    .dayofweekformat = "{dayofweek.abbreviated}",
                    .display = s.display,
                    .blackoutdates = &blackout,
                    .densities = &densities,
                    .on_displaychanged = .display,
                }),
            }),
        }, ui.fmt("DisplayMode: {s}", .{modeName(s.display)}))),
        common.example(ui, "The visible range is announced before it shows; the 5th, 15th and 25th are blacked out for that range only.", common.demo(ui, .{
            zx.calendar(ui, .{ .date = 20260410, .blackoutdates = s.loaded_off.slice(), .on_visiblerange = .range }),
        }, ui.fmt("Loaded: {d:0>8} to {d:0>8}", .{ @as(u32, @intCast(s.loaded_first)), @as(u32, @intCast(s.loaded_last)) }))),
        common.example(ui, "A disabled CalendarView.", common.demo(ui, .{
            zx.calendar(ui, .{ .enabled = false }),
        }, null)),
    });
}
