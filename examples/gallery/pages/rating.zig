const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {
    value: f64 = -1,
};

pub const Msg = union(enum) {
    rate: struct { f64, i32 },
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .rate => |r| s.value = r[0],
    }
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const out = if (s.value >= 0) ui.fmt("Value: {d:.0}", .{s.value}) else "Unset (-1). Click a star to rate.";
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "RatingControl", "A star strip: hovering previews the prospective rating under the pointer, a click commits, and re-clicking the current rating clears it back to unset (-1)."),
        common.example(ui, "An interactive RatingControl with a caption.", common.demo(ui, .{
            zx.rating(ui, .{ .value = s.value, .clear = true, .text = "Your rating", .on_rating = .rate }),
        }, out)),
        common.example(ui, "Read-only, displaying a fractional average as a partial fill.", common.demo(ui, .{
            zx.rating(ui, .{ .value = 3.5, .readonly = true, .text = "154 ratings" }),
        }, "Value: 3.5")),
    });
}
