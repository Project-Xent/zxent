const zx = @import("zxent");
const common = @import("../common.zig");

const hero_names = [_][]const u8{ "Auto", "Top", "Bottom" };
const hero_places = [_]zx.TeachTipHeroPlacement{ .auto, .top, .bottom };

pub const State = struct {
    open: bool = false,
    actions: i32 = 0,
    reason: i32 = -1,
    hero: usize = 0,
    unconstrained: bool = false,
};

pub const Msg = union(enum) {
    toggle,
    action,
    close: i32,
    hero,
    unconstrain: bool,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .toggle => s.open = !s.open,
        .action => s.actions += 1,
        .close => |r| {
            s.open = false;
            s.reason = r;
        },
        .hero => s.hero = (s.hero + 1) % hero_names.len,
        .unconstrain => |v| s.unconstrained = v,
    }
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "TeachingTip", "A lightweight teaching surface with subtitle, action, and close affordances."),
        common.example(ui, "TeachingTip with HeroContent, custom Content, and ShouldConstrainToRootBounds.", common.demo(ui, .{
            zx.column(ui, .{ .gap = 8 }, .{
                zx.row(ui, .{ .gap = 8 }, .{
                    zx.button(ui, if (s.open) "Hide tip" else "Show tip", .{ .on_invoke = .toggle }),
                    zx.button(ui, ui.fmt("Hero: {s}", .{hero_names[s.hero]}), .{ .on_invoke = .hero }),
                }),
                zx.checkbox(ui, "Unconstrained to window bounds", .{ .checked = s.unconstrained, .on_change = .unconstrain }),
            }),
        }, if (s.open) "Tip is open." else "Tip is closed.")),
        zx.teachtip(ui, "Welcome to FluXent", .{
            .open = s.open,
            .subtitle = "Explore the WinUI 3 control gallery.",
            .icon = "Lightbulb",
            .action = "Got it",
            .actionaccent = true,
            .untargeted = true,
            .constrain = !s.unconstrained,
            .heroplacement = hero_places[s.hero],
            .on_invoke = .action,
            .on_close = .close,
        }, .{
            zx.navslot(ui, .{ .key = "hero", .tipslot = .hero }, .{
                zx.styled(ui, zx.column(ui, .{ .p = 12, .items = .center }, .{
                    zx.text(ui, "HERO BANNER", .{ .fontsize = 12, .fontweight = .semi_bold }),
                }), .{ .bg = 0x0078d433 }),
            }),
            zx.text(ui, "Custom body content inside MainContentPresenter.", .{ .fontsize = 12 }),
        }),
        common.example(ui, "Tip events.", common.card(ui, .{}, .{
            zx.text(ui, ui.fmt("Action clicks: {d}. Last close reason: {d}.", .{ s.actions, s.reason }), .{ .fontsize = 13 }),
        })),
    });
}
