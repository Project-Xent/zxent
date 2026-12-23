const zx = @import("zxent");
const common = @import("../common.zig");

fn tile(ui: anytype, icon: []const u8, title: []const u8, body: []const u8) zx.El {
    return common.card(ui, .{ .grow = 1 }, .{
        zx.iconbutton(ui, .{ .style = .subtle, .icon = icon, .enabled = false, .a11y = .{ .name = title } }),
        zx.text(ui, title, .{ .fontsize = 16, .fontweight = .semi_bold }),
        zx.text(ui, body, .{ .fontsize = 13 }),
    });
}

pub fn view(ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "FluXent Gallery", "WinUI 3-style controls driven from Zig — every page is a view function over one model."),
        zx.infobar(ui, "Welcome", .{ .message = "Pick a control in the navigation pane; everything you see is reconciled per frame.", .severity = .success }, .{}),
        zx.row(ui, .{ .gap = 12, .items = .stretch, .fill = true }, .{
            tile(ui, "Send", "Elm loop", "Controls post messages; update() evolves the model; view() rebuilds."),
            tile(ui, "Sync", "Keyed diff", "The reconciler diffs the element tree and patches retained controls."),
            tile(ui, "Edit", "Comptime options", "Anonymous structs checked against each control's schema at compile time."),
        }),
    });
}
