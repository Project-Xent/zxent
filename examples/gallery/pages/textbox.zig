const std = @import("std");
const zx = @import("zxent");
const common = @import("../common.zig");

const readonly_log =
    "Build log (read-only scrollable)\n" ++
    "[1/4] Configure llvm-mingw C23 target\n" ++
    "[2/4] Compile xent-core DirectWrite backend\n" ++
    "[3/4] Verify WinUI TextBox top alignment\n" ++
    "[4/4] Package 60fps composition assets\n" ++
    "Done: 0 warnings, 0 errors.";

pub const State = struct {
    name: common.Str = .{},
    password: common.Str = .{},
    notes: common.Str = .{},
    sel_text: ?common.Str = null,
    sel_start: i32 = 0,
    sel_length: i32 = 0,
    pastes: i32 = 0,
    sel_push: u32 = 0,
};

pub const Msg = union(enum) {
    name: []const u8,
    password: []const u8,
    notes: []const u8,
    sel_text: []const u8,
    sel: struct { f32, f32 },
    sel_five,
    paste: []const u8,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .name => |t| s.name.set(t),
        .password => |t| s.password.set(t),
        .notes => |t| s.notes.set(t),
        .sel_text => |t| {
            if (s.sel_text == null) s.sel_text = .{};
            s.sel_text.?.set(t);
        },
        .sel => |r| {
            s.sel_start = @trunc(r[0]);
            s.sel_length = @trunc(r[1]);
        },
        .sel_five => {
            s.sel_start = 0;
            s.sel_length = 5;
            s.sel_push += 1;
        },
        .paste => s.pastes += 1,
    }
}

pub fn leave(s: *State) void {
    s.sel_push = 0;
}

fn runes(text: []const u8) usize {
    return std.unicode.utf8CountCodepoints(text) catch text.len;
}

fn countLines(text: []const u8) usize {
    if (text.len == 0) return 0;
    return 1 + std.mem.count(u8, text, "\n");
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const name = s.name.get();
    const chars = runes(s.password.get());
    const notes = s.notes.get();
    const nchars = runes(notes);
    const nlines = countLines(notes);
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "TextBox", "A TextBox posts its content on every edit; the model decides what to keep."),
        common.example(ui, "A simple TextBox.", common.demo(ui, .{
            zx.textbox(ui, "Enter your name", .{ .w = 300, .text = name, .on_change = .name }),
        }, if (name.len > 0) ui.fmt("Hello, {s}!", .{name}) else "Waiting for input…")),
        common.example(ui, "A PasswordBox hides what you type.", common.demo(ui, .{
            zx.password(ui, "Enter a password", .{ .w = 300, .text = s.password.get(), .on_change = .password }),
        }, ui.fmt("{d} character{s}", .{ chars, if (chars == 1) "" else "s" }))),
        common.example(ui, "A multiline TextBox.", common.demo(ui, .{
            zx.textbox(ui, "Enter notes (Enter inserts a newline)", .{
                .w = 380,
                .h = 120,
                .text = notes,
                .multiline = true,
                .on_change = .notes,
            }),
        }, ui.fmt("{d} character{s}, {d} line{s}", .{
            nchars,
            if (nchars == 1) "" else "s",
            nlines,
            if (nlines == 1) "" else "s",
        }))),
        common.example(ui, "A read-only multiline TextBox.", common.demo(ui, .{
            zx.textbox(ui, "", .{
                .w = 380,
                .h = 96,
                .text = readonly_log,
                .multiline = true,
                .readonly = true,
            }),
        }, "Scrollable read-only log")),
        common.example(ui, "Controlled selection and paste notification.", common.demo(ui, .{
            zx.column(ui, .{ .gap = 8, .items = .start }, .{
                zx.textbox(ui, "Select or paste here", .{
                    .w = 340,
                    .text = if (s.sel_text) |t| t.get() else "Hello Xent TextBox",
                    .focus = if (s.sel_push > 0) s.sel_push else null,
                    .selstart = s.sel_start,
                    .sellength = s.sel_length,
                    .on_change = .sel_text,
                    .on_selection = .sel,
                    .on_paste = .paste,
                }),
                zx.button(ui, "Select first 5", .{ .on_invoke = .sel_five }),
            }),
        }, ui.fmt("Selection: {d}, {d} | Pastes: {d}", .{ s.sel_start, s.sel_length, s.pastes }))),
    });
}
