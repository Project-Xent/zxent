const std = @import("std");
const zx = @import("zxent");
const common = @import("../common.zig");

const first_names = [_][]const u8{ "Ada", "Grace", "Alan", "Edsger", "Donald", "Barbara", "John", "Ken", "Dennis", "Bjarne", "Anders", "Lin" };
const last_names = [_][]const u8{ "Lovelace", "Hopper", "Turing", "Dijkstra", "Knuth", "Liskov", "Backus", "Thompson", "Ritchie", "Stroustrup", "Hejlsberg", "Xu" };
const words = [_][]const u8{ "layout", "measures", "every", "realized", "row", "while", "the", "rest", "of", "the", "list", "uses", "an", "average", "so", "scrolling", "stays", "smooth", "even", "when", "heights", "vary" };

const contact_groups: [26]i32 = blk: {
    var out: [26]i32 = undefined;
    for (&out, 0..) |*g, i| g.* = if (i % 9 == 8) 0 else 2 + @as(i32, @intCast((i * 7) % 11));
    break :blk out;
};

fn contactGroup(index: usize) u8 {
    var rem = index;
    for (contact_groups, 0..) |g, i| {
        const size: usize = @intCast(g);
        if (rem < size) return @intCast(i);
        rem -= size;
    }
    return 25;
}

const contact_count: usize = blk: {
    var n: usize = 0;
    for (contact_groups) |g| n += @intCast(g);
    break :blk @min(n, 256);
};

const contact_names: [contact_count][]const u8 = blk: {
    @setEvalBranchQuota(200_000);
    var out: [contact_count][]const u8 = undefined;
    for (0..contact_count) |i| {
        const letter: u8 = 'A' + contactGroup(i);
        const first = first_names[i % first_names.len];
        out[i] = std.fmt.comptimePrint("{c}. {s} (#{d})", .{ letter, first, i });
    }
    break :blk out;
};

pub const State = struct {
    sel: i32 = -1,
    multi_lead: i32 = -1,
    multi_ranges: [16]zx.SelRange = undefined,
    multi_nrange: usize = 0,
};

pub const Msg = union(enum) {
    select: i32,
    multi: i32,
    multi_ranges: struct { []const zx.SelRange, i32 },
    multi_preset: bool,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .select => |i| s.sel = i,
        .multi => |i| s.multi_lead = i,
        .multi_ranges => |ev| {
            const n = @min(ev[0].len, s.multi_ranges.len);
            @memcpy(s.multi_ranges[0..n], ev[0][0..n]);
            s.multi_nrange = n;
            s.multi_lead = ev[1];
        },
        .multi_preset => |set| {
            if (set) {
                s.multi_ranges[0] = .{ .first = 1, .last = 3 };
                s.multi_ranges[1] = .{ .first = 6, .last = 7 };
                s.multi_nrange = 2;
                s.multi_lead = 6;
            } else {
                s.multi_nrange = 0;
                s.multi_lead = -1;
            }
        },
    }
}

fn listRow(ui: anytype, i: usize) zx.El {
    const first = first_names[i % first_names.len];
    const last = last_names[(i / 7) % last_names.len];
    return zx.row(ui, .{ .gap = 12 }, .{
        zx.text(ui, ui.fmt("{d}", .{i}), .{ .w = 64, .fontsize = 12 }),
        zx.text(ui, ui.fmt("{s} {s}", .{ first, last }), .{}),
    });
}

fn noteText(ui: anytype, index: usize) []const u8 {
    var buf: [512]u8 = undefined;
    const nwords = 3 + (index * 7) % 41;
    var len: usize = 0;
    for (0..nwords) |i| {
        if (len >= buf.len - 16) break;
        const w = words[(index + i * 5) % words.len];
        const part = std.fmt.bufPrint(buf[len..], "{s}{s}", .{ if (i > 0) " " else "", w }) catch break;
        len += part.len;
    }
    return ui.fmt("{s}.", .{buf[0..len]});
}

fn noteRow(ui: anytype, i: usize) zx.El {
    return zx.column(ui, .{ .gap = 2, .py = 8, .items = .stretch }, .{
        zx.text(ui, ui.fmt("Note {d}", .{i}), .{ .fontweight = .semi_bold }),
        zx.text(ui, noteText(ui, i), .{ .fontsize = 13 }),
    });
}

fn contactHeader(ui: anytype, group: usize) zx.El {
    return zx.text(ui, ui.fmt("{c}", .{'A' + @as(u8, @intCast(group))}), .{});
}

fn contactRow(ui: anytype, i: usize) zx.El {
    return zx.text(ui, contact_names[i], .{});
}

fn multiSummary(s: *const State, ui: anytype) []const u8 {
    if (s.multi_nrange == 0) {
        return if (s.multi_lead >= 0) ui.fmt("Lead: row {d} | Selected: 0", .{s.multi_lead}) else "Selection is control-retained; drag or click rows to read intervals.";
    }
    var buf: [160]u8 = undefined;
    var pos: usize = 0;
    const active = s.multi_ranges[0..s.multi_nrange];
    for (active, 0..) |r, i| {
        if (pos >= buf.len - 16) break;
        if (i > 0) {
            const sep = std.fmt.bufPrint(buf[pos..], ", ", .{}) catch break;
            pos += sep.len;
        }
        const part = if (r.first == r.last)
            std.fmt.bufPrint(buf[pos..], "{d}", .{r.first}) catch break
        else
            std.fmt.bufPrint(buf[pos..], "{d}..{d}", .{ r.first, r.last }) catch break;
        pos += part.len;
    }
    return ui.fmt("Lead: {d} | Selected: {d} | Ranges: [{s}] | contains(2): {}", .{
        s.multi_lead,
        zx.selrangesCount(active),
        buf[0..pos],
        zx.selrangesHas(active, 2),
    });
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const status = if (s.sel >= 0) ui.fmt("Selected row: {d}", .{s.sel}) else "Nothing selected yet.";
    const multi_status = multiSummary(s, ui);
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "ListView", "A virtualized list: 100,000 rows, but only the viewport's worth of controls exist. Scrolling recycles rows in place."),
        common.example(ui, "Click a row to select it.", zx.column(ui, .{ .gap = 12, .items = .stretch }, .{
            zx.list(ui, .{ .h = 420, .itemh = 40, .sel = s.sel, .on_select = .select, .items = .{ 100_000, listRow } }, .{}),
            zx.text(ui, status, .{ .fontsize = 13 }),
        })),
        common.example(ui, "SelectionMode Extended: Ctrl+click toggles, Shift+click ranges, Ctrl+A selects all. Drag from the empty area below the rows to box-select; Ctrl inverts, Shift extends.", zx.column(ui, .{ .gap = 12, .items = .stretch }, .{
            zx.list(ui, .{
                .h = 600,
                .itemh = 40,
                .mode = .extended,
                .rectsel = true,
                .selranges = s.multi_ranges[0..s.multi_nrange],
                .on_select = .multi,
                .on_selectranges = .multi_ranges,
                .items = .{ 12, listRow },
            }, .{}),
            zx.row(ui, .{ .gap = 8 }, .{
                zx.button(ui, "Select [1..3, 6..7]", .{ .on_invoke = Msg{ .multi_preset = true } }),
                zx.button(ui, "Clear selection", .{ .on_invoke = Msg{ .multi_preset = false } }),
            }),
            zx.text(ui, multi_status, .{ .fontsize = 13 }),
        })),
        common.example(ui, "Variable-height rows: 10,000 notes measured as they are realized; resize the window to rewrap.", zx.list(ui, .{ .h = 360, .sel = -1, .items = .{ 10_000, noteRow } }, .{})),
        common.example(ui, "Grouped with sticky headers: the current group's header stays pinned until the next one pushes it out.", zx.list(ui, .{
            .h = 360,
            .sel = -1,
            .groups = .{ &contact_groups, contactHeader },
            .names = &contact_names,
            .items = .{ 0, contactRow },
        }, .{})),
        common.example(ui, "Multi-select without check boxes (NoMultiCheckBox).", zx.list(ui, .{
            .h = 160,
            .itemh = 36,
            .mode = .multiple,
            .multicheck = false,
            .items = .{ 6, listRow },
        }, .{})),
    });
}
