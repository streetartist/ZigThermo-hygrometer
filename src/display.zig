const config = @import("config.zig");
const gfx = @import("graphics.zig");

pub const SensorState = union(enum) {
    waiting,
    ready: struct {
        temperature: u8,
        humidity: u8,
    },
};

pub fn init() void {
    gfx.init();
}

pub fn drawDashboard(state: SensorState) void {
    gfx.clear();
    drawShell();
    drawLabels();
    drawValues(state);
    gfx.send();
}

fn drawShell() void {
    gfx.frame(0, 0, 128, 64);
    gfx.box(0, 0, 128, 11);
    gfx.color(0);
    gfx.text(config.display.title_x, config.display.title_y, "DHT11");
    gfx.color(1);
}

fn drawLabels() void {
    gfx.text(7, 33, "温度");
    gfx.text(7, 56, "湿度");
}

fn drawValues(state: SensorState) void {
    switch (state) {
        .waiting => {
            gfx.text(48, 29, "--");
            gfx.text(48, 52, "--");
            gfx.text(78, 29, "WAIT");
            gfx.text(78, 52, "DATA");
        },
        .ready => |reading| {
            gfx.u8Text(48, 29, reading.temperature);
            gfx.text(68, 29, "C");
            drawBar(78, 23, reading.temperature, 50);

            gfx.u8Text(48, 52, reading.humidity);
            gfx.text(68, 52, "%");
            drawBar(78, 46, reading.humidity, 100);
        },
    }
}

fn drawBar(x: u8, y: u8, value: u8, max: u8) void {
    var width: u8 = @intCast((@as(u16, value) * 48) / max);
    if (width > 48) width = 48;

    gfx.frame(x, y, 50, 6);
    if (width > 0) gfx.box(x + 1, y + 1, width, 4);
}
