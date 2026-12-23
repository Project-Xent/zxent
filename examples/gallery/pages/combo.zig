const std = @import("std");
const zx = @import("zxent");
const common = @import("../common.zig");

const colors = [_][]const u8{ "Blue", "Green", "Red", "Yellow" };
const fonts = [_][]const u8{
    "Arial",       "Bahnschrift",     "Cambria",      "Candara",      "Comic Sans MS", "Consolas", "Constantia",     "Corbel",
    "Courier New", "Ebrima",          "Gabriola",     "Gadugi",       "Georgia",       "Impact",   "Lucida Console", "MS Gothic",
    "MV Boli",     "Marlett",         "Segoe Print",  "Segoe Script", "Segoe UI",      "SimSun",   "Sylfaen",        "Symbol",
    "Tahoma",      "Times New Roman", "Trebuchet MS", "Verdana",
};

pub const State = struct {
    color: i32 = -1,
    font: i32 = -1,
    drop_font: i32 = -1,
    open: bool = false,
    edit: i32 = -1,
    submitted: zx.Str = .{},
};

pub const Msg = union(enum) {
    color: i32,
    font: i32,
    drop_font: i32,
    open: bool,
    toggle_open,
    edit: i32,
    submit: []const u8,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .color => |i| s.color = i,
        .font => |i| s.font = i,
        .drop_font => |i| s.drop_font = i,
        .open => |v| s.open = v,
        .toggle_open => s.open = !s.open,
        .edit => |i| s.edit = i,
        .submit => |t| {
            s.submitted.set(t);
        },
    }
}

fn picked(ui: anytype, list: []const []const u8, i: i32) []const u8 {
    return if (i >= 0) ui.fmt("Selected: {s}", .{list[@intCast(i)]}) else "Nothing selected yet";
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const edit_out = if (s.edit >= 0) picked(ui, &colors, s.edit) else if (s.submitted.get().len > 0) ui.fmt("Submitted: {s}", .{s.submitted.get()}) else "Nothing submitted yet";
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "ComboBox", "Use a ComboBox to let the user pick one item from a drop-down list."),
        common.example(ui, "A ComboBox with items defined inline.", common.demo(ui, .{
            zx.combo(ui, "Pick a color", .{ .items = &colors, .sel = s.color, .textsearch = false, .on_select = .color }),
        }, picked(ui, &colors, s.color))),
        common.example(ui, "A ComboBox with a long scrolling list.", common.demo(ui, .{
            zx.combo(ui, "Pick a font", .{ .items = &fonts, .sel = s.font, .on_select = .font }),
        }, picked(ui, &fonts, s.font))),
        common.example(ui, "An editable ComboBox: type to highlight a match, press Enter to submit any text.", common.demo(ui, .{
            zx.combo(ui, "Type or pick a color", .{ .items = &colors, .sel = s.edit, .editable = true, .on_select = .edit, .on_submit = .submit }),
        }, edit_out)),
        common.example(ui, "A ComboBox with a controlled drop-down and a short max height.", common.demo(ui, .{
            zx.combo(ui, "Controlled drop-down", .{ .items = &fonts, .sel = s.drop_font, .maxdropdownh = 200, .open = s.open, .on_select = .drop_font, .on_open = .open }),
            zx.button(ui, "Toggle drop-down", .{ .on_invoke = .toggle_open }),
        }, ui.fmt("Selected: {s} | Open: {}", .{ if (s.drop_font >= 0) fonts[@intCast(s.drop_font)] else "none", s.open }))),
    });
}
