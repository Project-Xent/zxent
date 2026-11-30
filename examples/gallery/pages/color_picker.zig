const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {
    solid: u32 = 0x0078d4ff,
    alpha: u32 = 0xe81123c0,
};

pub const Msg = union(enum) {
    solid: i32,
    alpha: i32,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .solid => |v| s.solid = @bitCast(v),
        .alpha => |v| s.alpha = @bitCast(v),
    }
}

fn hex(ui: anytype, rgba: u32) []const u8 {
    return ui.fmt("#{X:0>8}", .{rgba});
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "ColorPicker", "A spectrum, a hue slider and channel inputs. Drag in the spectrum or type a value; the color updates live."),
        common.example(ui, "A ColorPicker without alpha.", common.demo(ui, .{
            zx.colorpicker(ui, .{ .color = s.solid, .on_value = .solid }),
        }, hex(ui, s.solid))),
        common.example(ui, "With the alpha channel enabled.", common.demo(ui, .{
            zx.colorpicker(ui, .{ .color = s.alpha, .alpha = true, .on_value = .alpha }),
        }, hex(ui, s.alpha))),
    });
}
