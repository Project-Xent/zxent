const std = @import("std");
const c = @import("c");
const options = @import("zxent_options");
const hot = @import("hot.zig");

const gpa = if (options.hot) std.heap.c_allocator else std.heap.smp_allocator;
const zero_stamp: c.XtkChangeStamp = .{ .source = 0, .revision = 0 };

pub const ScrollPos = struct {
    x: f32,
    y: f32,
    max_x: f32,
    max_y: f32,

    pub fn atEnd(self: ScrollPos) bool {
        return self.y >= self.max_y - 1.0;
    }
};

pub const PixelFormat = enum(c_int) {
    bgra8 = c.FLUX_PIXEL_BGRA8,
    rgba8 = c.FLUX_PIXEL_RGBA8,
    bgra8_premul = c.FLUX_PIXEL_BGRA8_PREMUL,
    rgba8_premul = c.FLUX_PIXEL_RGBA8_PREMUL,
};

fn validPixels(pixels: []const u8, width: u32, height: u32, stride: u32) bool {
    if (width == 0 or height == 0) return false;
    const row: u64 = @as(u64, width) * 4;
    const s: u64 = if (stride == 0) row else stride;
    if (s < row) return false;
    const need: u64 = (@as(u64, height) - 1) * s + row;
    return @as(u64, pixels.len) >= need;
}

pub fn imageSource(path: [*:0]const u8) u64 {
    return c.flux_image_respath(path);
}

pub fn imagePixels(pixels: []const u8, width: u32, height: u32, stride: u32, format: PixelFormat) u64 {
    if (!validPixels(pixels, width, height, stride)) return 0;
    return c.flux_image_respixels(pixels.ptr, width, height, stride, @backingInt(format));
}

pub fn imagePixelsUpdate(res: u64, pixels: []const u8, width: u32, height: u32, stride: u32, format: PixelFormat) bool {
    if (!validPixels(pixels, width, height, stride)) return false;
    return c.flux_image_resupdate(res, pixels.ptr, width, height, stride, @backingInt(format));
}

pub fn imagePixelsFree(res: u64) void {
    c.flux_image_resfree(res);
}

pub const KeyMod = struct {
    pub const none: u32 = c.XTK_KEY_MOD_NONE;
    pub const shift: u32 = c.XTK_KEY_MOD_SHIFT;
    pub const ctrl: u32 = c.XTK_KEY_MOD_CTRL;
    pub const alt: u32 = c.XTK_KEY_MOD_ALT;
    pub const meta: u32 = c.XTK_KEY_MOD_META;
    pub const repeat: u32 = c.XTK_KEY_MOD_REPEAT;
};

pub const SelRange = extern struct {
    first: i32,
    last: i32,

    pub fn has(self: SelRange, index: i32) bool {
        return index >= self.first and index <= self.last;
    }
};

pub fn selrangesHas(ranges: []const SelRange, index: i32) bool {
    var lo: usize = 0;
    var hi: usize = ranges.len;
    while (lo < hi) {
        const mid = lo + (hi - lo) / 2;
        if (index < ranges[mid].first) {
            hi = mid;
        } else if (index > ranges[mid].last) {
            lo = mid + 1;
        } else {
            return true;
        }
    }
    return false;
}

pub fn selrangesCount(ranges: []const SelRange) u32 {
    var total: u32 = 0;
    for (ranges) |r| {
        if (r.last >= r.first) total += @intCast(r.last - r.first + 1);
    }
    return total;
}

pub const Point = extern struct {
    x: f32,
    y: f32,
};

pub const LinearGrad = struct {
    x0: f32,
    y0: f32,
    x1: f32,
    y1: f32,
    s0: f32 = 0,
    s1: f32 = 1,
    c0: u32,
    c1: u32,
};

const RawLinearGrad = extern struct {
    x0: f32,
    y0: f32,
    x1: f32,
    y1: f32,
    s0: f32,
    s1: f32,
    c0: c.XentColor,
    c1: c.XentColor,
};

fn dlColor(rgba: u32) c.XentColor {
    return .{ .r = @truncate(rgba >> 24), .g = @truncate(rgba >> 16), .b = @truncate(rgba >> 8), .a = @truncate(rgba) };
}

fn dlRect(x: f32, y: f32, w: f32, h: f32) c.XentRect {
    return .{ .x = x, .y = y, .w = w, .h = h };
}

fn dlGrad(g: LinearGrad) c.XentLinearGrad {
    return .{ .x0 = g.x0, .y0 = g.y0, .x1 = g.x1, .y1 = g.y1, .s0 = g.s0, .s1 = g.s1, .c0 = dlColor(g.c0), .c1 = dlColor(g.c1) };
}

pub const Dl = struct {
    raw: ?*c.XentDlBuilder,
    buf: ?[]u8 = null,

    pub fn init() Dl {
        return .{ .raw = c.xent_dl_begin() };
    }

    pub fn deinit(self: *Dl) void {
        if (self.raw) |b| {
            c.xent_dl_abort(b);
            self.raw = null;
        }
        if (self.buf) |b| {
            gpa.free(b);
            self.buf = null;
        }
    }

    pub fn fillRect(self: *Dl, x: f32, y: f32, w: f32, h: f32, color: u32) *Dl {
        if (self.raw) |b| _ = c.xent_dl_fillrect(b, dlRect(x, y, w, h), dlColor(color));
        return self;
    }

    pub fn strokeRect(self: *Dl, x: f32, y: f32, w: f32, h: f32, color: u32, width: f32) *Dl {
        if (self.raw) |b| _ = c.xent_dl_strokerect(b, dlRect(x, y, w, h), dlColor(color), width);
        return self;
    }

    pub fn fillRRect(self: *Dl, x: f32, y: f32, w: f32, h: f32, rx: f32, ry: f32, color: u32) *Dl {
        if (self.raw) |b| _ = c.xent_dl_fillrrectxy(b, dlRect(x, y, w, h), rx, ry, dlColor(color));
        return self;
    }

    pub fn strokeRRect(self: *Dl, x: f32, y: f32, w: f32, h: f32, rx: f32, ry: f32, color: u32, width: f32) *Dl {
        if (self.raw) |b| _ = c.xent_dl_strokerrectxy(b, dlRect(x, y, w, h), rx, ry, dlColor(color), width);
        return self;
    }

    pub fn fillRectGrad(self: *Dl, x: f32, y: f32, w: f32, h: f32, grad: LinearGrad) *Dl {
        if (self.raw) |b| {
            const g = dlGrad(grad);
            _ = c.xent_dl_fillrectgrad(b, dlRect(x, y, w, h), &g);
        }
        return self;
    }

    pub fn fillEllipse(self: *Dl, x: f32, y: f32, w: f32, h: f32, color: u32) *Dl {
        if (self.raw) |b| _ = c.xent_dl_fillellipse(b, dlRect(x, y, w, h), dlColor(color));
        return self;
    }

    pub fn strokeEllipse(self: *Dl, x: f32, y: f32, w: f32, h: f32, color: u32, width: f32, cap: u32) *Dl {
        if (self.raw) |b| _ = c.xent_dl_strokeellipse(b, dlRect(x, y, w, h), dlColor(color), width, @intCast(cap));
        return self;
    }

    pub fn strokeLine(self: *Dl, x0: f32, y0: f32, x1: f32, y1: f32, color: u32, width: f32, cap: u32) *Dl {
        if (self.raw) |b| _ = c.xent_dl_strokeline(b, x0, y0, x1, y1, dlColor(color), width, @intCast(cap));
        return self;
    }

    pub fn pathBegin(self: *Dl) u32 {
        return if (self.raw) |b| c.xent_dl_pathbegin(b) else 0;
    }

    pub fn pathMove(self: *Dl, x: f32, y: f32) *Dl {
        if (self.raw) |b| _ = c.xent_dl_pathmove(b, x, y);
        return self;
    }

    pub fn pathLine(self: *Dl, x: f32, y: f32) *Dl {
        if (self.raw) |b| _ = c.xent_dl_pathline(b, x, y);
        return self;
    }

    pub fn pathQuad(self: *Dl, cx: f32, cy: f32, x: f32, y: f32) *Dl {
        if (self.raw) |b| _ = c.xent_dl_pathquad(b, cx, cy, x, y);
        return self;
    }

    pub fn pathCubic(self: *Dl, c1x: f32, c1y: f32, c2x: f32, c2y: f32, x: f32, y: f32) *Dl {
        if (self.raw) |b| _ = c.xent_dl_pathcubic(b, c1x, c1y, c2x, c2y, x, y);
        return self;
    }

    pub fn pathArc(self: *Dl, rx: f32, ry: f32, rot_deg: f32, large_arc: bool, sweep_cw: bool, x: f32, y: f32) *Dl {
        if (self.raw) |b| _ = c.xent_dl_patharc(b, rx, ry, rot_deg, large_arc, sweep_cw, x, y);
        return self;
    }

    pub fn pathClose(self: *Dl) *Dl {
        if (self.raw) |b| _ = c.xent_dl_pathclose(b);
        return self;
    }

    pub fn fillPath(self: *Dl, path_idx: u32, rule: u32, color: u32) *Dl {
        if (self.raw) |b| _ = c.xent_dl_fillpath(b, path_idx, @intCast(rule), dlColor(color));
        return self;
    }

    pub fn fillPathGrad(self: *Dl, path_idx: u32, rule: u32, grad: LinearGrad) *Dl {
        if (self.raw) |b| {
            const g = dlGrad(grad);
            _ = c.xent_dl_fillpathgrad(b, path_idx, @intCast(rule), &g);
        }
        return self;
    }

    pub fn strokePath(self: *Dl, path_idx: u32, width: f32, miter_limit: f32, dash_offset: f32, start_cap: u32, end_cap: u32, dash_cap: u32, join: u32, dashes: []const f32, color: u32) *Dl {
        if (self.raw) |b| {
            const st: c.XentStrokeStyle = .{
                .width = width,
                .miter_limit = miter_limit,
                .dash_offset = dash_offset,
                .start_cap = @intCast(start_cap),
                .end_cap = @intCast(end_cap),
                .dash_cap = @intCast(dash_cap),
                .join = @intCast(join),
                .dashes = if (dashes.len > 0) dashes.ptr else null,
                .ndash = @intCast(dashes.len),
            };
            _ = c.xent_dl_strokepath(b, path_idx, &st, dlColor(color));
        }
        return self;
    }

    pub fn strokePathGrad(self: *Dl, path_idx: u32, width: f32, miter_limit: f32, dash_offset: f32, start_cap: u32, end_cap: u32, dash_cap: u32, join: u32, dashes: []const f32, grad: LinearGrad) *Dl {
        if (self.raw) |b| {
            const st: c.XentStrokeStyle = .{
                .width = width,
                .miter_limit = miter_limit,
                .dash_offset = dash_offset,
                .start_cap = @intCast(start_cap),
                .end_cap = @intCast(end_cap),
                .dash_cap = @intCast(dash_cap),
                .join = @intCast(join),
                .dashes = if (dashes.len > 0) dashes.ptr else null,
                .ndash = @intCast(dashes.len),
            };
            const g = dlGrad(grad);
            _ = c.xent_dl_strokepathgrad(b, path_idx, &st, &g);
        }
        return self;
    }

    pub fn pushClip(self: *Dl, x: f32, y: f32, w: f32, h: f32) *Dl {
        if (self.raw) |b| _ = c.xent_dl_pushcliprect(b, dlRect(x, y, w, h));
        return self;
    }

    pub fn popClip(self: *Dl) *Dl {
        if (self.raw) |b| _ = c.xent_dl_popclip(b);
        return self;
    }

    pub fn pushOpacity(self: *Dl, opacity: f32) *Dl {
        if (self.raw) |b| _ = c.xent_dl_pushopacity(b, opacity);
        return self;
    }

    pub fn popOpacity(self: *Dl) *Dl {
        if (self.raw) |b| _ = c.xent_dl_popopacity(b);
        return self;
    }

    pub fn finish(self: *Dl) []const u8 {
        const b = self.raw orelse return &.{};
        self.raw = null;
        const dl = c.xent_dl_end(b) orelse return &.{};
        defer c.xent_dl_free(dl);
        const need = c.xent_dl_encode(dl, null, 0);
        if (need == 0) return &.{};
        if (self.buf) |prev| gpa.free(prev);
        const out = gpa.alloc(u8, need) catch return &.{};
        _ = c.xent_dl_encode(dl, out.ptr, need);
        self.buf = out;
        return out;
    }
};

pub const Value = union(enum) {
    bool: bool,
    i32: i32,
    f32: f32,
    f64: f64,
    enumeration: u32,
    color: u32,
    str: []const u8,
    bytes: []const u8,
    resource: u64,

    fn same(a: Value, b: Value) bool {
        return switch (a) {
            .bool => |v| b == .bool and b.bool == v,
            .i32 => |v| b == .i32 and b.i32 == v,
            .f32 => |v| b == .f32 and @as(u32, @bitCast(b.f32)) == @as(u32, @bitCast(v)),
            .f64 => |v| b == .f64 and @as(u64, @bitCast(b.f64)) == @as(u64, @bitCast(v)),
            .enumeration => |v| b == .enumeration and b.enumeration == v,
            .color => |v| b == .color and b.color == v,
            .str => |v| b == .str and std.mem.eql(u8, b.str, v),
            .bytes => |v| b == .bytes and std.mem.eql(u8, b.bytes, v),
            .resource => |v| b == .resource and b.resource == v,
        };
    }

    fn reset(self: Value, id: u32, ty: u32) Value {
        const v = c.xtk_prop_default(ty, id, self.toC().kind);
        return switch (self) {
            .f32 => .{ .f32 = v.u.f32 },
            .bool => .{ .bool = v.u.b },
            .i32 => .{ .i32 = v.u.i32 },
            .f64 => .{ .f64 = 0 },
            .enumeration => .{ .enumeration = v.u.u32 },
            .color => .{ .color = 0 },
            .str => .{ .str = if (v.u.string.len == 0) "" else @as([*]const u8, @ptrCast(v.u.string.data))[0..v.u.string.len] },
            .bytes => .{ .bytes = "" },
            .resource => .{ .resource = 0 },
        };
    }

    fn toC(self: Value) c.XtkValue {
        var v = std.mem.zeroes(c.XtkValue);
        switch (self) {
            .bool => |x| {
                v.kind = c.XTK_VALUE_BOOL;
                v.u.b = x;
            },
            .i32 => |x| {
                v.kind = c.XTK_VALUE_I32;
                v.u.i32 = x;
            },
            .f32 => |x| {
                v.kind = c.XTK_VALUE_F32;
                v.u.f32 = x;
            },
            .f64 => |x| {
                v.kind = c.XTK_VALUE_F64;
                v.u.f64 = x;
            },
            .enumeration => |x| {
                v.kind = c.XTK_VALUE_ENUM;
                v.u.u32 = x;
            },
            .color => |x| {
                v.kind = c.XTK_VALUE_COLOR;
                v.u.color.rgba = x;
            },
            .resource => |x| {
                v.kind = c.XTK_VALUE_RESOURCE;
                v.u.resource = x;
            },
            .str => |x| {
                v.kind = c.XTK_VALUE_STRING;
                v.u.string.data = @constCast(x.ptr);
                v.u.string.len = @intCast(x.len);
            },
            .bytes => |x| {
                v.kind = c.XTK_VALUE_BYTES;
                v.u.bytes.data = @constCast(x.ptr);
                v.u.bytes.len = @intCast(x.len);
            },
        }
        return v;
    }

    fn dupe(self: Value) !Value {
        return switch (self) {
            .str => |s| .{ .str = try gpa.dupe(u8, s) },
            .bytes => |s| .{ .bytes = try gpa.dupe(u8, s) },
            else => self,
        };
    }

    fn free(self: Value) void {
        if (self == .str) gpa.free(self.str) else if (self == .bytes) gpa.free(self.bytes);
    }
};

pub fn Handler(comptime M: type) type {
    return union(enum) {
        value: M,
        bool: *const fn (bool) M,
        i32: *const fn (i32) M,
        f32: *const fn (f32) M,
        f64: *const fn (f64) M,
        str: *const fn ([]const u8) M,
        query: *const fn ([]const u8, i32) M,
        rating: *const fn (f64, i32) M,
        index_bool: *const fn (i32, bool) M,
        range: *const fn (f32, f32) M,
        ranges: *const fn ([]const SelRange, i32) M,
        scroll: *const fn (ScrollPos) M,
        move: *const fn (i32, i32) M,
        date_range: *const fn (i32, i32) M,
        key: *const fn (u32, u32) ?M,

        fn text(a: std.mem.Allocator, data: [*c]const u8, len: u32) []const u8 {
            if (data == null or len == 0) return "";
            return a.dupe(u8, data[0..len]) catch "";
        }

        fn sliceRanges(a: std.mem.Allocator, data: [*c]const c.XtkSelRange, count: u32) []const SelRange {
            if (data == null or count == 0) return &.{};
            const out = a.alloc(SelRange, count) catch return &.{};
            for (0..count) |i| {
                out[i] = .{ .first = data[i].first, .last = data[i].last };
            }
            return out;
        }

        fn make(self: @This(), p: *const c.XtkEventPayload, a: std.mem.Allocator) M {
            const u = &p.u;
            return switch (self) {
                .value => |m| m,
                .bool => |f| f(u.b),
                .i32 => |f| f(u.i32),
                .f32 => |f| f(u.f32),
                .f64 => |f| f(u.f64),
                .str => |f| f(text(a, u.string.data, u.string.len)),
                .query => |f| f(text(a, u.query.text, u.query.len), u.query.index),
                .rating => |f| f(u.rating.value, u.rating.count),
                .index_bool => |f| f(u.index_bool.index, u.index_bool.value),
                .range => |f| f(u.range.start, u.range.end),
                .ranges => |f| f(sliceRanges(a, u.ranges.data, u.ranges.count), u.ranges.lead),
                .move => |f| f(u.move.from, u.move.to),
                .date_range => |f| f(u.window.first, u.window.last),
                .scroll => |f| f(.{ .x = u.scroll.x, .y = u.scroll.y, .max_x = u.scroll.max_x, .max_y = u.scroll.max_y }),
                .key => unreachable,
            };
        }
    };
}

pub const El = struct { id: usize };

pub const Tab = struct { icon: ?[]const u8 = null, label: []const u8, closable: bool = true };
pub const Segment = struct { text: ?[]const u8 = null, icon: ?[]const u8 = null, tip: ?[]const u8 = null, disabled: bool = false };

pub const Density = struct {
    date: i32,
    colors: []const u32,

    const max_colors = 10;
    const Wire = extern struct { date: i32, count: u32, colors: [max_colors]u32 };

    fn encode(a: std.mem.Allocator, xs: []const Density) []const u8 {
        const out = a.alloc(Wire, xs.len) catch @panic("out of memory");
        for (xs, out) |x, *o| {
            const n = @min(x.colors.len, max_colors);
            o.* = .{ .date = x.date, .count = @intCast(n), .colors = @splat(0) };
            @memcpy(o.colors[0..n], x.colors[0..n]);
        }
        return std.mem.sliceAsBytes(out);
    }
};

pub fn NavBadge(comptime Mode: type) type {
    return struct { mode: Mode = @fromBackingInt(@intCast(0)), value: i32 = 0, icon: ?[]const u8 = null };
}

pub const SelectorItem = struct { icon: ?[]const u8 = null, text: []const u8, disabled: bool = false };
pub const TreeNode = struct { text: []const u8, icon: ?[]const u8 = null, expanded: bool = false, disabled: bool = false, checked: bool = false, header: bool = false, unrealized: bool = false, children: []const TreeNode = &.{} };
const NavEntryBadge = struct { mode: u32, value: i32, icon: ?[]const u8 };
const NavEntry = struct { kind: u32, icon: ?[]const u8 = null, label: ?[]const u8 = null, expanded: bool = false, unrealized: bool = false, badge: ?NavEntryBadge = null };
const NavModel = struct { items: []const NavEntry = &.{}, titlebar: u8 = 0, title: ?[]const u8 = null };

const Model = union(enum) {
    strings: []const []const u8,
    tabs: []const Tab,
    selector: []const SelectorItem,
    segments: []const Segment,
    nav: NavModel,
    tree: []const TreeNode,

    fn optEql(a: ?[]const u8, b: ?[]const u8) bool {
        if (a == null or b == null) return a == null and b == null;
        return std.mem.eql(u8, a.?, b.?);
    }

    fn eqlTabs(a: []const Tab, b: []const Tab) bool {
        if (a.len != b.len) return false;
        for (a, b) |x, y| if (!optEql(x.icon, y.icon) or !std.mem.eql(u8, x.label, y.label) or x.closable != y.closable) return false;
        return true;
    }

    fn eqlSelector(a: []const SelectorItem, b: []const SelectorItem) bool {
        if (a.len != b.len) return false;
        for (a, b) |x, y| if (!optEql(x.icon, y.icon) or !std.mem.eql(u8, x.text, y.text) or x.disabled != y.disabled) return false;
        return true;
    }

    fn eqlSegments(a: []const Segment, b: []const Segment) bool {
        if (a.len != b.len) return false;
        for (a, b) |x, y| if (!optEql(x.text, y.text) or !optEql(x.icon, y.icon) or !optEql(x.tip, y.tip) or x.disabled != y.disabled) return false;
        return true;
    }

    fn eqlBadge(a: ?NavEntryBadge, b: ?NavEntryBadge) bool {
        const x = a orelse return b == null;
        const y = b orelse return false;
        return x.mode == y.mode and x.value == y.value and optEql(x.icon, y.icon);
    }

    fn eqlNav(a: []const NavEntry, b: []const NavEntry) bool {
        if (a.len != b.len) return false;
        for (a, b) |x, y| {
            if (x.kind != y.kind or !optEql(x.icon, y.icon) or !optEql(x.label, y.label)) return false;
            if (x.expanded != y.expanded or x.unrealized != y.unrealized or !eqlBadge(x.badge, y.badge)) return false;
        }
        return true;
    }

    fn eqlTree(a: []const TreeNode, b: []const TreeNode) bool {
        if (a.len != b.len) return false;
        for (a, b) |x, y| {
            if (!std.mem.eql(u8, x.text, y.text) or !optEql(x.icon, y.icon)) return false;
            if (x.expanded != y.expanded or x.disabled != y.disabled or x.checked != y.checked) return false;
            if (x.header != y.header or x.unrealized != y.unrealized) return false;
            if (!eqlTree(x.children, y.children)) return false;
        }
        return true;
    }

    fn eqlStrings(a: []const []const u8, b: []const []const u8) bool {
        if (a.len != b.len) return false;
        for (a, b) |x, y| if (!std.mem.eql(u8, x, y)) return false;
        return true;
    }

    fn eql(a: Model, b: Model) bool {
        if (std.meta.activeTag(a) != std.meta.activeTag(b)) return false;
        return switch (a) {
            .strings => |x| eqlStrings(x, b.strings),
            .tabs => |x| eqlTabs(x, b.tabs),
            .selector => |x| eqlSelector(x, b.selector),
            .segments => |x| eqlSegments(x, b.segments),
            .nav => |x| x.titlebar == b.nav.titlebar and optEql(x.title, b.nav.title) and eqlNav(x.items, b.nav.items),
            .tree => |x| eqlTree(x, b.tree),
        };
    }

    fn empty(self: Model) Model {
        return switch (self) {
            .strings => .{ .strings = &.{} },
            .tabs => .{ .tabs = &.{} },
            .selector => .{ .selector = &.{} },
            .segments => .{ .segments = &.{} },
            .nav => .{ .nav = .{} },
            .tree => .{ .tree = &.{} },
        };
    }

    fn dupeOpt(a: std.mem.Allocator, s: ?[]const u8) ?[]const u8 {
        return if (s) |v| a.dupe(u8, v) catch @panic("out of memory") else null;
    }

    fn dupeTree(a: std.mem.Allocator, xs: []const TreeNode) []const TreeNode {
        const out = a.alloc(TreeNode, xs.len) catch @panic("out of memory");
        for (xs, out) |x, *o| o.* = .{
            .text = a.dupe(u8, x.text) catch @panic("out of memory"),
            .icon = dupeOpt(a, x.icon),
            .expanded = x.expanded,
            .disabled = x.disabled,
            .checked = x.checked,
            .header = x.header,
            .unrealized = x.unrealized,
            .children = dupeTree(a, x.children),
        };
        return out;
    }

    fn dupe(self: Model, a: std.mem.Allocator) Model {
        switch (self) {
            .strings => |xs| {
                const out = a.alloc([]const u8, xs.len) catch @panic("out of memory");
                for (xs, out) |x, *o| o.* = a.dupe(u8, x) catch @panic("out of memory");
                return .{ .strings = out };
            },
            .tabs => |xs| {
                const out = a.alloc(Tab, xs.len) catch @panic("out of memory");
                for (xs, out) |x, *o| o.* = .{ .icon = dupeOpt(a, x.icon), .label = a.dupe(u8, x.label) catch @panic("out of memory"), .closable = x.closable };
                return .{ .tabs = out };
            },
            .selector => |xs| {
                const out = a.alloc(SelectorItem, xs.len) catch @panic("out of memory");
                for (xs, out) |x, *o| o.* = .{ .icon = dupeOpt(a, x.icon), .text = a.dupe(u8, x.text) catch @panic("out of memory"), .disabled = x.disabled };
                return .{ .selector = out };
            },
            .segments => |xs| {
                const out = a.alloc(Segment, xs.len) catch @panic("out of memory");
                for (xs, out) |x, *o| o.* = .{ .text = dupeOpt(a, x.text), .icon = dupeOpt(a, x.icon), .tip = dupeOpt(a, x.tip), .disabled = x.disabled };
                return .{ .segments = out };
            },
            .nav => |n| {
                const out = a.alloc(NavEntry, n.items.len) catch @panic("out of memory");
                for (n.items, out) |x, *o| {
                    o.* = x;
                    o.icon = dupeOpt(a, x.icon);
                    o.label = dupeOpt(a, x.label);
                    if (o.badge) |*b| b.icon = dupeOpt(a, b.icon);
                }
                return .{ .nav = .{ .items = out, .titlebar = n.titlebar, .title = dupeOpt(a, n.title) } };
            },
            .tree => |xs| return .{ .tree = dupeTree(a, xs) },
        }
    }

    fn freeOpt(a: std.mem.Allocator, s: ?[]const u8) void {
        if (s) |v| a.free(v);
    }

    fn freeTree(a: std.mem.Allocator, xs: []const TreeNode) void {
        for (xs) |x| {
            a.free(x.text);
            freeOpt(a, x.icon);
            freeTree(a, x.children);
        }
        a.free(xs);
    }

    fn free(self: Model, a: std.mem.Allocator) void {
        switch (self) {
            .strings => |xs| {
                for (xs) |x| a.free(x);
                a.free(xs);
            },
            .tabs => |xs| {
                for (xs) |x| {
                    freeOpt(a, x.icon);
                    a.free(x.label);
                }
                a.free(xs);
            },
            .selector => |xs| {
                for (xs) |x| {
                    freeOpt(a, x.icon);
                    a.free(x.text);
                }
                a.free(xs);
            },
            .segments => |xs| {
                for (xs) |x| {
                    freeOpt(a, x.text);
                    freeOpt(a, x.icon);
                    freeOpt(a, x.tip);
                }
                a.free(xs);
            },
            .nav => |n| {
                for (n.items) |x| {
                    if (x.badge) |b| freeOpt(a, b.icon);
                    freeOpt(a, x.icon);
                    freeOpt(a, x.label);
                }
                a.free(n.items);
                freeOpt(a, n.title);
            },
            .tree => |xs| freeTree(a, xs),
        }
    }

    fn zstr(a: std.mem.Allocator, s: ?[]const u8) [*c]const u8 {
        const v = s orelse return null;
        return (a.dupeSentinel(u8, v, 0) catch @panic("out of memory")).ptr;
    }

    fn treeDescs(a: std.mem.Allocator, xs: []const TreeNode) []c.XtkTreeNodeDesc {
        const arr = a.alloc(c.XtkTreeNodeDesc, xs.len) catch @panic("out of memory");
        for (xs, arr) |x, *o| {
            const sub_kids = treeDescs(a, x.children);
            o.* = std.mem.zeroes(c.XtkTreeNodeDesc);
            o.text = zstr(a, x.text);
            o.icon = zstr(a, x.icon);
            o.expanded = x.expanded;
            o.disabled = x.disabled;
            o.checked = x.checked;
            o.header = x.header;
            o.unrealized = x.unrealized;
            o.children = sub_kids.ptr;
            o.child_count = @intCast(sub_kids.len);
        }
        return arr;
    }

    fn apply(self: Model, a: std.mem.Allocator, txn: *c.XtkTxn, target: c.XtkNodeRef) bool {
        switch (self) {
            .strings => |xs| {
                const arr = a.alloc([*c]const u8, xs.len) catch @panic("out of memory");
                for (xs, arr) |x, *o| o.* = zstr(a, x);
                return c.xtk_txn_setitems(txn, target, arr.ptr, @intCast(arr.len));
            },
            .tabs => |xs| {
                const arr = a.alloc(c.XtkTabDesc, xs.len) catch @panic("out of memory");
                for (xs, arr) |x, *o| o.* = .{ .icon = zstr(a, x.icon), .label = zstr(a, x.label), .not_closable = !x.closable };
                return c.xtk_txn_settabs(txn, target, arr.ptr, @intCast(arr.len));
            },
            .selector => |xs| {
                const arr = a.alloc(c.XtkSelectorItem, xs.len) catch @panic("out of memory");
                for (xs, arr) |x, *o| o.* = .{ .text = zstr(a, x.text), .icon = zstr(a, x.icon), .disabled = x.disabled };
                return c.xtk_txn_setselitems(txn, target, arr.ptr, @intCast(arr.len));
            },
            .segments => |xs| {
                const arr = a.alloc(c.XtkSegmentedItem, xs.len) catch @panic("out of memory");
                for (xs, arr) |x, *o| o.* = .{ .text = zstr(a, x.text), .icon = zstr(a, x.icon), .tip = zstr(a, x.tip), .disabled = x.disabled };
                return c.xtk_txn_setsegitems(txn, target, arr.ptr, @intCast(arr.len));
            },
            .nav => |n| {
                const arr = a.alloc(c.XtkNavItemDesc, n.items.len) catch @panic("out of memory");
                for (n.items, arr) |x, *o| {
                    o.* = std.mem.zeroes(c.XtkNavItemDesc);
                    o.kind = @intCast(x.kind);
                    o.icon = zstr(a, x.icon);
                    o.label = zstr(a, x.label);
                    o.expanded = x.expanded;
                    o.unrealized = x.unrealized;
                    if (x.badge) |b| {
                        o.has_badge = true;
                        o.badge_mode = @intCast(b.mode);
                        o.badge_value = b.value;
                        o.badge_icon = zstr(a, b.icon);
                    }
                }
                var desc = std.mem.zeroes(c.XtkNavDesc);
                desc.items = arr.ptr;
                desc.nitem = @intCast(arr.len);
                desc.window_title_bar = n.titlebar;
                desc.app_title = zstr(a, n.title);
                return c.xtk_txn_setnav(txn, target, &desc);
            },
            .tree => |xs| {
                const roots = treeDescs(a, xs);
                var desc = std.mem.zeroes(c.XtkTreeDesc);
                desc.roots = roots.ptr;
                desc.nroot = @intCast(roots.len);
                return c.xtk_txn_settree(txn, target, &desc);
            },
        }
    }
};

fn Prop() type {
    return struct { id: u32, value: Value };
}

fn Hook(comptime A: type) type {
    return struct { event: u32, handler: Handler(A.Msg) };
}

fn ItemSrc(comptime A: type) type {
    return struct { count: usize, ctx: ?*const anyopaque = null, item: *const fn (*Ui(A), ?*const anyopaque, usize) El };
}

fn GroupSrc(comptime A: type) type {
    return struct { counts: []const i32, header: *const fn (*Ui(A), usize) El };
}

fn MemoSrc(comptime A: type) type {
    return struct { key: u64, rev: ?u64, ctx: *const anyopaque, build: *const fn (*Ui(A), *const anyopaque) El };
}

fn ElData(comptime A: type) type {
    return struct {
        ty: u32,
        key: ?u64 = null,
        props: std.ArrayList(Prop()) = .empty,
        handlers: std.ArrayList(Hook(A)) = .empty,
        kids: std.ArrayList(usize) = .empty,
        items: ?ItemSrc(A) = null,
        groups: ?GroupSrc(A) = null,
        memo: ?MemoSrc(A) = null,
        model: ?Model = null,
        focus: ?u64 = null,
    };
}

pub fn Ui(comptime A: type) type {
    return struct {
        pub const App = A;
        pub const Msg = A.Msg;
        model: *const A,
        arena: std.mem.Allocator,
        els: std.ArrayList(ElData(A)) = .empty,

        const Self = @This();

        pub fn root(self: *Self) *Self {
            return self;
        }

        pub fn lift(m: Msg) A.Msg {
            return m;
        }

        pub fn fmt(self: *Self, comptime f: []const u8, args: anytype) []const u8 {
            return std.fmt.allocPrint(self.arena, f, args) catch @panic("out of memory");
        }

        pub fn alloc(self: *Self, comptime T: type, n: usize) []T {
            return self.arena.alloc(T, n) catch @panic("out of memory");
        }

        pub fn el(self: *Self, ty: c_int, module: *const c.FluxControlModule) El {
            c.flux_controls_use(module);
            self.els.append(self.arena, .{ .ty = @intCast(ty) }) catch @panic("out of memory");
            return .{ .id = self.els.items.len - 1 };
        }

        fn data(self: *Self, id: usize) *ElData(A) {
            return &self.els.items[id];
        }

        fn set(self: *Self, e: El, id: c_int, value: Value) void {
            const d = self.data(e.id);
            for (d.props.items) |*p| if (p.id == id) {
                p.value = value;
                return;
            };
            d.props.append(self.arena, .{ .id = @intCast(id), .value = value }) catch @panic("out of memory");
        }

        fn hook(self: *Self, e: El, event: c_int, handler: Handler(A.Msg)) void {
            const d = self.data(e.id);
            for (d.handlers.items) |*h| if (h.event == event) {
                h.handler = handler;
                return;
            };
            d.handlers.append(self.arena, .{ .event = @intCast(event), .handler = handler }) catch @panic("out of memory");
        }

        fn kid(self: *Self, e: El, k: El) void {
            self.data(e.id).kids.append(self.arena, k.id) catch @panic("out of memory");
        }
    };
}

pub fn Scope(comptime A: type, comptime M: type, comptime liftFn: fn (M) A.Msg) type {
    return struct {
        pub const App = A;
        pub const Msg = M;
        r: *Ui(A),

        pub fn root(self: @This()) *Ui(A) {
            return self.r;
        }

        pub fn lift(m: M) A.Msg {
            return liftFn(m);
        }

        pub fn fmt(self: @This(), comptime f: []const u8, args: anytype) []const u8 {
            return self.r.fmt(f, args);
        }

        pub fn alloc(self: @This(), comptime T: type, n: usize) []T {
            return self.r.alloc(T, n);
        }
    };
}

fn UiOf(comptime U: type) type {
    return switch (@typeInfo(U)) {
        .pointer => |p| p.child,
        else => U,
    };
}

fn MapType(comptime U: type, comptime f: anytype) type {
    const Parent = UiOf(U);
    const Sub = @typeInfo(@TypeOf(f)).@"fn".param_types[0].?;
    const L = struct {
        fn lift(m: Sub) Parent.App.Msg {
            return Parent.lift(f(m));
        }
    };
    return Scope(Parent.App, Sub, L.lift);
}

pub fn map(ui: anytype, comptime f: anytype) MapType(@TypeOf(ui), f) {
    return .{ .r = ui.root() };
}

fn rebuild(comptime U: type, r: *Ui(UiOf(U).App)) U {
    return if (U == *Ui(UiOf(U).App)) r else .{ .r = r };
}

pub fn navIndex(v: anytype) c_int {
    return switch (@typeInfo(@TypeOf(v))) {
        .@"enum" => @intCast(@backingInt(v)),
        else => @intCast(v),
    };
}

pub fn keyOf(k: anytype) u64 {
    const K = @TypeOf(k);
    return switch (@typeInfo(K)) {
        .int, .comptime_int => @bitCast(@as(i64, @intCast(k))),
        .pointer => std.hash.Wyhash.hash(0, k),
        else => blk: {
            var h = std.hash.Wyhash.init(0);
            std.hash.autoHash(&h, k);
            break :blk h.final();
        },
    };
}

fn lazy(ui: anytype, key: u64, rev: ?u64, ctx: anytype, comptime builder: anytype) El {
    const U = @TypeOf(ui);
    const A = UiOf(U).App;
    const r = ui.root();
    const C = @TypeOf(ctx);
    const slot = r.arena.create(C) catch @panic("out of memory");
    slot.* = ctx;
    const W = struct {
        fn call(root: *Ui(A), p: *const anyopaque) El {
            const cp: *const C = @ptrCast(@alignCast(p));
            return builder(cp.*, rebuild(U, root));
        }
    };
    const e = r.el(0, &c.flux_ctrl_container);
    r.data(e.id).memo = .{ .key = key, .rev = rev, .ctx = slot, .build = &W.call };
    return e;
}

pub fn memo(ui: anytype, key: anytype, rev: anytype, ctx: anytype, comptime builder: anytype) El {
    return lazy(ui, keyOf(key), keyOf(rev), ctx, builder);
}

pub fn static(ui: anytype, key: anytype, ctx: anytype, comptime builder: anytype) El {
    return lazy(ui, keyOf(key), 0, ctx, builder);
}

pub fn region(ui: anytype, key: anytype, ctx: anytype, comptime builder: anytype) El {
    return lazy(ui, keyOf(key), null, ctx, builder);
}

var regions_lock: std.atomic.Mutex = .unlocked;

fn lockRegions() void {
    while (!regions_lock.tryLock()) std.atomic.spinLoopHint();
}
var regions: std.AutoHashMapUnmanaged(u64, u64) = .empty;
var invalid = std.atomic.Value(bool).init(false);
var live_app = std.atomic.Value(?*c.FluxApp).init(null);

fn redrawCb(ctx: ?*anyopaque) callconv(.c) void {
    c.flux_app_redraw(@ptrCast(@alignCast(ctx)));
}

pub const allocator = gpa;

pub const Str = struct {
    buf: std.ArrayList(u8) = .empty,

    pub fn set(self: *Str, text: []const u8) void {
        self.buf.clearRetainingCapacity();
        self.buf.appendSlice(gpa, text) catch {};
    }

    pub fn get(self: *const Str) []const u8 {
        return self.buf.items;
    }
};

pub fn compose(comptime pages: type) type {
    const names = @typeInfo(pages).@"struct".decl_names;
    return struct {
        pub const State = blk: {
            var types: [names.len]type = undefined;
            var attrs: [names.len]std.lang.Type.Struct.FieldAttributes = undefined;
            for (names, &types, &attrs) |n, *t, *a| {
                const T = @field(pages, n).State;
                const init: T = .{};
                t.* = T;
                a.* = .{ .default_value_ptr = &init };
            }
            break :blk @Struct(.auto, null, names, &types, &attrs);
        };

        pub const Msg = blk: {
            var types: [names.len]type = undefined;
            for (names, &types) |n, *t| t.* = if (@hasDecl(@field(pages, n), "Msg")) @field(pages, n).Msg else void;
            break :blk @Union(.auto, std.meta.DeclEnum(pages), names, &types, &@splat(.{}));
        };

        pub fn update(state: *State, msg: Msg) void {
            switch (msg) {
                inline else => |m, tag| {
                    if (@hasDecl(@field(pages, @tagName(tag)), "update")) @field(pages, @tagName(tag)).update(&@field(state, @tagName(tag)), m);
                },
            }
        }

        pub fn has(name: []const u8) bool {
            inline for (names) |n| if (std.mem.eql(u8, n, name)) return true;
            return false;
        }

        pub fn view(state: *const State, ui: anytype, name: []const u8, comptime lift: anytype) ?El {
            inline for (names) |n| if (std.mem.eql(u8, n, name)) return sub(state, ui, n, lift);
            return null;
        }

        pub fn sub(state: *const State, ui: anytype, comptime name: []const u8, comptime lift: anytype) El {
            const P = @field(pages, name);
            const PM = if (@hasDecl(P, "Msg")) P.Msg else void;
            const L = struct {
                fn f(m: PM) @typeInfo(@TypeOf(lift)).@"fn".return_type.? {
                    return lift(@unionInit(Msg, name, m));
                }
            };
            return P.view(&@field(state, name), map(ui, L.f));
        }
    };
}

pub fn currentWindow() ?*c.FluxWindow {
    const a = live_app.load(.acquire) orelse return null;
    return c.flux_app_window(a);
}

pub fn invalidate(key: anytype) bool {
    {
        lockRegions();
        defer regions_lock.unlock();
        const e = regions.getOrPut(gpa, keyOf(key)) catch return false;
        e.value_ptr.* = if (e.found_existing) e.value_ptr.* + 1 else 1;
    }
    invalid.store(true, .release);
    const a = live_app.load(.acquire) orelse return false;
    return c.flux_app_invoke(a, redrawCb, a);
}

fn regionRev(key: u64) u64 {
    lockRegions();
    defer regions_lock.unlock();
    return regions.get(key) orelse 0;
}

pub const Kind = enum { prop, bytes_prop, short, quad, a11y, event, key_event, virtual, groups, model, key, focus, children, menu, radio_header, radio_items };
pub const Pay = enum { none, bool, i32, f32, f64, str, query, rating, index_bool, range, ranges, scroll, move, date_range, key };
pub const ModelKind = enum { strings, tabs, selector, segments, nav_items, nav_titlebar, nav_title, tree };

pub fn PropOf(comptime id: c_int, comptime T: type) type {
    return struct {
        pub const kind: Kind = .prop;
        pub const pid = id;
        pub const Type = T;
    };
}

pub fn BytesPropOf(comptime id: c_int) type {
    return struct {
        pub const kind: Kind = .bytes_prop;
        pub const pid = id;
        pub const Type = []const u8;
    };
}

pub fn ShortOf(comptime ids: anytype) type {
    return struct {
        pub const kind: Kind = .short;
        pub const pids = ids;
    };
}

pub fn QuadOf(comptime ids: anytype) type {
    return struct {
        pub const kind: Kind = .quad;
        pub const pids = ids;
    };
}

pub fn A11yOf(comptime Fields: type) type {
    return struct {
        pub const kind: Kind = .a11y;
        pub const fields = Fields;
    };
}

pub fn EventOf(comptime id: c_int, comptime pay: Pay) type {
    return struct {
        pub const kind: Kind = .event;
        pub const eid = id;
        pub const payload = pay;
    };
}

pub fn KeyEventOf(comptime id: c_int, comptime EventType: type) type {
    return struct {
        pub const kind: Kind = .key_event;
        pub const eid = id;
        pub const Event = EventType;
    };
}

pub fn ModelOf(comptime which: ModelKind, comptime T: type) type {
    return struct {
        pub const kind: Kind = .model;
        pub const model = which;
        pub const Item = T;
    };
}

pub const Virtual = struct {
    pub const kind: Kind = .virtual;
};
pub const Groups = struct {
    pub const kind: Kind = .groups;
};
pub const Key = struct {
    pub const kind: Kind = .key;
};
pub const Focus = struct {
    pub const kind: Kind = .focus;
};
pub const Sep = struct {};
pub const sep: Sep = .{};

pub const Menu = struct {
    pub const kind: Kind = .menu;
};
pub const RadioHeader = struct {
    pub const kind: Kind = .radio_header;
};
pub const RadioItems = struct {
    pub const kind: Kind = .radio_items;
};

const MenuItemKind = @import("zxent.zig").MenuItemKind;

const MenuItemSchema = struct {
    pub const label = PropOf(c.XTK_PROP_TEXT, []const u8);
    pub const icon = PropOf(c.XTK_PROP_ICON, []const u8);
    pub const enabled = PropOf(c.XTK_PROP_ENABLED, bool);
    pub const accel = PropOf(c.XTK_PROP_ACCELERATOR_TEXT, []const u8);
    pub const menukind = PropOf(c.XTK_PROP_MENU_ITEM_KIND, MenuItemKind);
    pub const groupname = PropOf(c.XTK_PROP_GROUP_NAME, []const u8);
    pub const checked = PropOf(c.XTK_PROP_CHECKED, bool);
    pub const on_invoke = EventOf(c.XTK_EVENT_INVOKE, .none);
};

pub const Children = struct {
    pub const kind: Kind = .children;
};

fn num(comptime T: type, v: anytype) T {
    return switch (@typeInfo(@TypeOf(v))) {
        .int, .comptime_int => @floatFromInt(v),
        else => @floatCast(v),
    };
}

fn toValue(a: std.mem.Allocator, comptime T: type, v: anytype) Value {
    return switch (T) {
        f32 => .{ .f32 = num(f32, v) },
        f64 => .{ .f64 = num(f64, v) },
        i32 => .{ .i32 = @intCast(v) },
        bool => .{ .bool = v },
        []const u8 => .{ .str = v },
        []const SelRange => .{ .bytes = std.mem.sliceAsBytes(@as([]const SelRange, v)) },
        []const f32 => .{ .bytes = std.mem.sliceAsBytes(@as([]const f32, v)) },
        []const i32 => .{ .bytes = std.mem.sliceAsBytes(@as([]const i32, v)) },
        []const Density => .{ .bytes = Density.encode(a, v) },
        []const Point => .{ .bytes = std.mem.sliceAsBytes(@as([]const Point, v)) },
        LinearGrad => blk: {
            const g: LinearGrad = v;
            const raw: RawLinearGrad = .{ .x0 = g.x0, .y0 = g.y0, .x1 = g.x1, .y1 = g.y1, .s0 = g.s0, .s1 = g.s1, .c0 = dlColor(g.c0), .c1 = dlColor(g.c1) };
            break :blk .{ .bytes = a.dupe(u8, std.mem.asBytes(&raw)) catch @panic("out of memory") };
        },
        u32 => .{ .color = @intCast(v) },
        u64 => .{ .resource = @intCast(v) },
        else => .{ .enumeration = @intCast(@backingInt(@as(T, v))) },
    };
}

const EnumLiteral = @TypeOf(.x);

fn isStatic(comptime V: type) bool {
    return V == EnumLiteral or @typeInfo(V) == .@"fn";
}

fn staticHandler(comptime U: type, comptime pay: Pay, comptime value: anytype) Handler(UiOf(U).App.Msg) {
    const L = UiOf(U);
    const tag = @TypeOf(value) == EnumLiteral;
    if (pay == .none) {
        if (!tag) @compileError("events without a payload take a message, not a function");
        return .{ .value = L.lift(@as(L.Msg, value)) };
    }
    return switch (pay) {
        .none => unreachable,
        .bool => .{ .bool = &One(L, bool, value, tag).call },
        .i32 => .{ .i32 = &One(L, i32, value, tag).call },
        .f32 => .{ .f32 = &One(L, f32, value, tag).call },
        .f64 => .{ .f64 = &One(L, f64, value, tag).call },
        .str => .{ .str = &One(L, []const u8, value, tag).call },
        .scroll => .{ .scroll = &One(L, ScrollPos, value, tag).call },
        .query => .{ .query = &Two(L, []const u8, i32, value, tag).call },
        .rating => .{ .rating = &Two(L, f64, i32, value, tag).call },
        .index_bool => .{ .index_bool = &Two(L, i32, bool, value, tag).call },
        .range => .{ .range = &Two(L, f32, f32, value, tag).call },
        .ranges => .{ .ranges = &Two(L, []const SelRange, i32, value, tag).call },
        .move => .{ .move = &Two(L, i32, i32, value, tag).call },
        .date_range => .{ .date_range = &Two(L, i32, i32, value, tag).call },
        .key => unreachable,
    };
}

fn KeyHandler(comptime L: type, comptime Event: type, comptime value: anytype) Handler(L.App.Msg) {
    if (comptime @TypeOf(value) == EnumLiteral) {
        const W = struct {
            fn call(_: u32, _: u32) ?L.App.Msg {
                return L.lift(@as(L.Msg, value));
            }
        };
        return .{ .key = &W.call };
    }
    const W = struct {
        fn call(code: u32, mods: u32) ?L.App.Msg {
            const ev: Event = .{ .code = @fromBackingInt(@intCast(@as(c_int, @intCast(code)))), .mods = mods };
            const res = value(ev);
            return if (@typeInfo(@TypeOf(res)) == .optional) (if (res) |m| L.lift(m) else null) else L.lift(res);
        }
    };
    return .{ .key = &W.call };
}

fn checkPayload(comptime L: type, comptime value: anytype, comptime T: type) void {
    const V = @FieldType(L.Msg, @tagName(value));
    if (V != T) @compileError("message ." ++ @tagName(value) ++ " carries " ++ @typeName(V) ++ " but the event delivers " ++ @typeName(T) ++ "; to ignore the payload send a fixed message with @as(Msg, ." ++ @tagName(value) ++ ")");
}

fn One(comptime L: type, comptime T: type, comptime value: anytype, comptime tag: bool) type {
    if (tag) checkPayload(L, value, T);
    return struct {
        fn call(a: T) L.App.Msg {
            return L.lift(if (tag) @unionInit(L.Msg, @tagName(value), a) else value(a));
        }
    };
}

fn Two(comptime L: type, comptime T: type, comptime T2: type, comptime value: anytype, comptime tag: bool) type {
    return struct {
        fn call(a: T, b: T2) L.App.Msg {
            return L.lift(if (tag) @unionInit(L.Msg, @tagName(value), .{ a, b }) else value(a, b));
        }
    };
}

fn itemFn(comptime U: type, comptime row: anytype) *const fn (*Ui(UiOf(U).App), ?*const anyopaque, usize) El {
    const W = struct {
        fn call(r: *Ui(UiOf(U).App), _: ?*const anyopaque, i: usize) El {
            return row(rebuild(U, r), i);
        }
    };
    return &W.call;
}

fn itemCtxFn(comptime U: type, comptime Ctx: type, comptime row: anytype) *const fn (*Ui(UiOf(U).App), ?*const anyopaque, usize) El {
    const W = struct {
        fn call(r: *Ui(UiOf(U).App), p: ?*const anyopaque, i: usize) El {
            return row(rebuild(U, r), @as(*const Ctx, @ptrCast(@alignCast(p.?))), i);
        }
    };
    return &W.call;
}

fn groupFn(comptime U: type, comptime row: anytype) *const fn (*Ui(UiOf(U).App), usize) El {
    const W = struct {
        fn call(r: *Ui(UiOf(U).App), i: usize) El {
            return row(rebuild(U, r), i);
        }
    };
    return &W.call;
}

fn attach(r: anytype, e: El, list: anytype) void {
    const K = @TypeOf(list);
    if (K == El) return r.kid(e, list);
    if (K == ?El) return if (list) |k| r.kid(e, k);
    switch (@typeInfo(K)) {
        .@"struct" => inline for (list) |k| attach(r, e, k),
        else => for (list) |k| attach(r, e, k),
    }
}

fn navEntries(r: anytype, items: anytype) []const NavEntry {
    const out = r.arena.alloc(NavEntry, items.len) catch @panic("out of memory");
    for (items, out) |it, *o| o.* = .{
        .kind = @intCast(@backingInt(it.kind)),
        .icon = it.icon,
        .label = it.label,
        .expanded = it.expanded,
        .unrealized = it.unrealized,
        .badge = if (it.badge) |b| .{ .mode = @intCast(@backingInt(b.mode)), .value = b.value, .icon = b.icon } else null,
    };
    return out;
}

fn setModel(r: anytype, e: El, comptime D: type, value: anytype) void {
    const d = r.data(e.id);
    const nav: NavModel = if (d.model) |m| switch (m) {
        .nav => |n| n,
        else => .{},
    } else .{};
    const raw: Model = switch (D.model) {
        .strings => .{ .strings = @as([]const D.Item, value) },
        .tabs => .{ .tabs = @as([]const D.Item, value) },
        .selector => .{ .selector = @as([]const D.Item, value) },
        .segments => .{ .segments = @as([]const D.Item, value) },
        .nav_items => .{ .nav = .{ .items = navEntries(r, @as([]const D.Item, value)), .titlebar = nav.titlebar, .title = nav.title } },
        .nav_titlebar => .{ .nav = .{ .items = nav.items, .titlebar = @intCast(@backingInt(value)), .title = nav.title } },
        .nav_title => .{ .nav = .{ .items = nav.items, .titlebar = nav.titlebar, .title = value } },
        .tree => .{ .tree = @as([]const D.Item, value) },
    };
    d.model = if (D.model == .tree) raw.dupe(r.arena) else raw;
}

fn applyA11y(r: anytype, e: El, comptime Fields: type, value: anytype) void {
    inline for (@typeInfo(@TypeOf(value)).@"struct".field_names) |name| {
        if (!@hasDecl(Fields, name)) @compileError("no accessibility field '" ++ name ++ "'");
        const D = @field(Fields, name);
        r.set(e, D.pid, toValue(r.arena, D.Type, @field(value, name)));
    }
}

fn apply(ui: anytype, e: El, comptime D: type, value: anytype) void {
    switch (@typeInfo(@TypeOf(value))) {
        .null => return,
        .optional => return if (value) |v| apply(ui, e, D, v),
        else => {},
    }
    const U = @TypeOf(ui);
    const r = ui.root();
    switch (D.kind) {
        .prop => r.set(e, D.pid, toValue(r.arena, D.Type, value)),
        .bytes_prop => r.set(e, D.pid, .{ .bytes = value }),
        .short => inline for (D.pids) |id| r.set(e, id, .{ .f32 = num(f32, value) }),
        .quad => inline for (D.pids, 0..) |id, i| r.set(e, id, .{ .f32 = num(f32, value[i]) }),
        .a11y => applyA11y(r, e, D.fields, value),
        .event => r.hook(e, D.eid, if (comptime isStatic(@TypeOf(value))) staticHandler(U, D.payload, value) else .{ .value = UiOf(U).lift(value) }),
        .key_event => r.hook(e, D.eid, KeyHandler(UiOf(U), D.Event, value)),
        .virtual => {
            const info = @typeInfo(@TypeOf(value));
            if (comptime info != .@"struct") {
                r.data(e.id).items = .{ .count = 0, .item = itemFn(U, value) };
            } else if (comptime value.len == 2 and @typeInfo(@TypeOf(value[0])) == .pointer) {
                const ptr = value[0];
                const Ctx = std.meta.Child(@TypeOf(ptr));
                r.data(e.id).items = .{ .count = 0, .ctx = ptr, .item = itemCtxFn(U, Ctx, value[1]) };
            } else {
                if (r.data(e.id).ty != c.XTK_CTRL_TREE) {
                    r.set(e, c.XTK_PROP_ITEM_COUNT, .{ .i32 = @intCast(@min(value[0], std.math.maxInt(i32))) });
                }
                if (comptime value.len == 3) {
                    const ptr = value[1];
                    const Ctx = std.meta.Child(@TypeOf(ptr));
                    r.data(e.id).items = .{ .count = value[0], .ctx = ptr, .item = itemCtxFn(U, Ctx, value[2]) };
                } else {
                    r.data(e.id).items = .{ .count = value[0], .item = itemFn(U, value[1]) };
                }
            }
        },
        .groups => {
            const counts: []const i32 = value[0];
            r.set(e, c.XTK_PROP_GROUPS, .{ .bytes = std.mem.sliceAsBytes(counts) });
            r.data(e.id).groups = .{ .counts = counts, .header = groupFn(U, value[1]) };
        },
        .model => setModel(r, e, D, value),
        .key => r.data(e.id).key = keyOf(value),
        .focus => r.data(e.id).focus = keyOf(value),
        .children => attach(r, e, value),
        .menu => applyMenu(ui, e, value),
        .radio_header => {
            const t = r.el(c.XTK_CTRL_TEXT, &c.flux_ctrl_text);
            r.set(t, c.XTK_PROP_TEXT, .{ .str = value });
            r.kid(e, t);
        },
        .radio_items => for (value) |label| {
            const t = r.el(c.XTK_CTRL_RADIO, &c.flux_ctrl_radio);
            r.set(t, c.XTK_PROP_TEXT, .{ .str = label });
            r.kid(e, t);
        },
    }
}

fn applyMenu(ui: anytype, e: El, value: anytype) void {
    const r = ui.root();
    const fly = r.el(c.XTK_CTRL_MENUFLY, &c.flux_ctrl_menufly);
    inline for (value) |it| {
        const mi = r.el(c.XTK_CTRL_MENUITEM, &c.flux_ctrl_menuitem);
        if (@TypeOf(it) != Sep) {
            inline for (@typeInfo(@TypeOf(it)).@"struct".field_names) |name| {
                if (!@hasDecl(MenuItemSchema, name)) @compileError("menu item has no field '" ++ name ++ "'");
                apply(ui, mi, @field(MenuItemSchema, name), @field(it, name));
            }
        }
        r.kid(fly, mi);
    }
    r.kid(e, fly);
}

pub fn build(ui: anytype, comptime Schema: type, ty: c_int, module: *const c.FluxControlModule, opts: anytype) El {
    const e = ui.root().el(ty, module);
    const names = @typeInfo(@TypeOf(opts)).@"struct".field_names;
    inline for (names) |name| {
        if (!@hasDecl(Schema, name)) @compileError(@typeName(Schema) ++ " has no property or event '" ++ name ++ "'");
        if (@field(Schema, name).kind == .radio_header) apply(ui, e, @field(Schema, name), @field(opts, name));
    }
    inline for (names) |name| {
        if (@field(Schema, name).kind != .radio_header) apply(ui, e, @field(Schema, name), @field(opts, name));
    }
    return e;
}

pub fn primary(ui: anytype, e: El, id: c_int, text: []const u8) void {
    ui.root().set(e, id, .{ .str = text });
}

pub fn enumProp(ui: anytype, e: El, id: c_int, v: c_int) void {
    ui.root().set(e, id, .{ .enumeration = @intCast(v) });
}

pub fn boolProp(ui: anytype, e: El, id: c_int, v: bool) void {
    ui.root().set(e, id, .{ .bool = v });
}

pub fn kids(ui: anytype, e: El, children: anytype) El {
    attach(ui.root(), e, children);
    return e;
}

pub const Style = struct {
    bg: ?u32 = null,
    border: ?u32 = null,
    radius: ?f32 = null,
    border_w: ?f32 = null,
    opacity: ?f32 = null,
    tx: ?f32 = null,
    ty: ?f32 = null,
    sx: ?f32 = null,
    sy: ?f32 = null,
    rot: ?f32 = null,
};

pub fn styled(ui: anytype, e: El, s: Style) El {
    const r = ui.root();
    if (s.bg) |v| r.set(e, c.XTK_PROP_STYLE_BG, .{ .color = v });
    if (s.border) |v| r.set(e, c.XTK_PROP_STYLE_BORDER, .{ .color = v });
    if (s.radius) |v| r.set(e, c.XTK_PROP_STYLE_RADIUS, .{ .f32 = v });
    if (s.border_w) |v| r.set(e, c.XTK_PROP_STYLE_BORDER_W, .{ .f32 = v });
    if (s.opacity) |v| r.set(e, c.XTK_PROP_STYLE_OPACITY, .{ .f32 = v });
    if (s.tx) |v| r.set(e, c.XTK_PROP_STYLE_TX, .{ .f32 = v });
    if (s.ty) |v| r.set(e, c.XTK_PROP_STYLE_TY, .{ .f32 = v });
    if (s.sx) |v| r.set(e, c.XTK_PROP_STYLE_SX, .{ .f32 = v });
    if (s.sy) |v| r.set(e, c.XTK_PROP_STYLE_SY, .{ .f32 = v });
    if (s.rot) |v| r.set(e, c.XTK_PROP_STYLE_ROTATION, .{ .f32 = v });
    return e;
}

pub const MotionOpts = struct {
    implicit_mask: u32 = 0,
    opacity_dur: f32 = 0,
    transform_dur: f32 = 0,
    brush_dur: f32 = 0,
    enter_exit: ?c_int = null,
};

const MotionImplicitWire = extern struct {
    mask: u32,
    opacity_dur: f32,
    transform_dur: f32,
    brush_dur: f32,
};

pub fn motion(ui: anytype, e: El, m: MotionOpts) El {
    const r = ui.root();
    const wire = MotionImplicitWire{
        .mask = m.implicit_mask,
        .opacity_dur = m.opacity_dur,
        .transform_dur = m.transform_dur,
        .brush_dur = m.brush_dur,
    };
    const bytes = r.arena.dupe(u8, std.mem.asBytes(&wire)) catch @panic("out of memory");
    r.set(e, c.XTK_PROP_MOTION_IMPLICIT, .{ .bytes = bytes });
    if (m.enter_exit) |k| r.set(e, c.XTK_PROP_MOTION_ENTER_EXIT, .{ .enumeration = @intCast(k) });
    return e;
}

const ConnectedCfgWire = extern struct {
    kind: u32,
    shadow: u32,
    dip_x: f32,
    dip_y: f32,
    duration: f32,
};

pub fn connected(ui: anytype, e: El, key_name: []const u8, kind: c_int) El {
    const r = ui.root();
    const cw = ConnectedCfgWire{ .kind = @intCast(kind), .shadow = 1, .dip_x = 0, .dip_y = 0, .duration = 0 };
    const bytes = r.arena.dupe(u8, std.mem.asBytes(&cw)) catch @panic("out of memory");
    r.set(e, c.XTK_PROP_CONNECTED_CONFIG, .{ .bytes = bytes });
    r.set(e, c.XTK_PROP_CONNECTED_KEY, .{ .str = key_name });
    return e;
}

pub fn connectedCoord(ui: anytype, e: El, key_name: []const u8) El {
    ui.root().set(e, c.XTK_PROP_CONNECTED_COORD, .{ .str = key_name });
    return e;
}

pub const Theme = enum(c_int) {
    system = c.FLUX_THEME_SYSTEM,
    light = c.FLUX_THEME_LIGHT,
    dark = c.FLUX_THEME_DARK,
};

pub const Backdrop = enum(c_int) {
    none = c.FLUX_BACKDROP_NONE,
    mica = c.FLUX_BACKDROP_MICA,
    mica_alt = c.FLUX_BACKDROP_MICA_ALT,
    acrylic = c.FLUX_BACKDROP_ACRYLIC,
};

pub const Window = struct {
    title: []const u8 = "zxent",
    width: c_int = 960,
    height: c_int = 640,
    theme: Theme = .system,
    backdrop: Backdrop = .mica,
};

pub fn run(comptime A: type, window: Window, model: A) u8 {
    return Runtime(A).run(window, model);
}

pub fn app(comptime A: type, comptime window: Window, comptime initial: A) type {
    return struct {
        pub const Model = A;
        pub const Hot = hot.Module(A, initial, Runtime(A));

        pub fn run() u8 {
            return Runtime(A).run(window, initial);
        }

        pub fn runHot(comptime cfg: hot.Cfg) u8 {
            return hot.run(window.title, window.width, window.height, @intCast(@backingInt(window.theme)), @intCast(@backingInt(window.backdrop)), cfg);
        }
    };
}

fn Runtime(comptime A: type) type {
    const Msg = A.Msg;
    return struct {
        app: *A,
        queue: std.ArrayList(Msg) = .empty,
        spare: std.ArrayList(Msg) = .empty,
        flux: ?*c.FluxApp = null,
        dirty: bool = true,
        scene: c.XtkScene = undefined,
        root: c.XtkCtrl = 0,
        tree: ?*Node = null,
        resub: bool = false,
        texts: std.heap.ArenaAllocator = std.heap.ArenaAllocator.init(gpa),

        const Self = @This();
        pub const tree_types = .{ Node, Sub, Prop(), Hook(A), Value, Model };
        const Window_ = struct { first: i32, last: i32, lanes: i32 };
        const MemoKey = struct { key: u64, rev: u64 };

        pub const Node = struct {
            rt: *Self,
            ctrl: c.XtkCtrl = 0,
            local: ?c.XtkLocalId = null,
            ty: u32,
            key: ?u64,
            props: std.ArrayList(Prop()) = .empty,
            handlers: std.ArrayList(Hook(A)) = .empty,
            subs: std.ArrayList(Sub) = .empty,
            kids: std.ArrayList(*Node) = .empty,
            window: ?Window_ = null,
            echo: c.XtkChangeStamp = zero_stamp,
            user_events: u64 = 0,
            memo: ?MemoKey = null,
            model: ?Model = null,
            focus: ?u64 = null,
            owner: ?*Node = null,
            stale: bool = false,

            fn hasSub(n: *const Node, event: u32) bool {
                for (n.subs.items) |s| if (s.event == event) return true;
                return false;
            }

            fn target(n: *const Node) c.XtkNodeRef {
                return if (n.local) |l| localRef(l) else existing(n.ctrl);
            }

            fn destroy(n: *Node) void {
                for (n.kids.items) |k| k.destroy();
                for (n.props.items) |p| p.value.free();
                if (n.model) |m| m.free(gpa);
                n.props.deinit(gpa);
                n.handlers.deinit(gpa);
                n.subs.deinit(gpa);
                n.kids.deinit(gpa);
                gpa.destroy(n);
            }

            fn markStale(n: *Node) void {
                var cur: ?*Node = n;
                while (cur) |x| : (cur = x.owner) x.stale = true;
            }
        };

        const Sub = struct { event: u32, pending: bool, token: c.XtkSubRef = 0, id: c.XtkSubId = 0 };

        fn existing(ctrl: c.XtkCtrl) c.XtkNodeRef {
            var r = std.mem.zeroes(c.XtkNodeRef);
            r.kind = c.XTK_REF_EXISTING;
            r.u.existing = ctrl;
            return r;
        }

        fn localRef(id: c.XtkLocalId) c.XtkNodeRef {
            var r = std.mem.zeroes(c.XtkNodeRef);
            r.kind = c.XTK_REF_LOCAL;
            r.u.local = id;
            return r;
        }

        fn none() c.XtkNodeRef {
            return std.mem.zeroes(c.XtkNodeRef);
        }

        fn wake(self: *Self) void {
            if (self.flux) |f| c.flux_app_redraw(f);
        }

        fn trampoline(arg: ?*anyopaque, event: [*c]const c.XtkEvent) callconv(.c) u32 {
            const node: *Node = @ptrCast(@alignCast(arg.?));
            const ev: *const c.XtkEvent = @ptrCast(event);
            const self = node.rt;
            if (ev.id == c.XTK_EVENT_REALIZE) {
                const w = ev.payload.u.window;
                node.window = .{ .first = w.first, .last = w.last, .lanes = w.lanes };
                node.markStale();
                self.dirty = true;
                self.wake();
                return c.XTK_EVENT_HANDLED;
            }
            if (ev.change.revision > node.echo.revision) node.echo = ev.change;
            if (ev.cause == c.XTK_EVENT_CAUSE_USER and ev.id < 64) node.user_events |= @as(u64, 1) << @intCast(ev.id);
            for (node.handlers.items) |h| if (h.event == ev.id) {
                if (h.handler == .key) {
                    const k = ev.payload.u.key;
                    const maybe = h.handler.key(k.code, k.mods);
                    if (maybe) |msg| {
                        self.queue.append(gpa, msg) catch return c.XTK_EVENT_CONTINUE;
                        self.wake();
                        return c.XTK_EVENT_HANDLED | c.XTK_EVENT_PREVENT_DEFAULT | c.XTK_EVENT_STOP_PROPAGATION;
                    }
                    return c.XTK_EVENT_CONTINUE;
                }
                self.queue.append(gpa, h.handler.make(&ev.payload, self.texts.allocator())) catch return c.XTK_EVENT_CONTINUE;
                self.wake();
                return c.XTK_EVENT_HANDLED;
            };
            return c.XTK_EVENT_CONTINUE;
        }

        const Recon = struct {
            rt: *Self,
            ui: *Ui(A),
            txn: *c.XtkTxn,
            graveyard: std.ArrayList(*Node) = .empty,
            owner: ?*Node = null,
            focus: ?c.XtkNodeRef = null,

            fn propF32(props: []const Prop(), id: c_int, fallback: f32) f32 {
                for (props) |p| if (p.id == id and p.value == .f32 and p.value.f32 > 0) return p.value.f32;
                return fallback;
            }

            const ListPos = struct { group: i32, item: i32 };

            fn listRow(counts: []const i32, row: i32) ListPos {
                var r_idx = row;
                var item: i32 = 0;
                for (counts, 0..) |raw, g| {
                    const size: i32 = @max(raw, 0);
                    if (r_idx == 0) return .{ .group = @intCast(g), .item = -1 };
                    if (r_idx <= size) return .{ .group = @intCast(g), .item = item + r_idx - 1 };
                    r_idx -= 1 + size;
                    item += size;
                }
                return .{ .group = -1, .item = r_idx + item };
            }

            fn groupTotal(counts: []const i32) i32 {
                var total: i32 = 0;
                for (counts) |raw| total += @max(raw, 0);
                return total;
            }

            fn realizeHeader(r: *Recon, id: usize, g: GroupSrc(A), group: i32) void {
                const head = r.ui.el(c.XTK_CTRL_GROUPHEADER, &c.flux_ctrl_groupheader);
                r.ui.data(head.id).key = (@as(u64, 1) << 62) | @as(u64, @intCast(group));
                r.ui.kid(head, g.header(r.ui, @intCast(group)));
                r.ui.kid(.{ .id = id }, head);
            }

            fn treeFlatCount(xs: []const TreeNode) i32 {
                var n: i32 = 0;
                for (xs) |x| {
                    n += 1;
                    if (x.expanded and x.children.len > 0) n += treeFlatCount(x.children);
                }
                return n;
            }

            fn realizeItem(r: *Recon, id: usize, is_tree: bool, it: ItemSrc(A), row_idx: i32, item_idx: i32, span: usize) void {
                const row = if (is_tree) r.ui.el(c.XTK_CTRL_TREEITEM, &c.flux_ctrl_treeitem) else r.ui.el(c.XTK_CTRL_LISTITEM, &c.flux_ctrl_listitem);
                r.ui.data(row.id).key = @as(usize, @intCast(row_idx)) % span;
                r.ui.kid(row, it.item(r.ui, it.ctx, @intCast(item_idx)));
                r.ui.kid(.{ .id = id }, row);
            }

            fn realize(r: *Recon, id: usize, window: ?Window_) void {
                const d = r.ui.data(id);
                const it = d.items orelse return;
                const is_tree = d.ty == c.XTK_CTRL_TREE;
                const grp = if (is_tree) null else d.groups;
                const total_items: i32 = if (is_tree) (if (d.model) |m| switch (m) {
                    .tree => |xs| treeFlatCount(xs),
                    else => 0,
                } else 0) else if (grp) |g| blk: {
                    const n = groupTotal(g.counts);
                    r.ui.set(.{ .id = id }, c.XTK_PROP_ITEM_COUNT, .{ .i32 = n });
                    break :blk n;
                } else @intCast(@min(it.count, std.math.maxInt(i32)));
                const count: i32 = if (grp) |g| total_items + @as(i32, @intCast(g.counts.len)) else total_items;
                if (count <= 0) {
                    r.ui.set(.{ .id = id }, c.XTK_PROP_REALIZED_FIRST, .{ .i32 = 0 });
                    return;
                }
                const rows: i32 = @intFromFloat(@ceil(propF32(d.props.items, c.XTK_PROP_HEIGHT, 600) /
                    propF32(d.props.items, c.XTK_PROP_ITEM_HEIGHT, 40)));
                const w = window orelse Window_{ .first = 0, .last = rows + 3, .lanes = 1 };
                var first = w.first;
                var last = w.last;
                if (last >= count) {
                    const span_w = last - first;
                    last = count - 1;
                    first = @max(last - span_w, 0);
                    if (grp == null) first -= @rem(first, @max(w.lanes, 1));
                }
                first = @max(first, 0);
                r.ui.set(.{ .id = id }, c.XTK_PROP_REALIZED_FIRST, .{ .i32 = first });
                const span: usize = @intCast(@max(last - first + 1, 1));
                if (grp) |g| {
                    const at = listRow(g.counts, first);
                    if (at.item >= 0) r.realizeHeader(id, g, at.group);
                }
                var i = first;
                while (i <= last) : (i += 1) {
                    if (grp) |g| {
                        const at = listRow(g.counts, i);
                        if (at.item < 0) r.realizeHeader(id, g, at.group) else r.realizeItem(id, false, it, i, at.item, span);
                    } else r.realizeItem(id, is_tree, it, i, i, span);
                }
            }

            fn wanted(d: *const ElData(A), event: u32) bool {
                if (event == c.XTK_EVENT_REALIZE) return d.items != null;
                for (d.handlers.items) |h| if (h.event == event) return true;
                return false;
            }

            fn subscribe(r: *Recon, node: *Node, target: c.XtkNodeRef, event: u32) void {
                const phases: u32 = if (event == c.XTK_EVENT_KEY_DOWN or event == c.XTK_EVENT_KEY_UP)
                    c.XTK_EVENT_PHASE_MASK_TARGET | c.XTK_EVENT_PHASE_MASK_BUBBLE
                else
                    c.XTK_EVENT_PHASE_MASK_TARGET;
                const token = c.xtk_txn_on(r.txn, target, event, phases, trampoline, node);
                if (token == std.math.maxInt(u32)) @panic("subscribe failed");
                node.subs.append(gpa, .{ .event = event, .pending = true, .token = token }) catch @panic("out of memory");
            }

            fn subscribeAll(r: *Recon, node: *Node, d: *const ElData(A)) void {
                for (d.handlers.items) |h| {
                    if (!node.hasSub(h.event)) r.subscribe(node, node.target(), h.event);
                }
                if (d.items != null and !node.hasSub(c.XTK_EVENT_REALIZE)) r.subscribe(node, node.target(), c.XTK_EVENT_REALIZE);
            }

            fn takeHandlers(node: *Node, d: *const ElData(A)) void {
                node.handlers.clearRetainingCapacity();
                node.handlers.appendSlice(gpa, d.handlers.items) catch @panic("out of memory");
            }

            fn reuse(old: []Prop(), p: Prop()) Value {
                for (old) |*o| if (o.id == p.id and o.value.same(p.value)) {
                    const v = o.value;
                    o.value = .{ .bool = false };
                    return v;
                };
                return p.value.dupe() catch @panic("out of memory");
            }

            fn storeProps(node: *Node, d: *const ElData(A)) void {
                var next: std.ArrayList(Prop()) = .empty;
                next.ensureTotalCapacity(gpa, d.props.items.len) catch @panic("out of memory");
                for (d.props.items) |p| next.appendAssumeCapacity(.{ .id = p.id, .value = reuse(node.props.items, p) });
                for (node.props.items) |p| p.value.free();
                node.props.deinit(gpa);
                node.props = next;
            }

            fn applyModel(r: *Recon, m: Model, target: c.XtkNodeRef) void {
                if (!m.apply(r.ui.arena, r.txn, target)) @panic("set items failed");
            }

            fn create(r: *Recon, id: usize, parent: c.XtkNodeRef, before: c.XtkNodeRef, memo_key: ?MemoKey) *Node {
                r.realize(id, null);
                const d = r.ui.data(id);
                var patches: std.ArrayList(c.XtkPropPatch) = .empty;
                defer patches.deinit(gpa);
                for (d.props.items) |p| {
                    patches.append(gpa, .{ .id = p.id, .value = p.value.toC(), .change = zero_stamp }) catch @panic("out of memory");
                }
                const local = c.xtk_txn_create(r.txn, d.ty, parent, before, patches.items.ptr, @intCast(patches.items.len));
                if (local == std.math.maxInt(u32)) @panic("create failed");
                const node = gpa.create(Node) catch @panic("out of memory");
                node.* = .{ .rt = r.rt, .local = local, .ty = d.ty, .key = d.key, .memo = memo_key, .focus = d.focus, .owner = r.owner };
                if (d.model) |m| {
                    r.applyModel(m, localRef(local));
                    node.model = m.dupe(gpa);
                }
                if (d.focus != null) r.focus = localRef(local);
                storeProps(node, d);
                takeHandlers(node, d);
                r.subscribeAll(node, d);
                const saved = r.owner;
                if (memo_key != null) r.owner = node;
                defer r.owner = saved;
                for (r.ui.data(id).kids.items) |k| {
                    node.kids.append(gpa, r.place(null, k, localRef(local), none()).node) catch @panic("out of memory");
                }
                return node;
            }

            fn set(r: *Recon, ctrl: c.XtkCtrl, id: u32, v: Value, stamp: c.XtkChangeStamp) void {
                if (!c.xtk_txn_set(r.txn, existing(ctrl), id, v.toC(), stamp)) @panic("set failed");
            }

            const Forced = struct { ids: [64 * c.XTK_MIRROR_MAX]c.XtkPropertyId = undefined, len: usize = 0 };

            fn forcedIds(node: *Node) Forced {
                var f: Forced = .{};
                var e: u32 = 1;
                while (e < 64) : (e += 1) {
                    if (node.user_events & (@as(u64, 1) << @intCast(e)) == 0) continue;
                    var out: [c.XTK_MIRROR_MAX]c.XtkPropertyId = undefined;
                    const n = c.xtk_catalog_mirrors(node.ty, e, &out);
                    @memcpy(f.ids[f.len..][0..n], out[0..n]);
                    f.len += n;
                }
                return f;
            }

            fn has(ids: []const c.XtkPropertyId, id: u32) bool {
                for (ids) |m| if (m == id) return true;
                return false;
            }

            fn stored(props: []const Prop(), p: Prop()) bool {
                for (props) |o| if (o.id == p.id) return o.value.same(p.value);
                return false;
            }

            fn present(props: []const Prop(), id: u32) bool {
                for (props) |p| if (p.id == id) return true;
                return false;
            }

            fn diffProps(r: *Recon, node: *Node, d: *const ElData(A)) bool {
                const f = forcedIds(node);
                var changed = d.props.items.len != node.props.items.len;
                for (d.props.items) |p| {
                    const same = stored(node.props.items, p);
                    changed = changed or !same;
                    if (same and !has(f.ids[0..f.len], p.id)) continue;
                    r.set(node.ctrl, p.id, p.value, node.echo);
                }
                for (node.props.items) |o| {
                    if (present(d.props.items, o.id)) continue;
                    r.set(node.ctrl, o.id, o.value.reset(o.id, node.ty), zero_stamp);
                }
                node.user_events = 0;
                return changed;
            }

            fn diffModel(r: *Recon, node: *Node, d: *const ElData(A)) void {
                const next = d.model;
                if (next == null and node.model == null) return;
                if (next != null and node.model != null and Model.eql(next.?, node.model.?)) return;
                r.applyModel(next orelse node.model.?.empty(), existing(node.ctrl));
                if (node.model) |m| m.free(gpa);
                node.model = if (next) |m| m.dupe(gpa) else null;
            }

            fn diffSubs(r: *Recon, node: *Node, d: *const ElData(A)) void {
                if (r.rt.resub) {
                    for (node.subs.items) |s| if (!s.pending) {
                        _ = c.xtk_txn_off(r.txn, s.id);
                    };
                    node.subs.clearRetainingCapacity();
                }
                var i: usize = 0;
                while (i < node.subs.items.len) {
                    const s = node.subs.items[i];
                    if (wanted(d, s.event)) {
                        i += 1;
                        continue;
                    }
                    if (!s.pending) _ = c.xtk_txn_off(r.txn, s.id);
                    _ = node.subs.swapRemove(i);
                }
                r.subscribeAll(node, d);
            }

            fn update(r: *Recon, node: *Node, id: usize, memo_key: ?MemoKey) void {
                r.realize(id, node.window);
                const d = r.ui.data(id);
                if (memo_key != null) node.stale = false;
                const changed = r.diffProps(node, d);
                r.diffModel(node, d);
                if (d.focus != null and d.focus != node.focus) r.focus = existing(node.ctrl);
                node.focus = d.focus;
                takeHandlers(node, d);
                r.diffSubs(node, d);
                if (changed) storeProps(node, d);
                node.key = d.key;
                node.memo = memo_key;
                const saved = r.owner;
                if (memo_key != null) r.owner = node;
                defer r.owner = saved;
                const old = node.kids;
                node.kids = .empty;
                r.kids(old, r.ui.data(id).kids.items, existing(node.ctrl), &node.kids);
            }

            const Slot = struct { memo: bool, key: u64, ty: u32 };

            fn keyed(old: []const *Node) std.AutoHashMapUnmanaged(Slot, usize) {
                var index: std.AutoHashMapUnmanaged(Slot, usize) = .empty;
                for (old, 0..) |n, j| {
                    const slot: Slot = if (n.memo) |m| .{ .memo = true, .key = m.key, .ty = 0 } else if (n.key) |k| .{ .memo = false, .key = k, .ty = n.ty } else continue;
                    index.put(gpa, slot, j) catch @panic("out of memory");
                }
                return index;
            }

            fn plain(n: *const Node) bool {
                return n.memo == null and n.key == null;
            }

            fn nextUnkeyed(old: []const *Node, cursor: usize) usize {
                var i = cursor;
                while (i < old.len and !plain(old[i])) i += 1;
                return i;
            }

            fn match(r: *Recon, old: []const *Node, new: []const usize, out: []?usize) void {
                var index = keyed(old);
                defer index.deinit(gpa);
                var cursor = nextUnkeyed(old, 0);
                for (new, 0..) |id, i| {
                    const d = r.ui.data(id);
                    if (d.memo) |m| {
                        out[i] = if (index.fetchRemove(.{ .memo = true, .key = m.key, .ty = 0 })) |kv| kv.value else null;
                        continue;
                    }
                    if (d.key) |k| {
                        out[i] = if (index.fetchRemove(.{ .memo = false, .key = k, .ty = d.ty })) |kv| kv.value else null;
                        continue;
                    }
                    out[i] = if (cursor < old.len and old[cursor].ty == d.ty) cursor else null;
                    if (cursor < old.len) cursor = nextUnkeyed(old, cursor + 1);
                }
            }

            fn tailPos(tails: []const usize, assign: []const ?usize, v: usize) usize {
                var lo: usize = 0;
                var hi = tails.len;
                while (lo < hi) {
                    const mid = (lo + hi) / 2;
                    if (assign[tails[mid]].? < v) lo = mid + 1 else hi = mid;
                }
                return lo;
            }

            fn stays(assign: []const ?usize) []bool {
                const none_ix = std.math.maxInt(usize);
                const keep = gpa.alloc(bool, assign.len) catch @panic("out of memory");
                @memset(keep, false);
                const prev = gpa.alloc(usize, assign.len) catch @panic("out of memory");
                defer gpa.free(prev);
                const tails = gpa.alloc(usize, assign.len) catch @panic("out of memory");
                defer gpa.free(tails);
                var len: usize = 0;
                for (assign, 0..) |a, i| {
                    const v = a orelse continue;
                    const pos = tailPos(tails[0..len], assign, v);
                    prev[i] = if (pos > 0) tails[pos - 1] else none_ix;
                    tails[pos] = i;
                    if (pos == len) len += 1;
                }
                var cur = if (len > 0) tails[len - 1] else none_ix;
                while (cur != none_ix) : (cur = prev[cur]) keep[cur] = true;
                return keep;
            }

            const Placed = struct { node: *Node, reused: bool };

            fn adopt(r: *Recon, prev: ?*Node, id: usize, parent: c.XtkNodeRef, before: c.XtkNodeRef, memo_key: ?MemoKey) Placed {
                if (prev) |n| if (n.ty == r.ui.data(id).ty) {
                    r.update(n, id, memo_key);
                    return .{ .node = n, .reused = true };
                };
                return .{ .node = r.create(id, parent, before, memo_key), .reused = false };
            }

            fn unwrap(r: *Recon, start: usize) usize {
                var id = start;
                while (r.ui.data(id).memo) |m| id = m.build(r.ui, m.ctx).id;
                return id;
            }

            fn place(r: *Recon, prev: ?*Node, id: usize, parent: c.XtkNodeRef, before: c.XtkNodeRef) Placed {
                const m = r.ui.data(id).memo orelse return r.adopt(prev, id, parent, before, null);
                const key: MemoKey = .{ .key = m.key, .rev = m.rev orelse regionRev(m.key) };
                if (prev) |n| if (n.memo != null and n.memo.?.key == key.key and n.memo.?.rev == key.rev and !n.stale and !r.rt.resub)
                    return .{ .node = n, .reused = true };
                return r.adopt(prev, r.unwrap(id), parent, before, key);
            }

            fn discard(r: *Recon, n: *Node) void {
                _ = c.xtk_txn_drop(r.txn, existing(n.ctrl));
                r.graveyard.append(gpa, n) catch @panic("out of memory");
            }

            fn kids(r: *Recon, old_list: std.ArrayList(*Node), new: []const usize, parent: c.XtkNodeRef, out: *std.ArrayList(*Node)) void {
                var old = old_list;
                defer old.deinit(gpa);
                const assign = gpa.alloc(?usize, new.len) catch @panic("out of memory");
                defer gpa.free(assign);
                r.match(old.items, new, assign);
                var taken = gpa.alloc(bool, old.items.len) catch @panic("out of memory");
                defer gpa.free(taken);
                @memset(taken, false);
                out.resize(gpa, new.len) catch @panic("out of memory");
                const stay = stays(assign);
                defer gpa.free(stay);
                var next = none();
                var i = new.len;
                while (i > 0) {
                    i -= 1;
                    const prev = if (assign[i]) |oi| old.items[oi] else null;
                    const placed = r.place(prev, new[i], parent, next);
                    if (placed.reused) taken[assign[i].?] = true;
                    if (placed.reused and !stay[i]) _ = c.xtk_txn_move(r.txn, parent, placed.node.target(), next);
                    next = placed.node.target();
                    out.items[i] = placed.node;
                }
                for (old.items, 0..) |n, j| if (!taken[j]) r.discard(n);
            }
        };

        fn resolve(node: *Node, result: *const c.XtkBatchResult) void {
            if (node.local) |l| {
                node.ctrl = result.controls[l].control;
                node.local = null;
            }
            for (node.subs.items) |*s| if (s.pending) {
                s.id = result.subscriptions[s.token].id;
                s.pending = false;
            };
            for (node.kids.items) |k| resolve(k, result);
        }

        fn drain(self: *Self) bool {
            var drained = false;
            while (self.queue.items.len > 0) {
                std.mem.swap(std.ArrayList(Msg), &self.queue, &self.spare);
                for (self.spare.items) |msg| self.app.update(msg);
                self.spare.clearRetainingCapacity();
                drained = true;
            }
            if (drained) _ = self.texts.reset(.retain_capacity);
            return drained;
        }

        fn focusAfter(self: *Self, target: ?c.XtkNodeRef, result: *const c.XtkBatchResult) void {
            const t = target orelse return;
            const ctrl = if (t.kind == c.XTK_REF_LOCAL) result.controls[t.u.local].control else t.u.existing;
            if (self.flux) |f| _ = c.flux_app_setfocus(f, ctrl);
        }

        fn frame(self: *Self) void {
            const drained = self.drain();
            const was_invalid = invalid.swap(false, .acq_rel);
            if (!drained and !self.dirty and !was_invalid and self.tree != null) return;
            self.dirty = false;
            var arena_state = std.heap.ArenaAllocator.init(gpa);
            defer arena_state.deinit();
            var ui: Ui(A) = .{ .model = self.app, .arena = arena_state.allocator() };
            const top = self.app.view(&ui);
            var txn = std.mem.zeroes(c.XtkTxn);
            if (!c.xtk_txn_begin(&self.scene, &txn)) @panic("begin failed");
            var recon: Recon = .{ .rt = self, .ui = &ui, .txn = &txn };
            var old: std.ArrayList(*Node) = .empty;
            if (self.tree) |t| old.append(gpa, t) catch @panic("out of memory");
            var next: std.ArrayList(*Node) = .empty;
            defer next.deinit(gpa);
            recon.kids(old, &[_]usize{top.id}, existing(self.root), &next);
            var diag = std.mem.zeroes(c.XtkBatchDiag);
            const result = c.xtk_txn_commit(&txn, &diag) orelse
                std.debug.panic("commit failed: stage {d} error {d} op {d}", .{ diag.stage, diag.@"error", diag.failed_op });
            resolve(next.items[0], result);
            self.focusAfter(recon.focus, result);
            c.xtk_batchresult_destroy(result);
            self.tree = next.items[0];
            self.resub = false;
            for (recon.graveyard.items) |n| n.destroy();
            recon.graveyard.deinit(gpa);
        }

        fn frameCb(ctx: ?*anyopaque) callconv(.c) void {
            const self: *Self = @ptrCast(@alignCast(ctx.?));
            self.frame();
        }

        fn run(window: Window, model: A) u8 {
            const title = std.unicode.utf8ToUtf16LeAllocZ(gpa, window.title) catch return 1;
            defer gpa.free(title);
            var cfg = std.mem.zeroes(c.FluxAppCfg);
            cfg.title = title.ptr;
            cfg.width = window.width;
            cfg.height = window.height;
            cfg.theme = @intCast(@backingInt(window.theme));
            cfg.backdrop = @intCast(@backingInt(window.backdrop));
            const flux = c.flux_app_create(&cfg) orelse return 1;
            const host = c.flux_app_attachhost(flux) orelse {
                c.flux_app_destroy(flux);
                return 1;
            };
            const self = gpa.create(Self) catch return 1;
            const store = gpa.create(A) catch return 1;
            store.* = model;
            self.* = .{ .app = store, .flux = flux, .scene = c.xtk_scene_fromhost(host) };
            self.root = c.xtk_scene_root(&self.scene);
            live_app.store(flux, .release);
            c.flux_app_onframe(flux, frameCb, self);
            c.flux_app_redraw(flux);
            const code = c.flux_app_run(flux);
            c.flux_app_onframe(flux, null, null);
            live_app.store(null, .release);
            self.flux = null;
            c.flux_host_destroy(host);
            c.flux_app_destroy(flux);
            if (self.tree) |t| t.destroy();
            self.queue.deinit(gpa);
            self.spare.deinit(gpa);
            self.texts.deinit();
            gpa.destroy(store);
            gpa.destroy(self);
            return @intCast(code & 0xff);
        }

        fn rebind(node: *Node, self: *Self) void {
            node.rt = self;
            node.stale = true;
            for (node.kids.items) |k| rebind(k, self);
        }

        fn dropTree(self: *Self, tree: *Node) void {
            var txn = std.mem.zeroes(c.XtkTxn);
            if (!c.xtk_txn_begin(&self.scene, &txn)) return;
            if (!c.xtk_txn_drop(&txn, existing(tree.ctrl))) return c.xtk_txn_abort(&txn);
            const result = c.xtk_txn_commit(&txn, null) orelse return c.xtk_txn_abort(&txn);
            c.xtk_batchresult_destroy(result);
        }

        pub fn hotAttach(state: *hot.HostState) callconv(.c) void {
            const self = gpa.create(Self) catch @panic("out of memory");
            self.* = .{ .app = @ptrCast(@alignCast(state.model)), .flux = state.flux, .scene = c.xtk_scene_fromhost(state.host) };
            self.root = c.xtk_scene_root(&self.scene);
            live_app.store(state.flux, .release);
            if (state.tree) |t| {
                const tree: *Node = @ptrCast(@alignCast(t));
                rebind(tree, self);
                self.tree = tree;
                self.resub = true;
            }
            state.tree = null;
            state.rt = self;
            self.wake();
        }

        pub fn hotDetach(state: *hot.HostState, keep: bool) callconv(.c) void {
            const self: *Self = @ptrCast(@alignCast(state.rt.?));
            _ = self.drain();
            if (self.tree) |t| {
                if (keep) state.tree = t else {
                    self.dropTree(t);
                    t.destroy();
                }
            }
            self.queue.deinit(gpa);
            self.spare.deinit(gpa);
            self.texts.deinit();
            gpa.destroy(self);
            state.rt = null;
        }

        pub fn hotFrame(state: *hot.HostState) callconv(.c) void {
            const self: *Self = @ptrCast(@alignCast(state.rt.?));
            self.frame();
        }
    };
}

pub const Channel = struct {
    raw: *c.XtkChannel,

    pub fn init(scene: c.XtkScene) ?Channel {
        const raw = c.xtk_channel_create(scene) orelse return null;
        return .{ .raw = raw };
    }

    pub fn fromHost(host: *c.XtkHost) ?Channel {
        return init(c.xtk_scene_fromhost(host));
    }

    pub fn deinit(self: *Channel) void {
        c.xtk_channel_destroy(self.raw);
    }

    pub fn pending(self: Channel) u32 {
        return c.xtk_channel_pending(self.raw);
    }

    pub fn clear(self: *Channel) void {
        c.xtk_channel_clear(self.raw);
    }

    pub fn set(self: *Channel, target: c.XtkCtrl, prop: u32, val: Value) bool {
        return c.xtk_channel_set(self.raw, target, prop, val.toC(), zero_stamp);
    }

    pub fn setStr(self: *Channel, target: c.XtkCtrl, prop: u32, text: []const u8) bool {
        return c.xtk_channel_setstring(self.raw, target, prop, text.ptr, @intCast(text.len), zero_stamp);
    }

    pub fn commit(self: *Channel, diag: ?*c.XtkBatchDiag) bool {
        return c.xtk_channel_commit(self.raw, diag);
    }
};
