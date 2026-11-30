const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {
    value: f32 = 60,
    indeterminate: bool = false,
};

pub const Msg = union(enum) {
    value: f32,
    indeterminate: bool,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .value => |v| s.value = v,
        .indeterminate => |v| s.indeterminate = v,
    }
}

fn bar(ui: anytype, opts: anytype) zx.El {
    return zx.progress(ui, common.merge(.{ .w = 400 }, opts));
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "Progress", "ProgressBar and ProgressRing show determinate progress or indeterminate activity."),
        common.example(ui, "Bar and ring bound to the same slider.", common.card(ui, .{ .gap = 16, .items = .stretch }, .{
            zx.row(ui, .{ .gap = 16, .items = .center, .justify = .space_between, .fill = true, .wrap = .wrap }, .{
                zx.slider(ui, .{ .w = 300, .value = s.value, .on_change = .value }),
                zx.text(ui, ui.fmt("{d:.0}%", .{s.value}), .{}),
                zx.checkbox(ui, "Indeterminate", .{ .checked = s.indeterminate, .on_change = .indeterminate }),
            }),
            zx.progress(ui, .{ .value = s.value, .indeterminate = s.indeterminate }),
            zx.progressring(ui, .{ .value = s.value, .indeterminate = s.indeterminate }),
        })),
        common.example(ui, "ProgressBar can be paused or show an error, determinate or not.", common.card(ui, .{ .gap = 16, .items = .stretch }, .{
            bar(ui, .{ .value = s.value }),
            bar(ui, .{ .value = s.value, .state = .paused }),
            bar(ui, .{ .value = s.value, .state = .@"error" }),
            bar(ui, .{ .indeterminate = true, .state = .paused }),
            bar(ui, .{ .indeterminate = true, .state = .@"error" }),
        })),
    });
}
