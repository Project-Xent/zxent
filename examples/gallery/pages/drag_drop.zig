const std = @import("std");
const zx = @import("zxent");
const common = @import("../common.zig");

extern "kernel32" fn GetModuleFileNameW(module: ?*anyopaque, buf: [*]u16, size: u32) callconv(.winapi) u32;

pub const State = struct {
    hover: bool = false,
    files: bool = false,
    dropped: common.Str = .{},
    has_drop: bool = false,
    done: i32 = -1,
};

pub const Msg = union(enum) {
    hover: bool,
    files: []const u8,
    text: []const u8,
    done: i32,
};

pub fn update(s: *State, msg: Msg) void {
    switch (msg) {
        .hover => |v| s.hover = v,
        .files => |t| drop(s, t, true),
        .text => |t| drop(s, t, false),
        .done => |d| s.done = d,
    }
}

fn drop(s: *State, text: []const u8, files: bool) void {
    s.dropped.set(text);
    s.has_drop = true;
    s.files = files;
}

fn exePath(ui: anytype) []const u8 {
    var wide: [512]u16 = undefined;
    const n = GetModuleFileNameW(null, &wide, wide.len);
    if (n == 0 or n >= wide.len) return "";
    const out = ui.alloc(u8, n * 3);
    const len = std.unicode.utf16LeToUtf8(out, wide[0..n]) catch return "";
    return out[0..len];
}

fn completed(s: *const State) []const u8 {
    const lines = [_][]const u8{ "Last drag was cancelled.", "Last drag was copied.", "Last drag was moved.", "Last drag was linked." };
    if (s.done < 0 or s.done > 3) return "Drag a card into Explorer, another app, or the target above.";
    return lines[@intCast(s.done)];
}

fn source(ui: anytype, label: []const u8, text: []const u8, files: []const u8) zx.El {
    return zx.column(ui, .{ .dragtext = text, .dragfiles = files, .on_dragcompleted = .done }, .{
        common.card(ui, .{}, .{zx.text(ui, label, .{ .fontsize = 14 })}),
    });
}

pub fn view(s: *const State, ui: anytype) zx.El {
    const prompt = if (s.hover) "Release to drop." else "Drag files from Explorer or text from another app onto this card.";
    const result = if (s.has_drop) s.dropped.get() else "Nothing dropped yet.";
    const target = zx.column(ui, .{ .drop = .copy, .on_draghover = .hover, .on_dropfiles = .files, .on_droptext = .text }, .{
        common.card(ui, .{ .gap = 12, .items = .stretch }, .{
            zx.text(ui, prompt, .{ .fontsize = 14, .fontweight = .semi_bold }),
            zx.text(ui, if (s.files) "Files:" else "Text:", .{ .fontsize = 12 }),
            zx.text(ui, result, .{ .fontsize = 14 }),
        }),
    });
    return zx.column(ui, .{ .gap = 20, .items = .stretch }, .{
        common.header(ui, "Drag and drop", "OLE drag and drop: drop targets, drag sources, and the system drag image."),
        common.example(ui, "A drop target that copies files or text.", target),
        common.example(ui, "Drag sources. The file card offers this gallery's executable.", zx.column(ui, .{ .gap = 12, .items = .start }, .{
            zx.row(ui, .{ .gap = 12 }, .{
                source(ui, "Drag this text", "Hello from Xent", ""),
                source(ui, "Drag this program file", "", exePath(ui)),
            }),
            zx.text(ui, completed(s), .{ .fontsize = 14 }),
        })),
    });
}
