const std = @import("std");
const zx = @import("zxent");
const common = @import("../common.zig");

const cities = [_][]const u8{
    "Amsterdam", "Athens",    "Auckland", "Bangkok",  "Barcelona", "Beijing", "Berlin", "Boston",  "Brussels", "Budapest",
    "Cairo",     "Chicago",   "Dublin",   "Helsinki", "Istanbul",  "Jakarta", "Lisbon", "London",  "Madrid",   "Melbourne",
    "Mumbai",    "Munich",    "Nairobi",  "Oslo",     "Paris",     "Prague",  "Rome",   "Seattle", "Seoul",    "Shanghai",
    "Singapore", "Stockholm", "Sydney",   "Tokyo",    "Toronto",   "Vienna",  "Warsaw", "Zurich",
};

pub const State = struct {
    text: common.Str = .{},
    query: common.Str = .{},
    submitted: bool = false,
    open: bool = false,
};

pub const Msg = union(enum) {
    text: []const u8,
    query: struct { []const u8, i32 },
    open: bool,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .text => |t| s.text.set(t),
        .query => |q| {
            s.query.set(q[0]);
            s.submitted = true;
        },
        .open => |v| s.open = v,
    }
}

fn filter(ui: anytype, query: []const u8) []const []const u8 {
    const out = ui.alloc([]const u8, 8);
    var n: usize = 0;
    if (query.len == 0) return out[0..0];
    for (cities) |city| {
        if (n == out.len) break;
        if (city.len >= query.len and std.ascii.eqlIgnoreCase(city[0..query.len], query)) {
            out[n] = city;
            n += 1;
        }
    }
    return out[0..n];
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const status = if (s.submitted) ui.fmt("Submitted: {s}", .{s.query.get()}) else "Type a city name.";
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "AutoSuggestBox", "Typing posts the text; the model filters its data; the next frame's suggestions open the list. Down/Up preview, Enter or the query button submit."),
        common.example(ui, "Prefix search over city names.", zx.column(ui, .{ .gap = 12 }, .{
            zx.suggest(ui, "Search cities...", .{
                .w = 320,
                .text = s.text.get(),
                .items = filter(ui, s.text.get()),
                .icon = "Search",
                .maxlist = 200,
                .open = s.open,
                .on_open = .open,
                .on_change = .text,
                .on_query = .query,
            }),
            zx.text(ui, status, .{ .fontsize = 13 }),
            zx.text(ui, ui.fmt("List open: {}", .{s.open}), .{ .fontsize = 13 }),
        })),
    });
}
