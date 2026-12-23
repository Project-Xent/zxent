const zx = @import("zxent");
const common = @import("../common.zig");

const docs_children = [_]zx.TreeNode{
    .{ .text = "Proposal.docx" },
    .{ .text = "Budget.xlsx" },
};

const pictures_children = [_]zx.TreeNode{
    .{ .text = "Vacation" },
    .{ .text = "Screenshots" },
};

const lazy_children = [_]zx.TreeNode{
    .{ .text = "Loaded A" },
    .{ .text = "Loaded B" },
};

pub const State = struct {
    sel: i32 = 0,
    invoke: i32 = -1,
    docs_expanded: bool = true,
    pictures_expanded: bool = false,
    lazy_loaded: bool = false,
    lazy_expanded: bool = false,
};

pub const Msg = union(enum) {
    select: struct { i32, bool },
    invoke: i32,
    expand: struct { i32, bool },
    lazy_expand: struct { i32, bool },
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .select => |p| s.sel = if (p[0] > 0) p[0] else 0,
        .invoke => |i| s.invoke = i,
        .expand => |p| {
            if (p[0] == 0) {
                s.docs_expanded = p[1];
                return;
            }
            const pictures: i32 = if (s.docs_expanded) 3 else 1;
            if (p[0] == pictures) s.pictures_expanded = p[1];
        },
        .lazy_expand => |p| if (p[0] == 0) {
            s.lazy_loaded = s.lazy_loaded or p[1];
            s.lazy_expanded = p[1];
        },
    }
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const sel = if (s.sel > 0) ui.fmt("Selected flat row: {d}", .{s.sel - 1}) else "Nothing selected.";
    const inv = if (s.invoke >= 0) ui.fmt("Last invoked: {d}", .{s.invoke}) else "Double-click a row to invoke.";
    const lazy: zx.TreeNode = if (s.lazy_loaded)
        .{ .text = "Lazy Folder (Loaded)", .icon = "Folder", .expanded = s.lazy_expanded, .children = &lazy_children }
    else
        .{ .text = "Lazy Folder (Click chevron)", .icon = "Folder", .expanded = s.lazy_expanded, .unrealized = true };
    const roots = [_]zx.TreeNode{
        .{ .text = "Documents", .icon = "Folder", .expanded = s.docs_expanded, .children = &docs_children },
        .{ .text = "Pictures", .icon = "Pictures", .expanded = s.pictures_expanded, .children = &pictures_children },
        .{ .text = "Music", .icon = "MusicNote" },
    };
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "TreeView", "Hierarchical data flattened into a virtualized list. Chevron toggles expand; row selects and invokes."),
        common.example(ui, "Sample folder tree.", zx.column(ui, .{ .gap = 12, .items = .stretch }, .{
            zx.tree(ui, .{
                .h = 280,
                .items = &roots,
                .sel = s.sel,
                .on_select = .select,
                .on_invoke = .invoke,
                .on_expand = .expand,
            }, .{}),
            zx.text(ui, sel, .{ .fontsize = 13 }),
            zx.text(ui, inv, .{ .fontsize = 13 }),
        })),
        common.example(ui, "Custom glyphs (+/-) and HasUnrealizedChildren lazy loading on expand.", zx.tree(ui, .{
            .h = 140,
            .items = &[_]zx.TreeNode{lazy},
            .expandedglyph = "-",
            .collapsedglyph = "+",
            .on_expand = .lazy_expand,
        }, .{})),
    });
}
