const zx = @import("zxent");
const common = @import("../common.zig");

const labeled = [_]zx.Segment{
    .{ .text = "All", .icon = "List" },
    .{ .text = "Music", .icon = "MusicNote" },
    .{ .text = "Video", .icon = "Video" },
    .{ .text = "Photos", .icon = "Pictures" },
};

const icons = [_]zx.Segment{
    .{ .icon = "List", .tip = "All" },
    .{ .icon = "MusicNote", .tip = "Music" },
    .{ .icon = "Video", .tip = "Video" },
    .{ .icon = "Pictures", .tip = "Photos" },
};

const plain = [_]zx.Segment{ .{ .text = "Day" }, .{ .text = "Week" }, .{ .text = "Month" }, .{ .text = "Year", .disabled = true } };

const Demo = struct {
    caption: []const u8,
    items: []const zx.Segment,
    dir: zx.StackDirection = .row,
    style: zx.SegmentedStyle = .default,
};

const demos = [_]Demo{
    .{ .caption = "Icon and text items; nothing is selected until you pick one.", .items = &labeled },
    .{ .caption = "Icon-only items with tooltips.", .items = &icons },
    .{ .caption = "Text-only items; the last one is disabled.", .items = &plain },
    .{ .caption = "A vertical strip stacks the icon above the text.", .items = &labeled, .dir = .column },
    .{ .caption = "The Pivot style.", .items = &plain, .style = .pivot },
    .{ .caption = "The Button style.", .items = &labeled, .style = .button },
};

const max_ranges = 8;

pub const State = struct {
    selected: [demos.len]i32 = .{ -1, 0, 0, 0, 0, 0 },
    ranges: [max_ranges]zx.SelRange = undefined,
    nrange: usize = 0,
};

pub const Msg = union(enum) {
    select: struct { usize, i32 },
    ranges: struct { []const zx.SelRange, i32 },
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .select => |p| s.selected[p[0]] = p[1],
        .ranges => |p| {
            s.nrange = @min(p[0].len, max_ranges);
            @memcpy(s.ranges[0..s.nrange], p[0][0..s.nrange]);
        },
    }
}

fn status(ui: anytype, items: []const zx.Segment, sel: i32) []const u8 {
    if (sel < 0 or sel >= items.len) return "Nothing selected yet";
    const item = items[@intCast(sel)];
    return ui.fmt("Selected: {s}", .{item.text orelse item.tip orelse ""});
}

fn strip(ui: anytype, s: *const State, comptime i: usize) zx.El {
    const L = struct {
        fn select(index: i32) Msg {
            return .{ .select = .{ i, index } };
        }
    };
    const d = demos[i];
    return common.example(ui, d.caption, common.demo(ui, .{
        zx.segmented(ui, .{ .items = d.items, .sel = s.selected[i], .dir = d.dir, .style = d.style, .on_select = L.select }, .{}),
    }, status(ui, d.items, s.selected[i])));
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const ranges = s.ranges[0..s.nrange];
    var strips: [demos.len]zx.El = undefined;
    inline for (0..demos.len) |i| strips[i] = strip(ui, s, i);
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "Segmented", "A compact set of mutually exclusive or combinable options in one strip."),
        &strips,
        common.example(ui, "Multiple selection.", common.demo(ui, .{
            zx.segmented(ui, .{ .items = &labeled, .sel = -1, .mode = .multiple, .selranges = ranges, .on_selectranges = .ranges }, .{}),
        }, ui.fmt("Selected: {d}", .{zx.selrangesCount(ranges)}))),
    });
}
