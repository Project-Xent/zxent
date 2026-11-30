const std = @import("std");
const zx = @import("zxent");
const common = @import("../common.zig");

const max_tabs = 8;

pub const State = struct {
    ids: [max_tabs]i32 = .{ 1, 2, 3, 0, 0, 0, 0, 0 },
    count: usize = 3,
    next: i32 = 4,
    sel: i32 = 0,
};

pub const Msg = union(enum) {
    select: i32,
    close: i32,
    add,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .select => |i| s.sel = i,
        .close => |i| closeTab(s, @intCast(i)),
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
            .on_invoke = .add,
        }, .{content})),
    });
}
