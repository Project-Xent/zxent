const std = @import("std");
const zx = @import("zxent");

extern "c" fn access(path: [*:0]const u8, mode: c_int) c_int;
extern "kernel32" fn GetTempPathA(nBufferLength: u32, lpBuffer: [*]u8) callconv(.winapi) u32;
extern "kernel32" fn CreateDirectoryA(lpPathName: [*:0]const u8, lpSecurityAttributes: ?*anyopaque) callconv(.winapi) c_int;
extern "kernel32" fn CreateFileA(lpFileName: [*:0]const u8, dwDesiredAccess: u32, dwShareMode: u32, lpSecurityAttributes: ?*anyopaque, dwCreationDisposition: u32, dwFlagsAndAttributes: u32, hTemplateFile: ?*anyopaque) callconv(.winapi) ?*anyopaque;
extern "kernel32" fn WriteFile(hFile: ?*anyopaque, lpBuffer: [*]const u8, nNumberOfBytesToWrite: u32, lpNumberOfBytesWritten: ?*u32, lpOverlapped: ?*anyopaque) callconv(.winapi) c_int;
extern "kernel32" fn CloseHandle(hObject: ?*anyopaque) callconv(.winapi) c_int;

const Asset = struct { name: []const u8, data: []const u8 };

const embedded = [_]Asset{
    .{ .name = "logo.svg", .data = @embedFile("assets/logo.svg") },
    .{ .name = "spinner.gif", .data = @embedFile("assets/spinner.gif") },
    .{ .name = "bounce.png", .data = @embedFile("assets/bounce.png") },
    .{ .name = "frame.png", .data = @embedFile("assets/frame.png") },
};

fn ensureFile(zpath: [:0]const u8, data: []const u8) bool {
    if (access(zpath.ptr, 0) == 0) return true;
    const h = CreateFileA(zpath.ptr, 0x40000000, 0, null, 2, 0x80, null) orelse return false;
    defer _ = CloseHandle(h);
    if (@intFromPtr(h) == std.math.maxInt(usize)) return false;
    var written: u32 = 0;
    return WriteFile(h, data.ptr, @intCast(data.len), &written, null) != 0 and written == data.len;
}

pub fn asset(name: []const u8) u64 {
    const data = for (embedded) |a| {
        if (std.mem.eql(u8, a.name, name)) break a.data;
    } else return 0;

    var tmp: [260]u8 = undefined;
    const n = GetTempPathA(tmp.len, &tmp);
    if (n == 0 or n >= tmp.len) return 0;

    var dir_buf: [320]u8 = undefined;
    const dir = std.fmt.bufPrint(dir_buf[0 .. dir_buf.len - 1], "{s}zxent_gallery", .{tmp[0..n]}) catch return 0;
    dir_buf[dir.len] = 0;
    _ = CreateDirectoryA(dir_buf[0..dir.len :0].ptr, null);

    var path_buf: [512]u8 = undefined;
    const p = std.fmt.bufPrint(path_buf[0 .. path_buf.len - 1], "{s}\\{s}", .{ dir, name }) catch return 0;
    path_buf[p.len] = 0;
    const zpath: [:0]const u8 = path_buf[0..p.len :0];
    if (!ensureFile(zpath, data)) return 0;
    return zx.c.flux_image_respath(zpath.ptr);
}

pub fn wallpaper() u64 {
    const win_path = "C:\\Windows\\Web\\Wallpaper\\Windows\\img0.jpg";
    if (access(win_path, 0) == 0) return zx.c.flux_image_respath(win_path);
    return asset("frame.png");
}
