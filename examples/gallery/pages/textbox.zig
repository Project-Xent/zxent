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
};

pub const Msg = union(enum) {
    name: []const u8,
    password: []const u8,
    notes: []const u8,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .name => |t| s.name.set(t),
        .password => |t| s.password.set(t),
        .notes => |t| s.notes.set(t),
    }
}

fn countLines(text: []const u8) usize {
    if (text.len == 0) return 0;
    return 1 + std.mem.count(u8, text, "\n");
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const name = s.name.get();
    const chars = s.password.get().len;
    const notes = s.notes.get();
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
            notes.len,
            if (notes.len == 1) "" else "s",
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
    });
}
