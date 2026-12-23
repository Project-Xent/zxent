const std = @import("std");
const zx = @import("zxent");
const common = @import("../common.zig");

const max_tabs = 8;

const compact_tabs = [_]zx.Tab{
    .{ .icon = "Pin", .label = "Pinned", .closable = false },
    .{ .icon = "Document", .label = "Alpha" },
    .{ .icon = "Document", .label = "Beta" },
};

pub const State = struct {
    ids: [max_tabs]i32 = .{ 1, 2, 3, 0, 0, 0, 0, 0 },
    count: usize = 3,
    next: i32 = 4,
    sel: i32 = 0,
};

pub const Msg = union(enum) {
    select: i32,
    close: i32,
    move: struct { i32, i32 },
    add,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .select => |i| s.sel = i,
        .close => |i| closeTab(s, @intCast(i)),
        .move => |m| moveTab(s, @intCast(m[0]), @intCast(m[1])),
        .add => addTab(s),
    }
}

fn selectionAfterClose(s: *const State, index: usize) i32 {
    if (s.count == 1) return -1;
    const sel: usize = @intCast(@max(s.sel, 0));
    if (sel > index) return s.sel - 1;
    if (sel != index) return s.sel;
    return @intCast(if (index < s.count - 1) index else s.count - 2);
}

fn closeTab(s: *State, index: usize) void {
    if (index >= s.count) return;
    const sel = selectionAfterClose(s, index);
    std.mem.copyForwards(i32, s.ids[index .. s.count - 1], s.ids[index + 1 .. s.count]);
    s.count -= 1;
    s.sel = sel;
}

fn selectionAfterMove(sel: i32, from: i32, to: i32) i32 {
    if (sel == from) return to;
    if (from < sel and sel <= to) return sel - 1;
    if (to <= sel and sel < from) return sel + 1;
    return sel;
}

fn moveTab(s: *State, from: usize, to: usize) void {
    if (from >= s.count or to >= s.count) return;
    const id = s.ids[from];
    if (from < to) std.mem.copyForwards(i32, s.ids[from..to], s.ids[from + 1 .. to + 1]);
    if (to < from) std.mem.copyBackwards(i32, s.ids[to + 1 .. from + 1], s.ids[to..from]);
    s.ids[to] = id;
    s.sel = selectionAfterMove(s.sel, @intCast(from), @intCast(to));
}

fn addTab(s: *State) void {
    if (s.count >= max_tabs) return;
    s.ids[s.count] = s.next;
    s.next += 1;
    s.sel = @intCast(s.count);
    s.count += 1;
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const tabs = ui.alloc(zx.Tab, s.count);
    for (tabs, s.ids[0..s.count]) |*t, id| t.* = .{ .icon = "OpenFile", .label = ui.fmt("Document {d}", .{id}) };
    const sel: usize = if (s.sel >= 0 and s.sel < s.count) @intCast(s.sel) else 0;
    const content: ?zx.El = if (s.count == 0) null else zx.column(ui, .{ .gap = 8, .p = 16 }, .{
        zx.text(ui, ui.fmt("Document {d}", .{s.ids[sel]}), .{ .fontsize = 20, .fontweight = .semi_bold }),
        zx.text(ui, "This page is a function of the model's selection — the same view subtree follows it.", .{ .fontsize = 13 }),
    });
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "TabView", "Tabs live in the model: selection, close, and add update the retained control."),
        common.example(ui, "A TabView with closable tabs and an add button.", zx.tabs(ui, .{
            .h = 280,
            .items = tabs,
            .sel = @as(i32, @intCast(sel)),
            .addvisible = true,
            .on_select = .select,
            .on_close = .close,
            .on_move = .move,
            .on_invoke = .add,
        }, .{content})),
        common.example(ui, "Compact width mode, OnHover close buttons, non-closable first tab, reorder disabled.", zx.tabs(ui, .{
            .h = 160,
            .items = &compact_tabs,
            .sel = 0,
            .widthmode = .compact,
            .closeoverlay = .on_hover,
            .reorder = false,
        }, .{zx.column(ui, .{ .p = 12 }, .{zx.text(ui, "Compact + OnHover close + Pinned tab", .{})})})),
    });
}
