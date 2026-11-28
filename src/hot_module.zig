const user = @import("zxent_app");
const hot = @import("zxent").hot;

comptime {
    @export(&user.app.Hot.entry, .{ .name = hot.symbol });
}
