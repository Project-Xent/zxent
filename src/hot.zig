const std = @import("std");
const builtin = @import("builtin");
const c = @import("c");

pub const symbol = "zxent_hot_module";
const abi_version: u32 = 1;
const alloc = std.heap.c_allocator;

pub const HostState = extern struct {
    flux: *c.FluxApp,
    host: *c.XtkHost,
    model: *anyopaque,
    rt: ?*anyopaque = null,
    tree: ?*anyopaque = null,
};

pub const Kind = enum(u8) { blob, @"struct", @"enum" };

pub const FieldDesc = extern struct {
    name: [*:0]const u8,
    offset: u32,
    value: u64,
    ty: *const TypeDesc,
};

pub const TypeDesc = extern struct {
    kind: Kind,
    size: u32,
    print: u64,
    fields: [*]const FieldDesc,
    field_count: u32,
};

pub const Desc = extern struct {
    abi: u32,
    toolchain: u64,
    model_size: u32,
    model_align: u32,
    model_type: *const TypeDesc,
    tree_print: u64,
    init: *const fn (*anyopaque) callconv(.c) void,
    attach: *const fn (*HostState) callconv(.c) void,
    detach: *const fn (*HostState, bool) callconv(.c) void,
    frame: *const fn (*HostState) callconv(.c) void,
};

pub const Cfg = struct {
    module: []const u8,
    build: []const u8,
    watch: []const u8,
    build_dir: []const u8,
};

const toolchain_print = std.hash.Fnv1a_64.hash(builtin.zig_version_string ++ @tagName(builtin.mode));

fn feed(h: *std.hash.Fnv1a_64, comptime T: type, comptime depth: u32, comptime deep: bool) void {
    const info = @typeInfo(T);
    h.update(@tagName(info));
    if (@typeInfo(T) != .@"opaque" and @typeInfo(T) != .@"fn") h.update(std.mem.asBytes(&[2]usize{ @sizeOf(T), @alignOf(T) }));
    if (depth > 6) return h.update(@typeName(T));
    switch (info) {
        .@"struct" => |s| {
            h.update(@tagName(s.layout));
            inline for (s.field_names, s.field_types) |name, F| {
                h.update(name);
                h.update(std.mem.asBytes(&@as(usize, @offsetOf(T, name))));
                feed(h, F, depth + 1, deep);
            }
        },
        .@"union" => |u| {
            if (u.tag_type) |tag| feed(h, tag, depth + 1, deep);
            inline for (u.field_names, u.field_types) |name, F| {
                h.update(name);
                feed(h, F, depth + 1, deep);
            }
        },
        .@"enum" => |e| {
            feed(h, e.tag_type, depth + 1, deep);
            inline for (e.field_names, e.field_values) |name, value| {
                h.update(name);
                h.update(std.mem.asBytes(&@as(i128, value)));
            }
        },
        .pointer => |p| {
            h.update(@tagName(p.size));
            h.update(if (p.attrs.@"const") "c" else "m");
            if (deep) feed(h, p.child, depth + 1, deep) else h.update(@typeName(p.child));
        },
        .optional => |o| feed(h, o.child, depth + 1, deep),
        .array => |a| {
            h.update(std.mem.asBytes(&@as(usize, a.len)));
            feed(h, a.child, depth + 1, deep);
        },
        .error_union => |e| feed(h, e.payload, depth + 1, deep),
        else => h.update(@typeName(T)),
    }
}

pub fn typePrint(comptime T: type) u64 {
    return comptime blk: {
        @setEvalBranchQuota(1_000_000);
        var h = std.hash.Fnv1a_64.init();
        feed(&h, T, 0, true);
        break :blk h.final();
    };
}

pub fn layoutPrint(comptime types: anytype) u64 {
    return comptime blk: {
        @setEvalBranchQuota(1_000_000);
        var h = std.hash.Fnv1a_64.init();
        for (types) |T| feed(&h, T, 0, false);
        break :blk h.final();
    };
}

pub fn typeDesc(comptime T: type) *const TypeDesc {
    return comptime blk: {
        @setEvalBranchQuota(1_000_000);
        const info = @typeInfo(T);
        const kind: Kind = switch (info) {
            .@"struct" => |s| if (s.layout == .@"packed" or s.is_tuple) .blob else .@"struct",
            .@"enum" => .@"enum",
            else => .blob,
        };
        const fields: []const FieldDesc = switch (kind) {
            .@"struct" => structFields(T),
            .@"enum" => enumFields(T),
            .blob => &.{},
        };
        const desc: TypeDesc = .{
            .kind = kind,
            .size = @sizeOf(T),
            .print = typePrint(T),
            .fields = fields.ptr,
            .field_count = fields.len,
        };
        const final = desc;
        break :blk &final;
    };
}

fn structFields(comptime T: type) []const FieldDesc {
    const s = @typeInfo(T).@"struct";
    var out: [s.field_names.len]FieldDesc = undefined;
    for (s.field_names, s.field_types, 0..) |name, F, i| {
        out[i] = .{ .name = name.ptr, .offset = @offsetOf(T, name), .value = 0, .ty = typeDesc(F) };
    }
    const final = out;
    return &final;
}

fn enumFields(comptime T: type) []const FieldDesc {
    const e = @typeInfo(T).@"enum";
    var out: [e.field_names.len]FieldDesc = undefined;
    for (e.field_names, e.field_values, 0..) |name, value, i| {
        const raw: u64 = @bitCast(@as(i64, value));
        out[i] = .{ .name = name.ptr, .offset = 0, .value = raw, .ty = typeDesc(e.tag_type) };
    }
    const final = out;
    return &final;
}

const Report = struct {
    buf: [512]u8 = undefined,
    len: usize = 0,
    resets: usize = 0,

    fn reset(r: *Report, path: []const u8) void {
        r.resets += 1;
        const sep = if (r.resets == 1) "" else ", ";
        const rest = r.buf[r.len..];
        if (rest.len < sep.len + path.len + 4) return;
        @memcpy(rest[0..sep.len], sep);
        @memcpy(rest[sep.len..][0..path.len], path);
        r.len += sep.len + path.len;
    }
};

fn readTag(bytes: [*]const u8, size: u32) u64 {
    var v: u64 = 0;
    @memcpy(std.mem.asBytes(&v)[0..size], bytes[0..size]);
    return v;
}

fn mask(value: u64, size: u32) u64 {
    return if (size >= 8) value else value & ((@as(u64, 1) << @intCast(size * 8)) - 1);
}

fn migrateEnum(old: [*]const u8, od: *const TypeDesc, new: [*]u8, nd: *const TypeDesc) bool {
    const raw = readTag(old, od.size);
    for (od.fields[0..od.field_count]) |of| {
        if (mask(of.value, od.size) != raw) continue;
        for (nd.fields[0..nd.field_count]) |nf| if (std.mem.orderZ(u8, nf.name, of.name) == .eq) {
            const v = nf.value;
            @memcpy(new[0..nd.size], std.mem.asBytes(&v)[0..nd.size]);
            return true;
        };
        return false;
    }
    return false;
}

fn findField(od: *const TypeDesc, name: [*:0]const u8) ?*const FieldDesc {
    for (od.fields[0..od.field_count]) |*f| if (std.mem.orderZ(u8, f.name, name) == .eq) return f;
    return null;
}

fn joinPath(buf: []u8, prefix: []const u8, name: []const u8) []const u8 {
    if (prefix.len == 0) return std.fmt.bufPrint(buf, "{s}", .{name}) catch name;
    return std.fmt.bufPrint(buf, "{s}.{s}", .{ prefix, name }) catch name;
}

fn migrateStruct(old: [*]const u8, od: *const TypeDesc, new: [*]u8, nd: *const TypeDesc, path: []const u8, report: *Report) void {
    for (nd.fields[0..nd.field_count]) |nf| {
        var buf: [128]u8 = undefined;
        const sub = joinPath(&buf, path, std.mem.span(nf.name));
        const of = findField(od, nf.name) orelse continue;
        migrateValue(old + of.offset, of.ty, new + nf.offset, nf.ty, sub, report);
    }
}

fn migrateValue(old: [*]const u8, od: *const TypeDesc, new: [*]u8, nd: *const TypeDesc, path: []const u8, report: *Report) void {
    if (od.print == nd.print) return @memcpy(new[0..nd.size], old[0..od.size]);
    if (od.kind == .@"struct" and nd.kind == .@"struct") return migrateStruct(old, od, new, nd, path, report);
    if (od.kind == .@"enum" and nd.kind == .@"enum" and migrateEnum(old, od, new, nd)) return;
    report.reset(if (path.len == 0) "Model" else path);
}

fn migrate(old: *const anyopaque, od: *const TypeDesc, new: *anyopaque, nd: *const TypeDesc) void {
    var report: Report = .{};
    migrateValue(@ptrCast(old), od, @ptrCast(new), nd, "", &report);
    if (report.resets == 0) return c.flux_hot_print("[hot] Model layout changed; all existing fields kept\n");
    var line: [640]u8 = undefined;
    const text = std.fmt.bufPrintSentinel(&line, "[hot] Model layout changed; reset to initial values: {s}\n", .{report.buf[0..report.len]}, 0);
    c.flux_hot_print(if (text) |t| t.ptr else |_| "[hot] Model layout changed\n");
}

pub fn Module(comptime A: type, comptime initial: A, comptime Rt: type) type {
    return struct {
        fn init(model: *anyopaque) callconv(.c) void {
            const m: *A = @ptrCast(@alignCast(model));
            m.* = initial;
        }

        const desc: Desc = .{
            .abi = abi_version,
            .toolchain = toolchain_print,
            .model_size = @sizeOf(A),
            .model_align = @alignOf(A),
            .model_type = typeDesc(A),
            .tree_print = layoutPrint(Rt.tree_types),
            .init = init,
            .attach = Rt.hotAttach,
            .detach = Rt.hotDetach,
            .frame = Rt.hotFrame,
        };

        pub fn entry() callconv(.c) *const Desc {
            return &desc;
        }
    };
}

const Host = struct {
    state: HostState,
    desc: ?*const Desc = null,
};

fn modelAlloc(d: *const Desc) ?*anyopaque {
    const p = alloc.rawAlloc(@max(d.model_size, 1), .fromByteUnits(d.model_align), @returnAddress()) orelse return null;
    d.init(p);
    return p;
}

fn modelFree(d: *const Desc, p: *anyopaque) void {
    const bytes: [*]u8 = @ptrCast(p);
    alloc.rawFree(bytes[0..@max(d.model_size, 1)], .fromByteUnits(d.model_align), @returnAddress());
}

fn entryOf(lib: ?*anyopaque) ?*const Desc {
    const sym = c.flux_hot_symbol(lib, symbol) orelse return null;
    const f: *const fn () callconv(.c) *const Desc = @ptrCast(@alignCast(sym));
    return f();
}

fn first(h: *Host, nd: *const Desc) c.FluxHotEvent {
    h.state.model = modelAlloc(nd) orelse return c.FLUX_HOT_LOAD_FAILED;
    nd.attach(&h.state);
    h.desc = nd;
    return c.FLUX_HOT_RELOADED;
}

fn sameModel(od: *const Desc, nd: *const Desc) bool {
    return od.model_type.print == nd.model_type.print and od.model_size == nd.model_size and od.model_align == nd.model_align;
}

fn swap(ctx: ?*anyopaque, prev: ?*anyopaque, next: ?*anyopaque) callconv(.c) c.FluxHotEvent {
    const h: *Host = @ptrCast(@alignCast(ctx.?));
    const nd = entryOf(next) orelse return c.FLUX_HOT_LOAD_FAILED;
    if (nd.abi != abi_version or nd.toolchain != toolchain_print) return c.FLUX_HOT_ABI_CHANGED;
    if (prev == null) return first(h, nd);
    const od = h.desc.?;
    const fresh = if (sameModel(od, nd)) null else (modelAlloc(nd) orelse return c.FLUX_HOT_LOAD_FAILED);
    const keep = od.tree_print == nd.tree_print;
    od.detach(&h.state, keep);
    if (fresh) |m| {
        migrate(h.state.model, od.model_type, m, nd.model_type);
        modelFree(od, h.state.model);
        h.state.model = m;
    }
    nd.attach(&h.state);
    h.desc = nd;
    if (!keep) c.flux_hot_print("[hot] Msg or the zxent runtime changed; rebuilt the UI, control state was reset\n");
    return c.FLUX_HOT_RELOADED;
}

fn frame(ctx: ?*anyopaque) callconv(.c) void {
    const h: *Host = @ptrCast(@alignCast(ctx.?));
    if (h.desc) |d| d.frame(&h.state);
}

fn wide(text: []const u8) ?[:0]u16 {
    return std.unicode.utf8ToUtf16LeAllocZ(alloc, text) catch null;
}

pub fn run(title: []const u8, width: c_int, height: c_int, theme: c_int, backdrop: c_int, comptime cfg: Cfg) u8 {
    const wtitle = wide(title) orelse return 1;
    defer alloc.free(wtitle);
    var app_cfg = std.mem.zeroes(c.FluxAppCfg);
    app_cfg.title = wtitle.ptr;
    app_cfg.width = width;
    app_cfg.height = height;
    app_cfg.theme = @intCast(theme);
    app_cfg.backdrop = @intCast(backdrop);
    const flux = c.flux_app_create(&app_cfg) orelse return 1;
    defer c.flux_app_destroy(flux);
    const xhost = c.flux_app_attachhost(flux) orelse return 1;
    defer c.flux_host_destroy(xhost);
    return session(flux, xhost, cfg);
}

fn session(flux: *c.FluxApp, xhost: *c.XtkHost, comptime cfg: Cfg) u8 {
    const module = std.unicode.utf8ToUtf16LeStringLiteral(cfg.module);
    const build = std.unicode.utf8ToUtf16LeStringLiteral(cfg.build);
    const watch = std.unicode.utf8ToUtf16LeStringLiteral(cfg.watch);
    const build_dir = std.unicode.utf8ToUtf16LeStringLiteral(cfg.build_dir);
    var hot_cfg = std.mem.zeroes(c.FluxHotCfg);
    hot_cfg.module = module;
    hot_cfg.build = build;
    hot_cfg.watch = watch;
    hot_cfg.build_dir = build_dir;
    var h: Host = .{ .state = .{ .flux = flux, .host = xhost, .model = undefined } };
    var hooks = std.mem.zeroes(c.FluxHotHooks);
    hooks.swap = swap;
    hooks.ctx = &h;
    const loader = c.flux_hot_loader_open(flux, &hot_cfg, &hooks) orelse return 1;
    defer c.flux_hot_loader_close(loader);
    c.flux_app_onframe(flux, frame, &h);
    c.flux_app_redraw(flux);
    const code = c.flux_app_run(flux);
    c.flux_app_onframe(flux, null, null);
    c.flux_hot_loader_stop(loader);
    const d = h.desc.?;
    d.detach(&h.state, false);
    modelFree(d, h.state.model);
    return @intCast(code & 0xff);
}
