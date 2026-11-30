const zx = @import("zxent");
const common = @import("../common.zig");

const months = [_][]const u8{
    "January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December",
};

const speeds = [_][]const u8{ "Slowest", "Slow", "Normal", "Fast", "Fastest" };

pub const State = struct {
    sel: i32 = 3,
};

pub const Msg = union(enum) {
    select: i32,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .select => |i| s.sel = i,
    }
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const out = months[@intCast(@mod(s.sel, @as(i32, @intCast(months.len))))];
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "LoopingSelector", "A LoopingSelector is the wheel the date and time pickers spin. It snaps to whole items, so whichever item comes to rest in the middle is the selection."),
        common.example(ui, "A looping wheel. Spinning past either end carries on from the other.", common.demo(ui, .{
            zx.looping(ui, .{ .w = 140, .h = 200, .items = &months, .sel = s.sel, .wrap = true, .on_select = .select }),
        }, out)),
        common.example(ui, "Without looping the wheel stops at the first and last item.", common.demo(ui, .{
            zx.looping(ui, .{ .w = 140, .h = 200, .items = &speeds, .sel = 2 }),
        }, null)),
        common.example(ui, "A disabled LoopingSelector.", common.demo(ui, .{
            zx.looping(ui, .{ .w = 140, .h = 200, .items = &months, .sel = 0, .wrap = true, .enabled = false }),
        }, null)),
    });
}
