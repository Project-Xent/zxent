const zx = @import("zxent");
const common = @import("../common.zig");

pub const State = struct {
    name: common.Str = .{},
    password: common.Str = .{},
};

pub const Msg = union(enum) {
    name: []const u8,
    password: []const u8,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .name => |t| s.name.set(t),
        .password => |t| s.password.set(t),
    }
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const name = s.name.get();
    const chars = s.password.get().len;
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "TextBox", "A TextBox posts its content on every edit; the model decides what to keep."),
        common.example(ui, "A simple TextBox.", common.demo(ui, .{
            zx.textbox(ui, "Enter your name", .{ .w = 300, .text = name, .on_change = .name }),
        }, if (name.len > 0) ui.fmt("Hello, {s}!", .{name}) else "Waiting for input…")),
        common.example(ui, "A PasswordBox hides what you type.", common.demo(ui, .{
            zx.password(ui, "Enter a password", .{ .w = 300, .text = s.password.get(), .on_change = .password }),
        }, ui.fmt("{d} character{s}", .{ chars, if (chars == 1) "" else "s" }))),
    });
}
