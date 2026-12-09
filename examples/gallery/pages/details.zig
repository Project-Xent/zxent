const std = @import("std");
const zx = @import("zxent");
const common = @import("../common.zig");

const cols = 4;
const cell_pad: f32 = 8;

const Row = struct {
    cells: [cols][]const u8,
    size: i64,
};

const headers = [cols][]const u8{ "Name", "Date modified", "Type", "Size" };

const data = [_]Row{
    .{ .cells = .{ "Assets", "2026/10/02 14:21", "File folder", "" }, .size = -1 },
    .{ .cells = .{ "Builds", "2026/11/12 09:03", "File folder", "" }, .size = -1 },
    .{ .cells = .{ "design-notes.md", "2026/11/14 22:47", "Markdown Source", "18 KB" }, .size = 18 },
    .{ .cells = .{ "gallery.png", "2026/09/30 11:15", "PNG File", "412 KB" }, .size = 412 },
    .{ .cells = .{ "installer.exe", "2026/11/15 08:30", "Application", "818 KB" }, .size = 818 },
    .{ .cells = .{ "LICENSE", "2026/08/14 10:00", "File", "1 KB" }, .size = 1 },
    .{ .cells = .{ "notes.txt", "2026/07/21 16:42", "Text Document", "3 KB" }, .size = 3 },
    .{ .cells = .{ "palette.json", "2026/10/18 13:05", "JSON Source File", "6 KB" }, .size = 6 },
    .{ .cells = .{ "release.zip", "2026/11/14 23:59", "Compressed Folder", "1,154 KB" }, .size = 1154 },
    .{ .cells = .{ "roadmap.docx", "2026/06/02 09:12", "Microsoft Word Doc", "54 KB" }, .size = 54 },
    .{ .cells = .{ "screenshot-2.png", "2026/11/01 20:40", "PNG File", "980 KB" }, .size = 980 },
    .{ .cells = .{ "theme.xaml", "2026/05/11 18:27", "XAML File", "22 KB" }, .size = 22 },
};

pub const State = struct {
    sort: usize = 0,
    desc: bool = false,
    order: [cols]usize = .{ 0, 1, 2, 3 },
    widths: [cols]f32 = .{ 340, 280, 240, 200 },
    scroll_x: f32 = 0,
    ctx_act: ?u8 = null,
    ctx_row: usize = 0,
};

pub const Msg = union(enum) {
    sort: usize,
    resize: struct { usize, f32 },
    fit: usize,
    reorder: struct { usize, i32 },
    scroll: f32,
    ctx: struct { u8, usize },
};

fn fitWidth(col: usize) f32 {
    var longest = headers[col].len;
    for (data) |r| longest = @max(longest, r.cells[col].len);
    return @as(f32, @floatFromInt(longest)) * 7.0 + 36.0 + 12.0;
}

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .sort => |col| {
            s.desc = if (s.sort == col) !s.desc else false;
            s.sort = col;
        },
        .resize => |p| s.widths[p[0]] = p[1],
        .fit => |col| s.widths[col] = fitWidth(col),
        .reorder => |p| {
            const col = p[0];
            const to_i = p[1];
            const from = std.mem.indexOfScalar(usize, &s.order, col) orelse return;
            if (to_i < 0 or to_i >= cols) return;
            const to: usize = @intCast(to_i);
            const step: isize = if (to > from) 1 else -1;
            var i: isize = @intCast(from);
            while (i != @as(isize, @intCast(to))) : (i += step) {
                s.order[@intCast(i)] = s.order[@intCast(i + step)];
            }
            s.order[to] = col;
        },
        .scroll => |x| s.scroll_x = x,
        .ctx => |p| {
            s.ctx_act = p[0];
            s.ctx_row = p[1];
        },
    }
}

fn inOrder(s: *const State, a: usize, b: usize) bool {
    const ord: std.math.Order = if (s.sort == 3)
        std.math.order(data[a].size, data[b].size)
    else
        std.mem.order(u8, data[a].cells[s.sort], data[b].cells[s.sort]);
    return if (s.desc) ord != .lt else ord != .gt;
}

fn sortedRows(s: *const State) [data.len]usize {
    var out: [data.len]usize = undefined;
    for (&out, 0..) |*o, i| o.* = i;
    for (1..data.len) |i| {
        const v = out[i];
        var j = i;
        while (j > 0 and !inOrder(s, out[j - 1], v)) : (j -= 1) out[j] = out[j - 1];
        out[j] = v;
    }
    return out;
}

const Env = struct {
    s: *const State,
    rows: [data.len]usize,
};

fn Col(comptime col: usize) type {
    return struct {
        fn resize(w: f32) Msg {
            return .{ .resize = .{ col, w } };
        }
        fn reorder(to: i32) Msg {
            return .{ .reorder = .{ col, to } };
        }
    };
}

fn column(ui: anytype, s: *const State, col: usize) zx.El {
    const dir: zx.SortDirection = if (s.sort != col) .none else if (s.desc) .descending else .ascending;
    return switch (col) {
        inline 0, 1, 2, 3 => |c| zx.colitem(ui, headers[c], .{
            .w = s.widths[c],
            .sort = dir,
            .on_invoke = Msg{ .sort = c },
            .on_resize = Col(c).resize,
            .on_fit = Msg{ .fit = c },
            .on_reorder = Col(c).reorder,
        }),
        else => unreachable,
    };
}

fn onScroll(p: zx.ScrollPos) Msg {
    return .{ .scroll = p.x };
}

fn detailsRow(ui: anytype, env: *const Env, index: usize) zx.El {
    const row_idx = env.rows[index];
    var kids: [cols]zx.El = undefined;
    for (0..cols) |i| {
        const col = env.s.order[i];
        kids[i] = zx.text(ui, data[row_idx].cells[col], .{
            .w = env.s.widths[col] - cell_pad,
            .ml = cell_pad,
            .fontsize = @as(f32, if (col > 0) 12 else 14),
            .textwrap = false,
            .trim = .char,
        });
    }
    return zx.row(ui, .{
        .items = .center,
        .context_menu = .{
            .{ .label = "Open item", .icon = "OpenInNewWindow", .on_invoke = Msg{ .ctx = .{ 0, row_idx } } },
            .{ .label = "Copy name", .icon = "Copy", .on_invoke = Msg{ .ctx = .{ 1, row_idx } } },
            zx.sep,
            .{ .label = "Properties", .icon = "Info", .on_invoke = Msg{ .ctx = .{ 2, row_idx } } },
        },
    }, &kids);
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const env = ui.root().arena.create(Env) catch @panic("out of memory");
    env.* = .{ .s = s, .rows = sortedRows(s) };
    var hdr_kids: [cols]zx.El = undefined;
    var total_w: f32 = 0;
    for (0..cols) |i| {
        const col = s.order[i];
        hdr_kids[i] = column(ui, s, col);
        total_w += s.widths[col];
    }
    const header = zx.colheader(ui, .{
        .ml = 16,
        .mr = 12,
        .x = s.scroll_x,
        .on_scroll = onScroll,
    }, &hdr_kids);
    const list_view = zx.list(ui, .{
        .h = 380,
        .itemh = 36,
        .contentw = total_w + 28.0,
        .x = s.scroll_x,
        .y = std.math.nan(f32),
        .on_scroll = onScroll,
        .items = .{ data.len, env, detailsRow },
    }, .{});
    const table = zx.card(ui, .{
        .items = .stretch,
        .context_menu = .{
            .{ .label = "Reset sort", .icon = "Sort", .on_invoke = Msg{ .sort = 0 } },
            .{ .label = "Fit first column", .icon = "AutoEnhanceOn", .on_invoke = Msg{ .fit = 0 } },
        },
    }, .{zx.column(ui, .{ .items = .stretch }, .{ header, list_view })});
    const status = if (s.ctx_act) |act| blk: {
        const label = switch (act) {
            0 => "Open item",
            1 => "Copy name",
            else => "Properties",
        };
        break :blk ui.fmt("Scroll X: {d:.0} px | Context menu: {s} \"{s}\"", .{ s.scroll_x, label, data[s.ctx_row].cells[0] });
    } else ui.fmt("Scroll X: {d:.0} px | Right-click any row for ContextFlyout", .{s.scroll_x});
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "Details header", "File Explorer's column header over a virtualized list, horizontally synced."),
        common.example(ui, "Click a header to sort, drag/Shift+wheel to scroll header & list together, right-click any row.", zx.column(ui, .{ .gap = 8, .items = .stretch }, .{
            table,
            zx.text(ui, status, .{ .fontsize = 12 }),
        })),
    });
}
