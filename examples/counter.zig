const zx = @import("zxent");

const Counter = struct {
    n: i32 = 0,

    pub const Msg = union(enum) { inc, dec, reset };

    pub fn update(self: *Counter, msg: Msg) void {
        switch (msg) {
            .inc => self.n += 1,
            .dec => self.n -= 1,
            .reset => self.n = 0,
        }
    }

    pub fn view(self: *const Counter, ui: *zx.Ui(Counter)) zx.El {
        return zx.column(ui, .{ .grow = 1, .gap = 16, .p = 32, .items = .start }, .{
            zx.text(ui, "Counter", .{ .fontsize = 28, .fontweight = .semi_bold }),
            zx.text(ui, ui.fmt("Value: {d}", .{self.n}), .{ .fontsize = 20 }),
            zx.row(ui, .{ .gap = 8, .items = .center }, .{
                zx.button(ui, "−", .{ .w = 48, .on_invoke = .dec }),
                zx.button(ui, "+", .{ .w = 48, .style = .accent, .on_invoke = .inc }),
                zx.button(ui, "Reset", .{ .style = .subtle, .on_invoke = .reset }),
            }),
        });
    }
};

pub const app = zx.app(Counter, .{ .title = "zxent counter" }, .{});

pub fn main() u8 {
    return app.run();
}
