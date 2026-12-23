const std = @import("std");
const Translator = @import("translate_c").Translator;

const libs = [_][]const u8{
    "fluxent",
    "xtk",
    "xent_core",
    "cwinrt-rt",
    "cwinrt-bindings-foundation",
    "cwinrt-bindings-ui-composition",
    "cwinrt-bindings-ui-composition-interactions",
    "cwinrt-bindings-ui-viewmanagement",
    "cwinrt-bindings-globalization",
    "cwinrt-bindings-globalization-datetimeformatting",
    "cwinrt-bindings-globalization-numberformatting",
    "cwinrt-bindings-data-text",
    "cwinrt-bindings-system-userprofile",
    "cwinrt-bindings-ui-input",
};

const syslinks = [_][]const u8{
    "user32",  "gdi32",         "dcomp",            "d2d1",                         "d3d11",                               "dxgi",          "dwrite",
    "dwmapi",  "ole32",         "oleaut32",         "uuid",                         "uxtheme",                             "imm32",         "advapi32",
    "shell32", "coremessaging", "uiautomationcore", "api-ms-win-core-winrt-l1-1-0", "api-ms-win-core-winrt-string-l1-1-0", "windowscodecs",
};

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});
    const xent = b.option([]const u8, "xent", "Directory holding xent-core, xent-kit and fluxent") orelse "..";
    const bundle = b.option([]const u8, "xent-bundle", "Root of an extracted xent release bundle");
    const hot = b.option(bool, "hot", "Link the xent_dev runtime and build each example as a host plus a hot-reloadable view module") orelse false;
    const tree_arch = if (target.result.cpu.arch == .aarch64) "arm64" else "x86_64";
    const lib_dir = if (bundle) |root| b.fmt("{s}/lib", .{root}) else b.fmt("{s}/fluxent/build/mingw/{s}/{s}", .{ xent, tree_arch, if (optimize == .debug) "debug" else "release" });

    if (hot and bundle != null) @panic("-Dhot needs the xent source tree, not a release bundle");

    const t: Translator = .init(b.dependency("translate_c", .{}), .{
        .c_source_file = b.path(if (hot) "xent_hot.h" else "xent.h"),
        .target = target,
        .optimize = optimize,
    });
    if (bundle) |root| {
        t.addIncludePath(.{ .cwd_relative = b.fmt("{s}/include", .{root}) });
    } else for ([_][]const u8{ "xent-kit", "xent-core", "fluxent" }) |pkg| {
        t.addIncludePath(.{ .cwd_relative = b.fmt("{s}/{s}/include", .{ xent, pkg }) });
    }
    if (hot) t.addIncludePath(.{ .cwd_relative = b.fmt("{s}/fluxent/dev/include", .{xent}) });

    const options = b.addOptions();
    options.addOption(bool, "hot", hot);
    const zxent = b.addModule("zxent", .{
        .root_source_file = b.path("src/zxent.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    zxent.addImport("c", t.mod);
    zxent.addOptions("zxent_options", options);
    zxent.addLibraryPath(.{ .cwd_relative = lib_dir });
    if (hot) {
        zxent.addObjectFile(.{ .cwd_relative = b.fmt("{s}/libxent_dev.dll.a", .{lib_dir}) });
        b.installBinFile(b.fmt("{s}/libxent_dev.dll", .{lib_dir}), "libxent_dev.dll");
    } else for (if (bundle != null) &[_][]const u8{"xent"} else &libs) |lib| zxent.linkSystemLibrary(lib, .{ .preferred_link_mode = .static });
    for (syslinks) |lib| zxent.linkSystemLibrary(lib, .{});

    if (hot) {
        for ([_][]const u8{ "counter", "virtual_list" }) |name| addHotExample(b, zxent, name, xent, target, optimize);
        return;
    }

    for ([_][]const u8{ "catalog", "counter", "virtual_list", "navigation", "gallery" }) |name| {
        const source = if (std.mem.eql(u8, name, "gallery")) "examples/gallery/main.zig" else b.fmt("examples/{s}.zig", .{name});
        const exe_mod = b.createModule(.{
            .root_source_file = b.path(source),
            .target = target,
            .optimize = optimize,
        });
        exe_mod.addImport("zxent", zxent);
        const exe = b.addExecutable(.{ .name = name, .root_module = exe_mod });
        if (!std.mem.eql(u8, name, "catalog")) exe.subsystem = .windows;
        b.installArtifact(exe);
        const run = b.addRunArtifact(exe);
        b.step(b.fmt("run-{s}", .{name}), b.fmt("Run the {s} example", .{name})).dependOn(&run.step);
    }
}

fn addHotExample(b: *std.Build, zxent: *std.Build.Module, name: []const u8, xent: []const u8, target: std.Build.ResolvedTarget, optimize: std.builtin.OptimizeMode) void {
    const app_mod = b.createModule(.{ .root_source_file = b.path(b.fmt("examples/{s}.zig", .{name})), .target = target, .optimize = optimize });
    app_mod.addImport("zxent", zxent);

    const root = b.root.toString(b.allocator) catch @panic("out of memory");
    const cfg = b.addOptions();
    cfg.addOption([]const u8, "module", b.fmt("{s}_view.dll", .{name}));
    cfg.addOption([]const u8, "build", b.fmt("\"{s}\" build {s}-view -Dhot=true -Doptimize={s} -Dxent={s}", .{ b.graph.zig_exe, name, @tagName(optimize), xent }));
    cfg.addOption([]const u8, "watch", root);
    cfg.addOption([]const u8, "build_dir", root);

    const host_mod = b.createModule(.{ .root_source_file = b.path("src/hot_host.zig"), .target = target, .optimize = optimize });
    host_mod.addImport("zxent", zxent);
    host_mod.addImport("zxent_app", app_mod);
    host_mod.addOptions("zxent_hot_cfg", cfg);
    const exe = b.addExecutable(.{ .name = name, .root_module = host_mod });
    exe.subsystem = .windows;
    b.installArtifact(exe);

    const view_mod = b.createModule(.{ .root_source_file = b.path("src/hot_module.zig"), .target = target, .optimize = optimize });
    view_mod.addImport("zxent", zxent);
    view_mod.addImport("zxent_app", app_mod);
    const view = b.addLibrary(.{ .name = b.fmt("{s}_view", .{name}), .linkage = .dynamic, .root_module = view_mod });
    const install_view = b.addInstallArtifact(view, .{ .pdb_dir = .disabled, .implib_dir = .disabled });
    b.getInstallStep().dependOn(&install_view.step);
    b.step(b.fmt("{s}-view", .{name}), b.fmt("Build the hot-reloadable view module of {s}", .{name})).dependOn(&install_view.step);

    const run = b.addRunArtifact(exe);
    run.step.dependOn(b.getInstallStep());
    b.step(b.fmt("run-{s}", .{name}), b.fmt("Run the {s} example with hot reload", .{name})).dependOn(&run.step);
}
