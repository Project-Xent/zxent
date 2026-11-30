const zx = @import("zxent");

const Rows = struct {
    selected: i32 = -1,

    pub const Msg = union(enum) { select: i32 };

    pub fn update(self: *Rows, msg: Msg) void {
        switch (msg) {
            .select => |i| self.selected = i,
        }
    }

    fn row(ui: anytype, i: usize) zx.El {
        return zx.row(ui, .{ .gap = 12, .items = .center }, .{
            zx.text(ui, ui.fmt("{d}", .{i}), .{ .w = 72, .fontsize = 12 }),
            zx.text(ui, ui.fmt("Item number {d}", .{i}), .{ .fontsize = 14 }),
        });
    }

    pub fn view(self: *const Rows, ui: *zx.Ui(Rows)) zx.El {
        const status = if (self.selected >= 0) ui.fmt("Selected row: {d}", .{self.selected}) else "Nothing selected yet.";
        return zx.column(ui, .{ .grow = 1, .gap = 12, .p = 32 }, .{
            zx.text(ui, "100,000 rows", .{ .fontsize = 28, .fontweight = .semi_bold }),
            zx.text(ui, status, .{}),
            zx.list(ui, .{
                .grow = 1,
                .itemh = 40,
                .mode = .single,
                .sel = self.selected,
                .on_select = .select,
                .items = .{ 100_000, row },
            }, .{}),
        });
    }
};

pub const app = zx.app(Rows, .{ .title = "zxent virtual list" }, .{});

pub fn main() u8 {
    return app.run();
}
