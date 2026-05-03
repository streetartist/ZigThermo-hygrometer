const board_init = @import("board_init.zig");
const config = @import("config.zig");
const microzig = @import("microzig");

const stm32 = microzig.hal;

pub const Reading = struct {
    humidity: u8,
    temperature: u8,
};

pub const Error = error{
    Timeout,
    Checksum,
};

pub fn init() void {
    releaseBus();
}

pub fn read() Error!Reading {
    var data = [_]u8{0} ** 5;

    driveLow();
    stm32.time.sleep_ms(config.dht11.start_low_ms);
    releaseBus();
    stm32.time.sleep_us(config.dht11.start_release_us);

    try waitLevel(0, config.dht11.edge_timeout_us);
    try waitLevel(1, config.dht11.edge_timeout_us);
    try waitLevel(0, config.dht11.edge_timeout_us);

    for (0..40) |bit_index| {
        try waitLevel(1, config.dht11.edge_timeout_us);
        const high_start = nowUs();
        try waitLevel(0, config.dht11.data_low_timeout_us);
        const high_width = nowUs() - high_start;

        if (high_width > config.dht11.one_threshold_us) {
            data[bit_index / 8] |= @as(u8, 0x80) >> @as(u3, @intCast(bit_index & 7));
        }
    }

    const checksum: u8 = data[0] +% data[1] +% data[2] +% data[3];
    if (checksum != data[4]) return Error.Checksum;

    return .{ .humidity = data[0], .temperature = data[2] };
}

fn pin() stm32.gpio.Pin {
    return board_init.pins.dht11_data;
}

fn driveLow() void {
    const data_pin = pin();
    data_pin.put(0);
    data_pin.set_output_mode(.general_purpose_open_drain, .max_2MHz);
}

fn releaseBus() void {
    const data_pin = pin();
    data_pin.put(1);
    data_pin.set_input_mode(.floating);
}

fn nowUs() u64 {
    return stm32.time.get_time_since_boot().to_us();
}

fn waitLevel(level: u1, timeout_us: u64) Error!void {
    const start = nowUs();
    while (pin().read() != level) {
        if (nowUs() - start > timeout_us) return Error.Timeout;
    }
}
