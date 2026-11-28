const user = @import("zxent_app");
const cfg = @import("zxent_hot_cfg");

pub fn main() u8 {
    return user.app.runHot(.{ .module = cfg.module, .build = cfg.build, .watch = cfg.watch, .build_dir = cfg.build_dir });
}
