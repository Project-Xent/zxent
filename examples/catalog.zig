const std = @import("std");
const zxent = @import("zxent");
const c = zxent.c;

pub fn main() void {
    const desc: *const c.XtkCtrlDesc = c.xtk_catalog_control(c.XTK_CTRL_BUTTON);
    var props: u32 = 0;
    for (desc.properties[0 .. c.XTK_PROP_STANDARD_COUNT / 32 + 1]) |word| props += @popCount(word);
    std.debug.print("{s} props={d} events={d}\n", .{ std.mem.span(desc.name), props, desc.event_count });
}
