pub const has_hal: bool = true;
pub const has_board: bool = false;
pub const cpu_name: []const u8 = "cortex_m3";
pub const chip_name: []const u8 = "STM32F103C8";
pub const board_name: ?[]const u8 = null;
pub const @"build.MicroBuild(.{ .esp = false, .gd32 = false, .samd51 = false, .atmega = false, .nrf5x = false, .lpc = false, .mcx = false, .rp2xxx = false, .stm32 = true, .ch32v = false, .msp430 = false, .tm4c = false }).add_firmware.EndOfStack" = struct {
    address: ?usize = null,
    symbol_name: ?[]const u8 = null,
};
pub const end_of_stack: @"build.MicroBuild(.{ .esp = false, .gd32 = false, .samd51 = false, .atmega = false, .nrf5x = false, .lpc = false, .mcx = false, .rp2xxx = false, .stm32 = true, .ch32v = false, .msp430 = false, .tm4c = false }).add_firmware.EndOfStack" = .{
    .address = 536891392,
    .symbol_name = null,
};
pub const ram_image: bool = false;
