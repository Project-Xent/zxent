const std = @import("std");
const zx = @import("zxent");

const Step = union(enum) { up, down };

fn counter(ui: anytype, count: i32) zx.El {
    return zx.row(ui, .{ .gap = 8, .items = .center }, .{
        zx.button(ui, "−", .{ .w = 40, .on_invoke = .down }),
        zx.text(ui, ui.fmt("{d}", .{count}), .{ .w = 40 }),
        zx.button(ui, "+", .{ .w = 40, .style = .accent, .on_invoke = .up }),
    });
}

fn footer(_: void, ui: anytype) zx.El {
    return zx.text(ui, "Built with zxent", .{ .fontsize = 12 });
}

const Nav = struct {
    page: i32 = 0,
    layout: i32 = 0,
    fruit: std.ArrayList(u8) = .empty,
    count: i32 = 0,

    pub const Msg = union(enum) {
        page: i32,
        view: i32,
        fruit: []const u8,
        counter: Step,

        fn fromCounter(s: Step) Msg {
            return .{ .counter = s };
        }
    };

    const titles = [_][]const u8{ "Home", "Library", "", "About" };

    pub fn update(self: *Nav, msg: Msg) void {
        switch (msg) {
            .page => |i| self.page = i,
            .view => |i| self.layout = i,
            .fruit => |t| {
                self.fruit.clearRetainingCapacity();
                self.fruit.appendSlice(std.heap.smp_allocator, t) catch {};
            },
            .counter => |s| self.count += if (s == .up) 1 else -1,
        }
    }

    pub fn view(self: *const Nav, ui: *zx.Ui(Nav)) zx.El {
        const page = zx.column(ui, .{ .grow = 1, .gap = 16, .px = 36, .py = 28 }, .{
            zx.text(ui, if (self.page >= 0 and self.page < titles.len) titles[@intCast(self.page)] else "", .{ .fontsize = 28, .fontweight = .semi_bold }),
            zx.selector(ui, .{
                .items = &[_]zx.SelectorItem{ .{ .icon = "List", .text = "List" }, .{ .icon = "Edit", .text = "Grid" }, .{ .text = "Disabled", .disabled = true } },
                .sel = self.layout,
                .on_select = .view,
            }, .{}),
            zx.suggest(ui, "Fruit", .{ .focus = 0, .w = 280, .text = self.fruit.items, .items = &[_][]const u8{ "apple", "banana", "cherry" }, .on_change = .fruit }),
            counter(zx.map(ui, Msg.fromCounter), self.count),
            zx.static(ui, "footer", {}, footer),
        });
        return zx.nav(ui, .{
            .items = &[_]zx.NavItem{
                .{ .kind = .item, .icon = "Home", .label = "Home" },
                .{ .kind = .item, .icon = "List", .label = "Library" },
                .{ .kind = .separator },
                .{ .kind = .footer, .icon = "Help", .label = "About" },
            },
            .window_titlebar = zx.NavTitleBar.compact,
            .app_title = "zxent navigation",
            .sel = self.page,
            .grow = 1,
            .on_select = .page,
        }, .{page});
    }
};

pub fn main() u8 {
    return zx.run(Nav, .{ .title = "zxent navigation" }, .{});
}
