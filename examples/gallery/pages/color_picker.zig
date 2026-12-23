const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {
    solid: u32 = 0x0078d4ff,
    alpha: u32 = 0xe81123c0,
    ring: u32 = 0x3b82f6ff,
    box_shape: bool = false,
    hide_spectrum: bool = false,
};

pub const Msg = union(enum) {
    solid: i32,
    alpha: i32,
    ring: i32,
    box_shape: bool,
    hide_spectrum: bool,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .solid => |v| s.solid = @bitCast(v),
        .alpha => |v| s.alpha = @bitCast(v),
        .ring => |v| s.ring = @bitCast(v),
        .box_shape => |v| s.box_shape = v,
        .hide_spectrum => |v| s.hide_spectrum = v,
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
        common.example(ui, "Ring spectrum, PreviousColor, Hue range (180..300), More button, and section visibility.", common.demo(ui, .{
            zx.column(ui, .{ .gap = 12 }, .{
                zx.row(ui, .{ .gap = 16, .wrap = .wrap }, .{
                    zx.checkbox(ui, "Box shape", .{ .checked = s.box_shape, .on_change = .box_shape }),
                    zx.checkbox(ui, "Hide spectrum", .{ .checked = s.hide_spectrum, .on_change = .hide_spectrum }),
                }),
                zx.colorpicker(ui, .{
                    .color = s.ring,
                    .prevcolor = 0x10b981ff,
                    .hasprevcolor = true,
                    .morebutton = true,
                    .spectrumvis = !s.hide_spectrum,
                    .channelinputvis = false,
                    .spectrumshape = if (s.box_shape) zx.SpectrumShape.box else zx.SpectrumShape.ring,
                    .spectrum = .hue_value,
                    .minhue = 180,
                    .maxhue = 300,
                    .on_value = .ring,
                }),
            }),
        }, hex(ui, s.ring))),
    });
}
