const zx = @import("zxent");
const common = @import("../common.zig");

fn section(ui: anytype, title: []const u8, body: []const u8, extra: ?zx.El) zx.El {
    return common.card(ui, .{ .gap = 4 }, .{
        zx.text(ui, title, .{ .fontsize = 16, .fontweight = .semi_bold }),
        zx.text(ui, body, .{ .fontsize = 13 }),
        extra,
    });
}

pub fn view(ui: anytype, rtl: bool, top_nav: bool) zx.El {
    const dark = zx.c.flux_theme_systemdark();
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "Settings", "About this gallery and its environment."),
        section(ui, "App theme", ui.fmt("Following the system theme: {s} (set at startup).", .{if (dark) "Dark" else "Light"}), null),
        section(ui, "Layout direction", "Mirrors the whole window, as an Arabic or Hebrew UI would.", zx.checkbox(ui, "Right to left", .{ .checked = rtl, .on_change = .rtl })),
        section(ui, "Navigation style", "Moves the navigation pane to the top of the window.", zx.checkbox(ui, "Top navigation", .{ .checked = top_nav, .on_change = .top_nav })),
        section(ui, "About", "FluXent Gallery — zxent, the Zig binding over retained controls.", zx.link(ui, "Source code", .{ .url = "https://github.com/Project-Xent" })),
    });
}
