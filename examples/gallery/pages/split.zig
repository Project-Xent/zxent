const zx = @import("zxent");
const common = @import("../common.zig");

const Action = enum { none, save, save_as, save_all };

pub const State = struct {
    action: Action = .none,
};

pub const Msg = union(enum) {
    primary,
    menu: Action,
};

pub fn update(s: *State, msg: Msg) void {
    s.action = switch (msg) {
        .primary => .save,
        .menu => |a| a,
    };
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const text = switch (s.action) {
        .none => "(nothing yet)",
        .save => "Saved",
        .save_as => "Saved as...",
        .save_all => "Saved all",
    };
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "SplitButton", "The left zone fires the default action; the chevron opens a menu of alternatives."),
        common.example(ui, "A SplitButton for saving with alternatives.", common.demo(ui, .{
            zx.split(ui, "Save", .{ .icon = "Save", .on_invoke = .primary, .menu = .{
                .{ .label = "Save as...", .on_invoke = Msg{ .menu = .save_as } },
                .{ .label = "Save all", .on_invoke = Msg{ .menu = .save_all } },
            } }),
        }, ui.fmt("Last action: {s}", .{text}))),
    });
}
