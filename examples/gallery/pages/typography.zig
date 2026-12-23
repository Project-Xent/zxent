const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {};

pub const Msg = union(enum) { none };

pub fn update(_: *State, _: Msg) void {}

const ramp = [_]struct { []const u8, f32, bool }{
    .{ "Caption — 12", 12, false },
    .{ "Body — 14", 14, false },
    .{ "Body Strong — 14 SemiBold", 14, true },
    .{ "Body Large — 18", 18, false },
    .{ "Subtitle — 20 SemiBold", 20, true },
    .{ "Title — 28 SemiBold", 28, true },
    .{ "Title Large — 40 SemiBold", 40, true },
    .{ "Display — 68 SemiBold", 68, true },
};

fn rampRow(ui: anytype, comptime i: usize) zx.El {
    const r = ramp[i];
    return zx.text(ui, r[0], .{ .fontsize = r[1], .fontweight = if (r[2]) zx.FontWeight.semi_bold else zx.FontWeight.regular });
}

pub fn view(_: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "Typography", "The WinUI 3 type ramp, explicit font_family, and FontIcon."),
        common.card(ui, .{ .gap = 10 }, .{
            rampRow(ui, 0),
            rampRow(ui, 1),
            rampRow(ui, 2),
            rampRow(ui, 3),
            rampRow(ui, 4),
            rampRow(ui, 5),
            rampRow(ui, 6),
            rampRow(ui, 7),
        }),
        common.example(ui, "Text with explicit font_family.", common.card(ui, .{ .gap = 8 }, .{
            zx.text(ui, "Cascadia Code — Monospace sample", .{ .fontfamily = "Cascadia Code", .fontsize = 16 }),
            zx.text(ui, "Consolas — Fallback monospace sample", .{ .fontfamily = "Consolas", .fontsize = 16 }),
            zx.text(ui, "Georgia — Serif editorial sample", .{ .fontfamily = "Georgia", .fontsize = 16 }),
        })),
        common.example(ui, "FontIcon glyphs, sizes, colors, and RTL mirroring.", common.card(ui, .{}, .{
            zx.row(ui, .{ .gap = 16, .items = .center, .wrap = .wrap }, .{
                zx.fonticon(ui, "Home", .{}),
                zx.fonticon(ui, "Settings", .{ .a11y = .{ .name = "Settings icon" } }),
                zx.fonticon(ui, "Search", .{}),
                zx.fonticon(ui, "Heart", .{ .fontsize = 28, .fg = 0xc42b1cff }),
                zx.fonticon(ui, "Refresh", .{ .fontsize = 28, .fg = 0x0078d4ff }),
                zx.fonticon(ui, "\u{E734}", .{ .fontsize = 24 }),
                zx.fonticon(ui, "Forward", .{ .mirrorrtl = true }),
            }),
        })),
        common.example(ui, "Multiline wrapping, truncation, and text selection.", common.card(ui, .{ .gap = 12, .items = .stretch }, .{
            zx.text(ui, "Project Xent shapes DirectWrite paragraphs across scripts, wrapping cleanly inside responsive containers while preserving line metrics and baseline rhythm.", .{ .fontsize = 14, .textwrap = true }),
            zx.text(ui, "When vertical space is limited, setting max_lines to 2 with word_ellipsis truncates overflowing prose neatly at a word boundary without clipping stacked glyphs or descenders.", .{ .fontsize = 14, .textwrap = true, .maxlines = 2, .trim = .word_ellipsis }),
            zx.text(ui, "Selectable paragraph:\nDrag with the mouse or use Shift+Arrow keys and Ctrl+C to copy across multiple lines.", .{ .fontsize = 14, .textwrap = true, .selectable = true }),
        })),
        common.example(ui, "Font style and decorations.", common.card(ui, .{ .gap = 8 }, .{
            zx.text(ui, "Italic underlined sample", .{ .fontsize = 16, .fontstyle = .italic, .decorations = 1 }),
            zx.text(ui, "Strikethrough sample", .{ .fontsize = 16, .decorations = 2 }),
        })),
    });
}
