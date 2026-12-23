const std = @import("std");
const zx = @import("zxent");
const common = @import("../common.zig");

const options = [_][]const u8{ "Option 1", "Option 2", "Option 3" };

pub const State = struct {
    picked: usize = 0,
    groups: [2]usize = @splat(0),
};

pub const Msg = union(enum) {
    pick: struct { usize, bool },
    group: struct { usize, usize, bool },
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .pick => |p| if (p[1]) {
            s.picked = p[0];
        },
        .group => |p| if (p[2]) {
            s.groups[p[0]] = p[1];
        },
    }
}

fn option(ui: anytype, s: *const State, comptime i: usize) zx.El {
    const L = struct {
        fn on(v: bool) Msg {
            return .{ .pick = .{ i, v } };
        }
    };
    return zx.radio(ui, options[i], .{ .checked = s.picked == i, .on_change = L.on });
}

const group_names = [2][]const u8{ "A", "B" };

fn grouped(ui: anytype, s: *const State, comptime g: usize, comptime i: usize) zx.El {
    const L = struct {
        fn on(v: bool) Msg {
            return .{ .group = .{ g, i, v } };
        }
    };
    return zx.radio(ui, std.fmt.comptimePrint("Group {s} - {d}", .{ group_names[g], i + 1 }), .{ .groupname = group_names[g], .checked = s.groups[g] == i, .on_change = L.on });
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "RadioButton", "RadioButtons present a set of mutually exclusive options — the model holds the index."),
        common.example(ui, "A group of RadioButtons.", common.demo(ui, .{
            zx.column(ui, .{ .gap = 8 }, .{ option(ui, s, 0), option(ui, s, 1), option(ui, s, 2) }),
        }, ui.fmt("You selected {s}", .{options[s.picked]}))),
        common.example(ui, "Two groups via GroupName in one panel.", common.demo(ui, .{
            zx.column(ui, .{ .gap = 8 }, .{ grouped(ui, s, 0, 0), grouped(ui, s, 0, 1), grouped(ui, s, 1, 0), grouped(ui, s, 1, 1) }),
        }, ui.fmt("A: {d}, B: {d}", .{ s.groups[0], s.groups[1] }))),
    });
}
