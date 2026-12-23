const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {
    value: f64 = -1,
    glyph: f64 = -1,
};

pub const Msg = union(enum) {
    rate: struct { f64, i32 },
    glyph: struct { f64, i32 },
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .rate => |r| s.value = r[0],
        .glyph => |r| s.glyph = r[0],
    }
}

fn rated(ui: anytype, value: f64) []const u8 {
    return if (value >= 0) ui.fmt("Value: {d:.0}", .{value}) else "Unset (-1). Click a star to rate.";
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "RatingControl", "A star strip: hovering previews the prospective rating under the pointer, a click commits, and re-clicking the current rating clears it back to unset (-1)."),
        common.example(ui, "An interactive RatingControl with a caption.", common.demo(ui, .{
            zx.rating(ui, .{ .value = s.value, .clear = true, .text = "Your rating", .on_rating = .rate }),
        }, rated(ui, s.value))),
        common.example(ui, "Read-only, displaying a fractional average as a partial fill.", common.demo(ui, .{
            zx.rating(ui, .{ .value = 3.5, .readonly = true, .text = "154 ratings" }),
        }, "Value: 3.5")),
        common.example(ui, "Custom ItemInfo glyphs.", common.demo(ui, .{
            zx.rating(ui, .{ .value = s.glyph, .clear = true, .glyph = "\u{EB52}", .unsetglyph = "\u{EB51}", .on_rating = .glyph }),
        }, rated(ui, s.glyph))),
    });
}
