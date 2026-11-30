const std = @import("std");
const zx = @import("zxent");

extern "c" fn getenv(name: [*:0]const u8) ?[*:0]const u8;
extern "c" fn fopen(path: [*:0]const u8, mode: [*:0]const u8) ?*anyopaque;
extern "c" fn fclose(f: *anyopaque) c_int;
extern "c" fn fread(buf: [*]u8, size: usize, n: usize, f: *anyopaque) usize;
extern "c" fn fwrite(buf: [*]const u8, size: usize, n: usize, f: *anyopaque) usize;

pub const default: i32 = 1;

fn path(buf: []u8) ?[:0]const u8 {
    const base = getenv("LOCALAPPDATA") orelse return null;
    const dir = std.mem.span(base);
    if (dir.len == 0) return null;
    const text = std.fmt.bufPrint(buf, "{s}\\fluxent-gallery.ini\x00", .{dir}) catch return null;
    return text[0 .. text.len - 1 :0];
}

pub fn load() i32 {
    var pbuf: [512]u8 = undefined;
    const p = path(&pbuf) orelse return default;
    const f = fopen(p.ptr, "rb") orelse return default;
    defer _ = fclose(f);
    var data: [64]u8 = undefined;
    const n = fread(&data, 1, data.len, f);
    const prefix = "backdrop=";
    if (n <= prefix.len or !std.mem.startsWith(u8, data[0..n], prefix)) return default;
    const digits = std.mem.trim(u8, data[prefix.len..n], " \r\n\t");
    const v = std.fmt.parseInt(i32, digits, 10) catch return default;
    return if (v < 0 or v > 3) default else v;
}

pub fn apply(index: i32) void {
    if (zx.currentWindow()) |w| zx.c.flux_window_setbackdrop(w, index);
    var pbuf: [512]u8 = undefined;
    const p = path(&pbuf) orelse return;
    const f = fopen(p.ptr, "wb") orelse return;
    defer _ = fclose(f);
    var line: [32]u8 = undefined;
    const text = std.fmt.bufPrint(&line, "backdrop={d}\n", .{index}) catch return;
    _ = fwrite(text.ptr, 1, text.len, f);
}
