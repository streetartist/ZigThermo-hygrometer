const c = @cImport({
    @cInclude("u8g2_microzig.h");
});
const u8g2_platform = @import("u8g2_platform.zig");

pub fn init() void {
    _ = u8g2_platform;
    c.u8g2_microzig_init();
}

pub fn clear() void {
    c.u8g2_microzig_clear();
}

pub fn send() void {
    c.u8g2_microzig_send();
}

pub fn color(value: u1) void {
    c.u8g2_microzig_set_draw_color(value);
}

pub fn frame(x: u8, y: u8, w: u8, h: u8) void {
    c.u8g2_microzig_draw_frame(x, y, w, h);
}

pub fn box(x: u8, y: u8, w: u8, h: u8) void {
    c.u8g2_microzig_draw_box(x, y, w, h);
}

pub fn text(x: u8, baseline_y: u8, value: [*:0]const u8) void {
    c.u8g2_microzig_draw_text(x, baseline_y, value);
}

pub fn u8Text(x: u8, baseline_y: u8, value: u8) void {
    c.u8g2_microzig_draw_u8(x, baseline_y, value);
}
