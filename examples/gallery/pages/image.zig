const zx = @import("zxent");
const common = @import("../common.zig");
const assets = @import("../assets.zig");

pub const State = struct {};
pub const Msg = union(enum) { none };

pub fn update(_: *State, _: Msg) void {}

fn stretchCol(ui: anytype, source: u64, fit: zx.ImageStretch, label: []const u8) zx.El {
    return zx.column(ui, .{ .gap = 6 }, .{
        zx.image(ui, .{ .w = 180, .h = 110, .src = source, .fit = fit }),
        zx.text(ui, label, .{ .fontsize = 12 }),
    });
}

fn labeled(ui: anytype, img: zx.El, label: []const u8) zx.El {
    return zx.column(ui, .{ .gap = 6 }, .{
        img,
        zx.text(ui, label, .{ .fontsize = 12 }),
    });
}

pub fn view(_: *const State, ui: anytype) zx.El {
    const source = assets.wallpaper();
    const logo = assets.asset("logo.svg");
    const spinner = assets.asset("spinner.gif");
    const bounce = assets.asset("bounce.png");
    const frame = assets.asset("frame.png");
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "Image", "WIC-decoded images with the WinUI stretch modes."),
        common.example(ui, "The same source under each Stretch mode.", common.card(ui, .{}, .{
            zx.row(ui, .{ .gap = 24, .wrap = .wrap }, .{
                stretchCol(ui, source, .uniform, "Uniform"),
                stretchCol(ui, source, .fill, "Fill"),
                stretchCol(ui, source, .uniform_to_fill, "UniformToFill"),
            }),
        })),
        common.example(ui, "No Width or Height: each image measures to its natural size once its header is decoded off the UI thread.", common.card(ui, .{}, .{
            zx.row(ui, .{ .gap = 24, .wrap = .wrap, .items = .end }, .{
                labeled(ui, zx.image(ui, .{ .src = logo, .fit = .uniform }), "SVG"),
                labeled(ui, zx.image(ui, .{ .src = spinner, .fit = .uniform }), "Animated GIF"),
                labeled(ui, zx.image(ui, .{ .src = bounce, .fit = .uniform }), "APNG"),
                labeled(ui, zx.image(ui, .{ .w = 192, .h = 192, .src = logo, .fit = .uniform }), "SVG at 192 × 192"),
            }),
        })),
        common.example(ui, "NineGrid = 12: corners keep their size, edges and center stretch.", common.card(ui, .{}, .{
            zx.row(ui, .{ .gap = 24, .wrap = .wrap }, .{
                labeled(ui, zx.image(ui, .{ .w = 240, .h = 80, .src = frame, .fit = .fill }), "Fill"),
                labeled(ui, zx.image(ui, .{ .w = 240, .h = 80, .src = frame, .fit = .fill, .nl = 12, .nt = 12, .nr = 12, .nb = 12 }), "Fill + NineGrid"),
            }),
        })),
    });
}
