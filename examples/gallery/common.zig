const std = @import("std");
const zx = @import("zxent");

const gp = @import("gallery_pages.zig");
pub const Page = gp.Page;
const entries = gp.entries;
const aliases = gp.aliases;

comptime {
    if (entries.len != @typeInfo(Page).@"enum".field_names.len) @compileError("nav table and Page enum differ in length");
    for (entries, 0..) |e, i| if (@backingInt(e.page) != i) @compileError("nav table out of order at " ++ @tagName(e.page));
}

pub const nav_items = blk: {
    var out: [entries.len]zx.NavItem = undefined;
    for (entries, &out) |e, *o| o.* = .{ .kind = e.kind, .icon = e.icon, .label = e.label };
    break :blk out;
};

pub fn label(page: Page) []const u8 {
    return entries[@intCast(@backingInt(page))].label orelse "";
}

pub fn blurb(page: Page) []const u8 {
    return entries[@intCast(@backingInt(page))].blurb;
}

pub fn isCategory(page: Page) bool {
    return std.mem.startsWith(u8, @tagName(page), "cat_");
}

pub const search_limit = 8;

const Rank = enum(u2) { none, substring, prefix, exact };

fn key(buf: *[128]u8, text: []const u8) []const u8 {
    var n: usize = 0;
    for (text) |ch| {
        if (!std.ascii.isAlphanumeric(ch) or n == buf.len) continue;
        buf[n] = std.ascii.toLower(ch);
        n += 1;
    }
    return buf[0..n];
}

fn match(query: []const u8, text: []const u8) Rank {
    var buf: [128]u8 = undefined;
    const k = key(&buf, text);
    const at = std.mem.indexOf(u8, k, query) orelse return .none;
    if (at != 0) return .substring;
    return if (k.len == query.len) .exact else .prefix;
}

fn rank(query: []const u8, page: Page) Rank {
    var best = match(query, label(page));
    for (aliases) |a| if (a.page == page) {
        const r = match(query, a.label);
        if (@backingInt(r) > @backingInt(best)) best = r;
    };
    return best;
}

pub fn search(query: []const u8, out: *[search_limit][]const u8) []const []const u8 {
    var buf: [128]u8 = undefined;
    const k = key(&buf, query);
    if (k.len == 0) return out[0..0];
    var n: usize = 0;
    for ([_]Rank{ .exact, .prefix, .substring }) |want| {
        for (entries) |e| {
            if (n == search_limit) break;
            if (rank(k, e.page) == want) {
                out[n] = label(e.page);
                n += 1;
            }
        }
    }
    return out[0..n];
}

pub fn find(query: []const u8) ?Page {
    var buf: [128]u8 = undefined;
    const k = key(&buf, query);
    if (k.len == 0) return null;
    var found: ?Page = null;
    var ambiguous = false;
    for (entries) |e| switch (rank(k, e.page)) {
        .exact => return e.page,
        .none => {},
        else => {
            if (found != null) ambiguous = true;
            found = e.page;
        },
    };
    return if (ambiguous) null else found;
}

pub const Str = zx.Str;

pub fn header(ui: anytype, title: []const u8, text: []const u8) zx.El {
    return zx.column(ui, .{ .gap = 8 }, .{
        zx.text(ui, title, .{ .fontsize = 28, .fontweight = .semi_bold }),
        zx.text(ui, text, .{ .fontsize = 13 }),
    });
}

pub fn example(ui: anytype, caption: []const u8, content: zx.El) zx.El {
    return zx.column(ui, .{ .gap = 8, .items = .stretch }, .{
        zx.text(ui, caption, .{ .fontsize = 14 }),
        content,
    });
}

pub fn output(ui: anytype, value: []const u8) zx.El {
    return zx.column(ui, .{ .gap = 4, .w = 260 }, .{
        zx.text(ui, "Output:", .{ .fontsize = 12, .fontweight = .semi_bold }),
        zx.text(ui, value, .{ .fontsize = 14 }),
    });
}

pub fn demo(ui: anytype, control: anytype, out: ?[]const u8) zx.El {
    const items = zx.row(ui, .{ .gap = 16, .items = .center, .wrap = .wrap }, control);
    return card(ui, .{ .items = .stretch, .fill = true }, .{
        zx.row(ui, .{ .gap = 16, .items = .center, .justify = .space_between, .fill = true, .wrap = .wrap }, .{
            items,
            if (out) |o| output(ui, o) else null,
        }),
    });
}

pub fn card(ui: anytype, opts: anytype, children: anytype) zx.El {
    return zx.card(ui, opts, children);
}

fn Merged(comptime B: type, comptime O: type) type {
    const o = @typeInfo(O).@"struct";
    const b = @typeInfo(B).@"struct";
    comptime var names: []const [:0]const u8 = o.field_names;
    comptime var types: []const type = o.field_types;
    comptime var attrs: []const std.lang.Type.Struct.FieldAttributes = o.field_attrs;
    inline for (b.field_names, b.field_types, b.field_attrs) |n, t, a| if (!@hasField(O, n)) {
        names = names ++ .{n};
        types = types ++ .{t};
        attrs = attrs ++ .{a};
    };
    return @Struct(.auto, null, names, types[0..names.len], attrs[0..names.len]);
}

pub fn merge(base: anytype, over: anytype) Merged(@TypeOf(base), @TypeOf(over)) {
    const R = Merged(@TypeOf(base), @TypeOf(over));
    var out: R = undefined;
    const info = @typeInfo(R).@"struct";
    inline for (info.field_names, info.field_attrs) |n, a| if (!a.@"comptime") {
        @field(out, n) = if (@hasField(@TypeOf(over), n)) @field(over, n) else @field(base, n);
    };
    return out;
}

pub fn category(ui: anytype, page: Page) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        header(ui, label(page), blurb(page)),
        zx.text(ui, "Expand this group in the navigation pane to pick a control.", .{ .fontsize = 13 }),
    });
}
