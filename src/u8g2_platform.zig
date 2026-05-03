const board_init = @import("board_init.zig");
const config = @import("config.zig");
const microzig = @import("microzig");
const c = @cImport({
    @cInclude("u8g2_microzig.h");
});

const stm32 = microzig.hal;
const Duration = microzig.drivers.time.Duration;
const I2CAddress = stm32.i2c.Address;

const oled_address = I2CAddress.new(config.oled.address);
const oled_timeout = Duration.from_ms(config.oled.timeout_ms);

var i2c_tx_buffer: [256]u8 = undefined;
var i2c_tx_len: usize = 0;

export fn u8x8_byte_microzig_i2c(
    _: ?*c.u8x8_t,
    msg: u8,
    arg_int: u8,
    arg_ptr: ?*anyopaque,
) callconv(.c) u8 {
    switch (msg) {
        c.U8X8_MSG_BYTE_INIT => return 1,
        c.U8X8_MSG_BYTE_START_TRANSFER => return startI2cTransfer(),
        c.U8X8_MSG_BYTE_SEND => return appendI2cBytes(arg_ptr, arg_int),
        c.U8X8_MSG_BYTE_END_TRANSFER => return flushI2cTransfer(),
        c.U8X8_MSG_BYTE_SET_DC => return 1,
        else => return 1,
    }
}

export fn u8x8_gpio_and_delay_microzig(
    _: ?*c.u8x8_t,
    msg: u8,
    arg_int: u8,
    _: ?*anyopaque,
) callconv(.c) u8 {
    switch (msg) {
        c.U8X8_MSG_GPIO_AND_DELAY_INIT => return 1,
        c.U8X8_MSG_DELAY_MILLI => stm32.time.sleep_ms(arg_int),
        c.U8X8_MSG_DELAY_10MICRO => stm32.time.sleep_us(@as(u64, arg_int) * 10),
        c.U8X8_MSG_DELAY_100NANO, c.U8X8_MSG_DELAY_NANO => asm volatile ("nop"),
        c.U8X8_MSG_DELAY_I2C => stm32.time.sleep_us(if (arg_int <= 2) 5 else 2),
        else => {},
    }
    return 1;
}

fn startI2cTransfer() u8 {
    i2c_tx_len = 0;
    return 1;
}

fn appendI2cBytes(arg_ptr: ?*anyopaque, arg_int: u8) u8 {
    const src: [*]const u8 = @ptrCast(arg_ptr orelse return 0);
    const len: usize = arg_int;
    if (i2c_tx_len + len > i2c_tx_buffer.len) return 0;

    @memcpy(i2c_tx_buffer[i2c_tx_len .. i2c_tx_len + len], src[0..len]);
    i2c_tx_len += len;
    return 1;
}

fn flushI2cTransfer() u8 {
    if (i2c_tx_len == 0) return 1;
    board_init.i2c1.write_blocking(
        oled_address,
        i2c_tx_buffer[0..i2c_tx_len],
        oled_timeout,
    ) catch {
        board_init.i2c1.clear_errors();
        return 0;
    };
    i2c_tx_len = 0;
    return 1;
}
