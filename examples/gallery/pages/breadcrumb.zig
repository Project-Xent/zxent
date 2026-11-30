const zx = @import("zxent");
const common = @import("../common.zig");

const crumbs = [_][]const u8{ "Home", "Documents", "Projects", "FluXent" };

pub const State = struct {
    clicked: i32 = -1,
};

pub const Msg = union(enum) {
    click: i32,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .click => |i| s.clicked = i,
    }
}

fn overflow(ui: anytype) zx.El {
    const folders = ui.alloc([]const u8, 150);
    for (folders, 0..) |*f, i| f.* = ui.fmt("Folder {d}", .{i + 1});
    return common.example(ui, "A path with 150 segments. Open the ellipsis to scroll through the hidden folders.", common.demo(ui, .{
        zx.breadcrumb(ui, .{ .w = 300, .items = folders, .on_click = .click }, .{}),
    }, null));
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const status = if (s.clicked >= 0) ui.fmt("Last clicked segment: {d}", .{s.clicked + 1}) else "Click a crumb to navigate.";
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "BreadcrumbBar", "Shows the path to the current location. Every crumb posts ItemClicked."),
        common.example(ui, "A four-segment breadcrumb.", common.demo(ui, .{
            zx.breadcrumb(ui, .{ .items = &crumbs, .on_click = .click }, .{}),
        }, null)),
        overflow(ui),
        zx.text(ui, status, .{ .fontsize = 13 }),
    });
}
