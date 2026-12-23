const std = @import("std");
const zx = @import("zxent");
const common = @import("common.zig");
const Page = common.Page;

const home = @import("pages/home.zig");
const settings = @import("pages/settings.zig");
const pages = @import("pages.zig");
const backdrop = @import("backdrop.zig");

const Pages = zx.compose(pages);

const Gallery = struct {
    states: Pages.State = .{},
    page: Page = .home,
    prev: Page = .home,
    query: std.ArrayList(u8) = .empty,
    rtl: bool = false,
    top_nav: bool = false,

    pub const Msg = union(enum) {
        nav: i32,
        search_text: []const u8,
        search_query: struct { []const u8, i32 },
        rtl: bool,
        top_nav: bool,
        page: Pages.Msg,
    };

    pub fn update(self: *Gallery, msg: Msg) void {
        switch (msg) {
            .nav => |i| self.go(@fromBackingInt(@intCast(i))),
            .search_text => |t| {
                self.query.clearRetainingCapacity();
                self.query.appendSlice(zx.allocator, t) catch {};
            },
            .search_query => |q| if (common.find(q[0])) |page| {
                self.go(page);
                self.query.clearRetainingCapacity();
            },
            .rtl => |v| self.rtl = v,
            .top_nav => |v| self.top_nav = v,
            .page => |pm| Pages.update(&self.states, pm),
        }
    }

    fn lift(m: Pages.Msg) Msg {
        return .{ .page = m };
    }

    fn go(self: *Gallery, page: Page) void {
        if (page == self.page) return;
        if (self.page == .textbox) pages.textbox.leave(&self.states.textbox);
        self.prev = self.page;
        self.page = page;
    }

    fn pageView(self: *const Gallery, ui: *zx.Ui(Gallery)) zx.El {
        if (common.isCategory(self.page)) return common.category(ui, self.page);
        if (self.page == .settings) return settings.view(ui, self.rtl, self.top_nav);
        return Pages.view(&self.states, ui, @tagName(self.page), lift) orelse home.view(ui);
    }

    fn search(self: *const Gallery, ui: *zx.Ui(Gallery)) zx.El {
        var buf: [common.search_limit][]const u8 = undefined;
        const found = common.search(self.query.items, &buf);
        const items = ui.arena.dupe([]const u8, found) catch @panic("out of memory");
        return zx.navslot(ui, .{ .key = "control-search", .slot = .search }, .{
            zx.suggest(ui, "Search controls", .{ .text = self.query.items, .items = items, .icon = "Search", .on_change = .search_text, .on_query = .search_query }),
        });
    }

    pub fn view(self: *const Gallery, ui: *zx.Ui(Gallery)) zx.El {
        const mode: zx.NavPaneMode = if (self.top_nav) .top else .auto;
        const tr = zx.navTransition(self.prev, self.page, mode);
        const page = zx.scroll(ui, .{ .key = @backingInt(self.page), .grow = 1, .fill = true, .items = .stretch }, .{
            zx.column(ui, .{ .padding = .{ 36, 28, 36, 28 }, .items = .stretch, .fill = true }, .{self.pageView(ui)}),
        });
        const body = zx.frame(ui, .{ .key = "page-frame", .grow = 1, .transition = tr, .page_key = @backingInt(self.page) + 1 }, .{page});
        const shell = zx.nav(ui, .{
            .items = &common.nav_items,
            .sel = @backingInt(self.page),
            .display = mode,
            .window_titlebar = zx.NavTitleBar.tall,
            .back_button = .collapsed,
            .app_title = "FluXent Gallery",
            .settings_visible = false,
            .grow = 1,
            .on_select = .nav,
        }, .{ self.search(ui), body });
        return zx.column(ui, .{ .grow = 1, .items = .stretch, .flow = if (self.rtl) zx.Direction.rtl else zx.Direction.ltr }, .{shell});
    }
};

pub fn main() u8 {
    const saved = backdrop.load();
    var model: Gallery = .{};
    model.states.materials.current = saved;
    return zx.run(Gallery, .{ .title = "FluXent Gallery (Zig)", .width = 1100, .height = 760, .backdrop = @fromBackingInt(@intCast(saved)) }, model);
}
