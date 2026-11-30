const zx = @import("zxent");
const common = @import("../common.zig");

const titles = [_][]const u8{ "Alpha", "Beta", "Gamma", "Delta" };

pub const State = struct {
    imp_mask: u32 = zx.c.XTK_MOTION_ALL,
    imp_step: usize = 0,
    theme_kind: zx.ThemeTransitionKind = .entrance,
    item_ids: [8]i32 = .{ 1, 2, 3, 0, 0, 0, 0, 0 },
    item_count: usize = 3,
    item_next: i32 = 4,
    frame_kind: zx.NavTransitionKind = .slide_right,
    frame_page: usize = 0,
    frame_back: bool = false,
    conn_kind: zx.ConnectedKind = .gravity,
    conn_detail: bool = false,
    reduced_override: c_int = -1,
};

pub const Msg = union(enum) {
    imp_mask: u32,
    imp_state: usize,
    theme_kind: zx.ThemeTransitionKind,
    item_add,
    item_remove,
    item_shuffle,
    frame_kind: zx.NavTransitionKind,
    frame_step: i32,
    conn_kind: zx.ConnectedKind,
    conn_toggle,
    reduced: c_int,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .imp_mask => |m| s.imp_mask ^= m,
        .imp_state => |st| s.imp_step = st,
        .theme_kind => |k| s.theme_kind = k,
        .item_add => if (s.item_count < 8) {
            s.item_ids[s.item_count] = s.item_next;
            s.item_count += 1;
            s.item_next += 1;
        },
        .item_remove => if (s.item_count > 0) {
            s.item_count -= 1;
        },
        .item_shuffle => if (s.item_count >= 2) {
            const first = s.item_ids[0];
            for (0..s.item_count - 1) |i| s.item_ids[i] = s.item_ids[i + 1];
            s.item_ids[s.item_count - 1] = first;
        },
        .frame_kind => |k| s.frame_kind = k,
        .frame_step => |delta| {
            s.frame_back = delta < 0;
            s.frame_page = (s.frame_page + @as(usize, if (delta < 0) 3 else 1)) % 4;
        },
        .conn_kind => |k| s.conn_kind = k,
        .conn_toggle => s.conn_detail = !s.conn_detail,
        .reduced => |v| {
            s.reduced_override = v;
            zx.c.flux_set_animations_override(v);
        },
    }
}

fn pill(ui: anytype, label: []const u8, active: bool, msg: Msg) zx.El {
    return zx.button(ui, label, .{ .style = if (active) zx.ButtonStyle.accent else zx.ButtonStyle.standard, .on_invoke = msg });
}

fn rgba(r: u8, g: u8, b: u8, a: u8) u32 {
    return (@as(u32, a) << 24) | (@as(u32, r) << 16) | (@as(u32, g) << 8) | @as(u32, b);
}

fn implicitStyle(step: usize) zx.Style {
    return switch (step) {
        1 => .{
            .opacity = 0.72,
            .tx = 110,
            .ty = 0,
            .sx = 1.12,
            .sy = 1.12,
            .rot = 0,
            .bg = rgba(0xc2, 0x39, 0xb3, 0xcc),
            .border = rgba(0xff, 0x8c, 0x00, 0xff),
            .radius = 18,
        },
        2 => .{
            .opacity = 0.95,
            .tx = 210,
            .ty = 8,
            .sx = 0.92,
            .sy = 0.92,
            .rot = 8,
            .bg = rgba(0x00, 0x82, 0x72, 0xd8),
            .border = rgba(0x50, 0xe6, 0xff, 0xff),
            .radius = 28,
        },
        else => .{
            .opacity = 1.0,
            .tx = 0,
            .ty = 0,
            .sx = 1.0,
            .sy = 1.0,
            .rot = 0,
            .bg = rgba(0x00, 0x78, 0xd4, 0xcc),
            .border = rgba(0x60, 0xcd, 0xff, 0xff),
            .radius = 8,
        },
    };
}

fn implicitSection(s: *const State, ui: anytype) zx.El {
    const masks = zx.row(ui, .{ .gap = 6, .wrap = .wrap }, .{
        pill(ui, "Opacity", (s.imp_mask & zx.c.XTK_MOTION_OPACITY) != 0, .{ .imp_mask = zx.c.XTK_MOTION_OPACITY }),
        pill(ui, "Translate", (s.imp_mask & zx.c.XTK_MOTION_TRANSLATE_X) != 0, .{ .imp_mask = zx.c.XTK_MOTION_TRANSLATE }),
        pill(ui, "Scale", (s.imp_mask & zx.c.XTK_MOTION_SCALE_X) != 0, .{ .imp_mask = zx.c.XTK_MOTION_SCALE }),
        pill(ui, "Rotation", (s.imp_mask & zx.c.XTK_MOTION_ROTATION) != 0, .{ .imp_mask = zx.c.XTK_MOTION_ROTATION }),
        pill(ui, "Brush", (s.imp_mask & zx.c.XTK_MOTION_BACKGROUND) != 0, .{ .imp_mask = zx.c.XTK_MOTION_BACKGROUND | zx.c.XTK_MOTION_BORDER_COLOR }),
        pill(ui, "Radius", (s.imp_mask & zx.c.XTK_MOTION_CORNER_RADIUS) != 0, .{ .imp_mask = zx.c.XTK_MOTION_CORNER_RADIUS }),
    });
    const targets = zx.row(ui, .{ .gap = 8 }, .{
        pill(ui, "State A", s.imp_step == 0, .{ .imp_state = 0 }),
        pill(ui, "State B", s.imp_step == 1, .{ .imp_state = 1 }),
        pill(ui, "State C", s.imp_step == 2, .{ .imp_state = 2 }),
    });
    const card = zx.motion(ui, zx.styled(ui, zx.card(ui, .{ .w = 180, .h = 64, .px = 14, .py = 10, .items = .center }, .{
        zx.text(ui, "Implicit Target", .{ .fontsize = 13, .fontweight = .semi_bold }),
    }), implicitStyle(s.imp_step)), .{ .implicit_mask = s.imp_mask });
    return common.example(ui, "Implicit Property Transitions (click states rapidly to verify mid-flight retargeting)", zx.column(ui, .{ .gap = 10 }, .{ masks, targets, card }));
}

fn enterExitSection(s: *const State, ui: anytype) zx.El {
    const modes = zx.row(ui, .{ .gap = 6, .wrap = .wrap }, .{
        pill(ui, "Entrance", s.theme_kind == .entrance, .{ .theme_kind = .entrance }),
        pill(ui, "AddDelete", s.theme_kind == .add_delete, .{ .theme_kind = .add_delete }),
        pill(ui, "Content", s.theme_kind == .content, .{ .theme_kind = .content }),
        pill(ui, "Reorder", s.theme_kind == .reorder, .{ .theme_kind = .reorder }),
        pill(ui, "Popup", s.theme_kind == .popup, .{ .theme_kind = .popup }),
    });
    const actions = zx.row(ui, .{ .gap = 8 }, .{
        zx.button(ui, "Add item", .{ .on_invoke = .item_add }),
        zx.button(ui, "Remove last", .{ .on_invoke = .item_remove }),
        zx.button(ui, "Shift order", .{ .on_invoke = .item_shuffle }),
    });
    var items: [8]zx.El = undefined;
    for (0..s.item_count) |i| {
        const id = s.item_ids[i];
        items[i] = zx.motion(ui, zx.card(ui, .{ .key = ui.fmt("motion-item-{d}", .{id}), .px = 12, .py = 8 }, .{
            zx.text(ui, ui.fmt("Item #{d}", .{id}), .{ .fontsize = 13 }),
        }), .{ .enter_exit = @backingInt(s.theme_kind) });
    }
    return common.example(ui, "Enter, Exit & Reorder Theme Transitions (with PVL stagger & unloading ghost storage)", zx.column(ui, .{ .gap = 10 }, .{
        modes,
        actions,
        zx.row(ui, .{ .gap = 8, .wrap = .wrap }, items[0..s.item_count]),
    }));
}

fn frameSection(s: *const State, ui: anytype) zx.El {
    const kinds = zx.row(ui, .{ .gap = 6, .wrap = .wrap }, .{
        pill(ui, "Entrance", s.frame_kind == .entrance, .{ .frame_kind = .entrance }),
        pill(ui, "SlideRight", s.frame_kind == .slide_right, .{ .frame_kind = .slide_right }),
        pill(ui, "SlideLeft", s.frame_kind == .slide_left, .{ .frame_kind = .slide_left }),
        pill(ui, "SlideBottom", s.frame_kind == .slide_bottom, .{ .frame_kind = .slide_bottom }),
        pill(ui, "DrillIn", s.frame_kind == .drill_in, .{ .frame_kind = .drill_in }),
        pill(ui, "Suppress", s.frame_kind == .suppress, .{ .frame_kind = .suppress }),
    });
    const nav = zx.row(ui, .{ .gap = 8 }, .{
        zx.button(ui, "Back", .{ .on_invoke = Msg{ .frame_step = -1 } }),
        zx.button(ui, "Next page", .{ .style = .accent, .on_invoke = Msg{ .frame_step = 1 } }),
    });
    const idx = s.frame_page & 3;
    const subpage = zx.card(ui, .{ .key = ui.fmt("sub-{d}", .{idx}), .gap = 4, .px = 16, .py = 14 }, .{
        zx.text(ui, ui.fmt("Subpage {s}", .{titles[idx]}), .{ .fontsize = 16, .fontweight = .semi_bold }),
        zx.text(ui, if (s.frame_back) "Direction: Back" else "Direction: Forward", .{ .fontsize = 12 }),
    });
    const frame = zx.frame(ui, .{
        .w = 480,
        .h = 90,
        .transition = s.frame_kind,
        .is_back = s.frame_back,
        .page_key = @as(i32, @intCast(idx + 1)),
    }, .{subpage});
    return common.example(ui, "Frame NavigationTransitionInfo (all 6 WinUI transition kinds & Back direction)", zx.column(ui, .{ .gap = 10 }, .{ kinds, nav, frame }));
}

fn connectedSection(s: *const State, ui: anytype) zx.El {
    const modes = zx.row(ui, .{ .key = "conn-modes", .gap = 6 }, .{
        pill(ui, "Gravity", s.conn_kind == .gravity, .{ .conn_kind = .gravity }),
        pill(ui, "Direct", s.conn_kind == .direct, .{ .conn_kind = .direct }),
        pill(ui, "Basic", s.conn_kind == .basic, .{ .conn_kind = .basic }),
        zx.button(ui, if (s.conn_detail) "Collapse" else "Expand detail", .{ .style = .accent, .on_invoke = .conn_toggle }),
    });
    const hero = zx.connected(ui, zx.styled(ui, zx.card(ui, .{
        .w = @as(f32, if (s.conn_detail) 200 else 96),
        .h = @as(f32, if (s.conn_detail) 100 else 64),
        .px = 12,
        .py = 10,
    }, .{
        zx.text(ui, "Hero", .{ .fontsize = 13, .fontweight = .semi_bold }),
    }), .{ .bg = rgba(0x00, 0x78, 0xd4, 0xe0), .radius = 10 }), "motion-hero", @backingInt(s.conn_kind));
    const content = if (s.conn_detail) zx.row(ui, .{ .key = "conn-detail", .gap = 24, .py = 18, .items = .center }, .{
        zx.connectedCoord(ui, zx.column(ui, .{ .w = 220, .gap = 4 }, .{
            zx.text(ui, "Coordinated Details", .{ .fontsize = 15, .fontweight = .semi_bold }),
            zx.text(ui, "Flies along alongside the hero element", .{ .fontsize = 12 }),
        }), "motion-hero"),
        hero,
    }) else zx.row(ui, .{ .key = "conn-thumb", .gap = 16, .py = 18, .items = .center }, .{
        hero,
        zx.text(ui, "Thumbnail state - select a mode and click Expand detail", .{ .fontsize = 12 }),
    });
    return common.example(ui, "Connected Animation (Gravity dip & shadow, Direct, Basic + coordinated elements)", zx.column(ui, .{ .gap = 10 }, .{ modes, content }));
}

fn reducedSection(s: *const State, ui: anytype) zx.El {
    const enabled = zx.c.flux_animations_enabled();
    return common.example(ui, "Reduced Motion (UISettings.AnimationsEnabled)", zx.row(ui, .{ .gap = 8, .items = .center }, .{
        pill(ui, "System", s.reduced_override < 0, .{ .reduced = -1 }),
        pill(ui, "Force Off", s.reduced_override == 0, .{ .reduced = 0 }),
        pill(ui, "Force On", s.reduced_override == 1, .{ .reduced = 1 }),
        common.output(ui, if (enabled) "Active: Enabled" else "Active: Reduced Motion (Disabled)"),
    }));
}

pub fn view(s: *const State, ui: anytype) zx.El {
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "Motion", "Implicit property transitions, enter/exit/reorder theme transitions, Frame NavigationTransitionInfo, ConnectedAnimation, and UISettings.AnimationsEnabled."),
        implicitSection(s, ui),
        enterExitSection(s, ui),
        frameSection(s, ui),
        connectedSection(s, ui),
        reducedSection(s, ui),
    });
}
