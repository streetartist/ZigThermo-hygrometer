pub const __builtin_bswap16 = @import("std").zig.c_builtins.__builtin_bswap16;
pub const __builtin_bswap32 = @import("std").zig.c_builtins.__builtin_bswap32;
pub const __builtin_bswap64 = @import("std").zig.c_builtins.__builtin_bswap64;
pub const __builtin_signbit = @import("std").zig.c_builtins.__builtin_signbit;
pub const __builtin_signbitf = @import("std").zig.c_builtins.__builtin_signbitf;
pub const __builtin_popcount = @import("std").zig.c_builtins.__builtin_popcount;
pub const __builtin_ctz = @import("std").zig.c_builtins.__builtin_ctz;
pub const __builtin_clz = @import("std").zig.c_builtins.__builtin_clz;
pub const __builtin_sqrt = @import("std").zig.c_builtins.__builtin_sqrt;
pub const __builtin_sqrtf = @import("std").zig.c_builtins.__builtin_sqrtf;
pub const __builtin_sin = @import("std").zig.c_builtins.__builtin_sin;
pub const __builtin_sinf = @import("std").zig.c_builtins.__builtin_sinf;
pub const __builtin_cos = @import("std").zig.c_builtins.__builtin_cos;
pub const __builtin_cosf = @import("std").zig.c_builtins.__builtin_cosf;
pub const __builtin_exp = @import("std").zig.c_builtins.__builtin_exp;
pub const __builtin_expf = @import("std").zig.c_builtins.__builtin_expf;
pub const __builtin_exp2 = @import("std").zig.c_builtins.__builtin_exp2;
pub const __builtin_exp2f = @import("std").zig.c_builtins.__builtin_exp2f;
pub const __builtin_log = @import("std").zig.c_builtins.__builtin_log;
pub const __builtin_logf = @import("std").zig.c_builtins.__builtin_logf;
pub const __builtin_log2 = @import("std").zig.c_builtins.__builtin_log2;
pub const __builtin_log2f = @import("std").zig.c_builtins.__builtin_log2f;
pub const __builtin_log10 = @import("std").zig.c_builtins.__builtin_log10;
pub const __builtin_log10f = @import("std").zig.c_builtins.__builtin_log10f;
pub const __builtin_abs = @import("std").zig.c_builtins.__builtin_abs;
pub const __builtin_labs = @import("std").zig.c_builtins.__builtin_labs;
pub const __builtin_llabs = @import("std").zig.c_builtins.__builtin_llabs;
pub const __builtin_fabs = @import("std").zig.c_builtins.__builtin_fabs;
pub const __builtin_fabsf = @import("std").zig.c_builtins.__builtin_fabsf;
pub const __builtin_floor = @import("std").zig.c_builtins.__builtin_floor;
pub const __builtin_floorf = @import("std").zig.c_builtins.__builtin_floorf;
pub const __builtin_ceil = @import("std").zig.c_builtins.__builtin_ceil;
pub const __builtin_ceilf = @import("std").zig.c_builtins.__builtin_ceilf;
pub const __builtin_trunc = @import("std").zig.c_builtins.__builtin_trunc;
pub const __builtin_truncf = @import("std").zig.c_builtins.__builtin_truncf;
pub const __builtin_round = @import("std").zig.c_builtins.__builtin_round;
pub const __builtin_roundf = @import("std").zig.c_builtins.__builtin_roundf;
pub const __builtin_strlen = @import("std").zig.c_builtins.__builtin_strlen;
pub const __builtin_strcmp = @import("std").zig.c_builtins.__builtin_strcmp;
pub const __builtin_object_size = @import("std").zig.c_builtins.__builtin_object_size;
pub const __builtin___memset_chk = @import("std").zig.c_builtins.__builtin___memset_chk;
pub const __builtin_memset = @import("std").zig.c_builtins.__builtin_memset;
pub const __builtin___memcpy_chk = @import("std").zig.c_builtins.__builtin___memcpy_chk;
pub const __builtin_memcpy = @import("std").zig.c_builtins.__builtin_memcpy;
pub const __builtin_expect = @import("std").zig.c_builtins.__builtin_expect;
pub const __builtin_nanf = @import("std").zig.c_builtins.__builtin_nanf;
pub const __builtin_huge_valf = @import("std").zig.c_builtins.__builtin_huge_valf;
pub const __builtin_inff = @import("std").zig.c_builtins.__builtin_inff;
pub const __builtin_isnan = @import("std").zig.c_builtins.__builtin_isnan;
pub const __builtin_isinf = @import("std").zig.c_builtins.__builtin_isinf;
pub const __builtin_isinf_sign = @import("std").zig.c_builtins.__builtin_isinf_sign;
pub const __has_builtin = @import("std").zig.c_builtins.__has_builtin;
pub const __builtin_assume = @import("std").zig.c_builtins.__builtin_assume;
pub const __builtin_unreachable = @import("std").zig.c_builtins.__builtin_unreachable;
pub const __builtin_constant_p = @import("std").zig.c_builtins.__builtin_constant_p;
pub const __builtin_mul_overflow = @import("std").zig.c_builtins.__builtin_mul_overflow;
pub const struct___va_list_1 = extern struct {
    __ap: ?*anyopaque = @import("std").mem.zeroes(?*anyopaque),
};
pub const __builtin_va_list = struct___va_list_1;
pub const __gnuc_va_list = __builtin_va_list;
pub const va_list = __builtin_va_list;
pub const struct_u8x8_display_info_struct = extern struct {
    chip_enable_level: u8 = @import("std").mem.zeroes(u8),
    chip_disable_level: u8 = @import("std").mem.zeroes(u8),
    post_chip_enable_wait_ns: u8 = @import("std").mem.zeroes(u8),
    pre_chip_disable_wait_ns: u8 = @import("std").mem.zeroes(u8),
    reset_pulse_width_ms: u8 = @import("std").mem.zeroes(u8),
    post_reset_wait_ms: u8 = @import("std").mem.zeroes(u8),
    sda_setup_time_ns: u8 = @import("std").mem.zeroes(u8),
    sck_pulse_width_ns: u8 = @import("std").mem.zeroes(u8),
    sck_clock_hz: u32 = @import("std").mem.zeroes(u32),
    spi_mode: u8 = @import("std").mem.zeroes(u8),
    i2c_bus_clock_100kHz: u8 = @import("std").mem.zeroes(u8),
    data_setup_time_ns: u8 = @import("std").mem.zeroes(u8),
    write_pulse_width_ns: u8 = @import("std").mem.zeroes(u8),
    tile_width: u8 = @import("std").mem.zeroes(u8),
    tile_height: u8 = @import("std").mem.zeroes(u8),
    default_x_offset: u8 = @import("std").mem.zeroes(u8),
    flipmode_x_offset: u8 = @import("std").mem.zeroes(u8),
    pixel_width: u16 = @import("std").mem.zeroes(u16),
    pixel_height: u16 = @import("std").mem.zeroes(u16),
};
pub const u8x8_display_info_t = struct_u8x8_display_info_struct;
pub const u8x8_t = struct_u8x8_struct;
pub const u8x8_char_cb = ?*const fn ([*c]u8x8_t, u8) callconv(.c) u16;
pub const u8x8_msg_cb = ?*const fn ([*c]u8x8_t, u8, u8, ?*anyopaque) callconv(.c) u8;
pub const struct_u8x8_struct = extern struct {
    display_info: [*c]const u8x8_display_info_t = @import("std").mem.zeroes([*c]const u8x8_display_info_t),
    next_cb: u8x8_char_cb = @import("std").mem.zeroes(u8x8_char_cb),
    display_cb: u8x8_msg_cb = @import("std").mem.zeroes(u8x8_msg_cb),
    cad_cb: u8x8_msg_cb = @import("std").mem.zeroes(u8x8_msg_cb),
    byte_cb: u8x8_msg_cb = @import("std").mem.zeroes(u8x8_msg_cb),
    gpio_and_delay_cb: u8x8_msg_cb = @import("std").mem.zeroes(u8x8_msg_cb),
    bus_clock: u32 = @import("std").mem.zeroes(u32),
    font: [*c]const u8 = @import("std").mem.zeroes([*c]const u8),
    encoding: u16 = @import("std").mem.zeroes(u16),
    x_offset: u8 = @import("std").mem.zeroes(u8),
    is_font_inverse_mode: u8 = @import("std").mem.zeroes(u8),
    i2c_address: u8 = @import("std").mem.zeroes(u8),
    i2c_started: u8 = @import("std").mem.zeroes(u8),
    utf8_state: u8 = @import("std").mem.zeroes(u8),
    gpio_result: u8 = @import("std").mem.zeroes(u8),
    debounce_default_pin_state: u8 = @import("std").mem.zeroes(u8),
    debounce_last_pin_state: u8 = @import("std").mem.zeroes(u8),
    debounce_state: u8 = @import("std").mem.zeroes(u8),
    debounce_result_msg: u8 = @import("std").mem.zeroes(u8),
};
pub const struct_u8x8_tile_struct = extern struct {
    tile_ptr: [*c]u8 = @import("std").mem.zeroes([*c]u8),
    cnt: u8 = @import("std").mem.zeroes(u8),
    x_pos: u8 = @import("std").mem.zeroes(u8),
    y_pos: u8 = @import("std").mem.zeroes(u8),
};
pub const u8x8_tile_t = struct_u8x8_tile_struct;
pub const u8log_t = struct_u8log_struct;
pub const u8log_cb = ?*const fn ([*c]u8log_t) callconv(.c) void;
pub const struct_u8log_struct = extern struct {
    aux_data: ?*anyopaque = @import("std").mem.zeroes(?*anyopaque),
    width: u8 = @import("std").mem.zeroes(u8),
    height: u8 = @import("std").mem.zeroes(u8),
    cb: u8log_cb = @import("std").mem.zeroes(u8log_cb),
    screen_buffer: [*c]u8 = @import("std").mem.zeroes([*c]u8),
    is_redraw_line_for_each_char: u8 = @import("std").mem.zeroes(u8),
    line_height_offset: i8 = @import("std").mem.zeroes(i8),
    cursor_x: u8 = @import("std").mem.zeroes(u8),
    cursor_y: u8 = @import("std").mem.zeroes(u8),
    redraw_line: u8 = @import("std").mem.zeroes(u8),
    is_redraw_line: u8 = @import("std").mem.zeroes(u8),
    is_redraw_all: u8 = @import("std").mem.zeroes(u8),
    is_redraw_all_required_for_next_nl: u8 = @import("std").mem.zeroes(u8),
};
pub extern fn u8x8_d_helper_display_setup_memory(u8x8: [*c]u8x8_t, display_info: [*c]const u8x8_display_info_t) void;
pub extern fn u8x8_d_helper_display_init(u8g2: [*c]u8x8_t) void;
pub extern fn u8x8_dummy_cb(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_SetupDefaults(u8x8: [*c]u8x8_t) void;
pub extern fn u8x8_Setup(u8x8: [*c]u8x8_t, display_cb: u8x8_msg_cb, cad_cb: u8x8_msg_cb, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8x8_DrawTile(u8x8: [*c]u8x8_t, x: u8, y: u8, cnt: u8, tile_ptr: [*c]u8) u8;
pub extern fn u8x8_SetupMemory(u8x8: [*c]u8x8_t) void;
pub extern fn u8x8_InitInterface(u8x8: [*c]u8x8_t) void;
pub extern fn u8x8_InitDisplay(u8x8: [*c]u8x8_t) void;
pub extern fn u8x8_SetPowerSave(u8x8: [*c]u8x8_t, is_enable: u8) void;
pub extern fn u8x8_SetFlipMode(u8x8: [*c]u8x8_t, mode: u8) void;
pub extern fn u8x8_SetContrast(u8x8: [*c]u8x8_t, value: u8) void;
pub extern fn u8x8_ClearDisplayWithTile(u8x8: [*c]u8x8_t, buf: [*c]const u8) void;
pub extern fn u8x8_ClearDisplay(u8x8: [*c]u8x8_t) void;
pub extern fn u8x8_FillDisplay(u8x8: [*c]u8x8_t) void;
pub extern fn u8x8_RefreshDisplay(u8x8: [*c]u8x8_t) void;
pub extern fn u8x8_ClearLine(u8x8: [*c]u8x8_t, line: u8) void;
pub extern fn u8x8_cad_SendCmd(u8x8: [*c]u8x8_t, cmd: u8) u8;
pub extern fn u8x8_cad_SendArg(u8x8: [*c]u8x8_t, arg: u8) u8;
pub extern fn u8x8_cad_SendMultipleArg(u8x8: [*c]u8x8_t, cnt: u8, arg: u8) u8;
pub extern fn u8x8_cad_SendData(u8x8: [*c]u8x8_t, cnt: u8, data: [*c]u8) u8;
pub extern fn u8x8_cad_StartTransfer(u8x8: [*c]u8x8_t) u8;
pub extern fn u8x8_cad_EndTransfer(u8x8: [*c]u8x8_t) u8;
pub extern fn u8x8_cad_vsendf(u8x8: [*c]u8x8_t, fmt: [*c]const u8, va: va_list) void;
pub extern fn u8x8_SendF(u8x8: [*c]u8x8_t, fmt: [*c]const u8, ...) void;
pub extern fn u8x8_cad_SendSequence(u8x8: [*c]u8x8_t, data: [*c]const u8) void;
pub extern fn u8x8_cad_empty(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_cad_110(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_gu800_cad_110(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_cad_001(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_cad_011(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_cad_100(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_cad_st7920_spi(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_cad_ssd13xx_i2c(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_cad_011_ssd13xx_i2c(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_cad_ssd13xx_fast_i2c(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_cad_st75256_i2c(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_cad_ld7032_i2c(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_cad_uc16xx_i2c(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_cad_uc1638_i2c(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_byte_SetDC(u8x8: [*c]u8x8_t, dc: u8) u8;
pub extern fn u8x8_byte_SendByte(u8x8: [*c]u8x8_t, byte: u8) u8;
pub extern fn u8x8_byte_SendBytes(u8x8: [*c]u8x8_t, cnt: u8, data: [*c]u8) u8;
pub extern fn u8x8_byte_StartTransfer(u8x8: [*c]u8x8_t) u8;
pub extern fn u8x8_byte_EndTransfer(u8x8: [*c]u8x8_t) u8;
pub extern fn u8x8_byte_empty(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_byte_4wire_sw_spi(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_byte_8bit_6800mode(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_byte_8bit_8080mode(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_byte_3wire_sw_spi(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_byte_set_ks0108_cs(u8x8: [*c]u8x8_t, arg: u8) void;
pub extern fn u8x8_byte_ks0108(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_byte_ssd13xx_sw_i2c(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_byte_sw_i2c(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_byte_sed1520(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_gpio_call(u8x8: [*c]u8x8_t, msg: u8, arg: u8) void;
pub extern fn u8x8_GetMenuEvent(u8x8: [*c]u8x8_t) u8;
pub extern fn u8x8_SetupStdio(u8x8: [*c]u8x8_t) void;
pub extern fn u8x8_Setup_SDL_128x64(u8x8: [*c]u8x8_t) void;
pub extern fn u8x8_Setup_SDL_240x160(u8x8: [*c]u8x8_t) void;
pub extern fn u8x8_Setup_SDL_256x128(u8x8: [*c]u8x8_t) void;
pub extern fn u8g_sdl_get_key() c_int;
pub extern fn u8x8_Setup_TGA_DESC(u8x8: [*c]u8x8_t) void;
pub extern fn u8x8_Setup_TGA_LCD(u8x8: [*c]u8x8_t) void;
pub extern fn tga_save(name: [*c]const u8) void;
pub extern fn u8x8_GetBitmapPixel(u8x8: [*c]u8x8_t, x: u16, y: u16) u8;
pub extern fn u8x8_SaveBitmapTGA(u8x8: [*c]u8x8_t, filename: [*c]const u8) void;
pub extern fn u8x8_SetupBitmap(u8x8: [*c]u8x8_t, pixel_width: u16, pixel_height: u16) void;
pub extern fn u8x8_ConnectBitmapToU8x8(u8x8: [*c]u8x8_t) u8;
pub extern fn u8x8_SetupLinuxFb(u8x8: [*c]u8x8_t, fbfd: c_int) void;
pub extern fn u8x8_LinuxFbSetActiveColor(color: u32) void;
pub extern fn u8x8_Setup_Utf8(u8x8: [*c]u8x8_t) void;
pub extern fn utf8_show() void;
pub extern fn u8x8_d_null_cb(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_uc1701_ea_dogs102(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_uc1701_mini12864(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1305_128x32_noname(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1305_128x32_adafruit(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1305_128x64_adafruit(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1305_128x64_raystar(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1306_128x64_noname(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1306_128x64_vcomh0(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1306_128x64_alt0(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1309_128x64_noname0(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1309_128x128_noname0(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1309_128x64_noname2(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1312_128x64_noname(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1312_128x32(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1312_120x32(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1312_120x28(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1306_2040x16(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1306_128x32_univision(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1306_128x32_winstar(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1306_102x64_ea_oleds102(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1306_64x48_er(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1306_48x64_winstar(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1306_64x32_noname(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1306_64x32_1f(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1306_96x16_er(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1306_96x40(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1306_96x39(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1306_72x40_er(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_sh1106_128x64_noname(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_sh1106_128x64_vcomh0(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_sh1106_128x64_winstar(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_sh1106_128x32_visionox(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_sh1106_72x40_wise(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_sh1106_64x32(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_sh1107_64x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_sh1107_seeed_96x96(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_sh1107_128x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_sh1107_128x80(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_sh1107_pimoroni_128x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_sh1107_seeed_128x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_sh1107_hjr_oel1m0201_96x96(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_sh1107_tk078f288_80x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_sh1108_128x160(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_sh1108_160x160(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ch1120_128x160(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_sh1122_256x64(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7920_128x32(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7920_144x32(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7920_160x32(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7920_192x32(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7920_256x32(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7920_128x64(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ls013b7dh03_128x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ls027b7dh01_400x240(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ls027b7dh01_m0_400x240(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ls013b7dh05_144x168(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ls011b7dh03_160x68(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7511_avd_320x240(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7511_640x320(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7528_nhd_c160100(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7528_erc16064(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7539_192x64(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7565_ea_dogm128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7565_lm6063(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7565_64128n(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7565_ea_dogm132(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7565_zolen_128x64(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7565_nhd_c12832(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7565_nhd_c12864(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7565_jlx12864(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7565_lm6059(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7565_ks0713(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7565_lx12864(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7565_erc12864(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7565_erc12864_alt(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7567_pi_132x64(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7567_jlx12864(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7567_122x32(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7567_enh_dg128064(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7567_enh_dg128064i(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7567_64x32(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7567_hem6432(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7567_os12864(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7567_erc13232(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7567_erc12864(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7567_lw12832(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7567_yxd12832(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7567_96x65(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7571_128x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7571_128x96(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7571_g12896(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7302_122x250(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7305_122x250(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7305_200x200(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7305_168x384(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7305_300x400(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7586s_s028hn118a(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7586s_jlx384160(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7586s_erc240160(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7586s_ymc240160(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7586s_jlx320160(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7586s_md240128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st7588_jlx12864(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st75160_jm16096(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st75161_jlx160160(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st75256_jlx256128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st75256_128x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st75256_wo256x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st75256_jlx256160(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st75256_jlx256160m(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st75256_jlx256160_alt(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st75256_jlx240160(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st75256_jlx25664(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st75256_jlx172104(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st75256_jlx19296(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st75256_jlx16080(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_st75320_jlx320240(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_nt7534_tg12864r(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ld7032_60x32(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ld7032_60x32_alt(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ld7032_128x36(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_t6963_240x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_t6963_240x64(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_t6963_128x64(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_t6963_128x64_alt(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_t6963_160x80(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_t6963_256x64(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_t6963_128x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_t6963_128x160(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1316_128x32(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1316_96x32(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1317_96x96(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1318_128x96(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1318_128x96_xcp(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1320_160x32(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1320_160x132(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1320_160x80(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1320_128x72(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1322_240x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1322_topwin_240x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1322_nhd_256x64(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1322_zjy_256x64(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1322_nhd_128x64(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1362z_256x64_oel1m0033we(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1362_256x64(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1362_206x36(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1363_256x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_a2printer_384x240(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_sed1330_240x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_sed1330_240x64(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_sed1330_256x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_sed1330_320x200(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ra8835_nhd_240x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ra8835_320x240(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1325_nhd_128x64(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd0323_os128064(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1327_ws_96x64(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1327_seeed_96x96(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1327_ea_w128128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1327_midas_128x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1327_zjy_128x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1327_ws_128x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1327_visionox_128x96(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1326_er_256x32(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1329_128x96_noname(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1329_96x96_noname(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_uc1601_128x32(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_uc1601_128x64(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_uc1604_jlx12864(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_uc1604_jlx19264(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_uc1608_erc24064(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_uc1608_dem240064(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_uc1608_erc240120(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_uc1608_240x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_uc1609_slg19264(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_uc1610_ea_dogxl160(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_uc1611_ea_dogm240(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_uc1611_ea_dogxl240(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_uc1611_ew50850(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_uc1611_cg160160(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_uc1617_jlx128128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_uc1611_ids4073(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_uc1628_128x64(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_uc1628_256x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_uc1628_256x32(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_uc1638_160x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_uc1638_192x96(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_uc1638_240x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_uc1698_160x160(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ks0108_128x64(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ks0108_erm19264(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_t7932_150x32(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_hd44102_100x64(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_sbn1661_122x32(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_sed1520_122x32(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_pcd8544_84x48(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_pcf8812_96x65(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_pcf8812_101x64(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_hx1230_96x68(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1606_172x72(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1607_200x200(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1607_v2_200x200(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1607_gd_200x200(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1607_ws_200x200(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_il3820_296x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_il3820_v2_296x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_lc7981_160x80(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_lc7981_160x160(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_lc7981_240x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_lc7981_240x64(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_lc7981_128x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ist3020_erc19264(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ist3088_320x240(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ist7920_128x128(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_max7219_64x8(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_max7219_32x8(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_max7219_16x16(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_max7219_8x8(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_s1d15e06_160100(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_s1d15300_lm6023(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_s1d15300_97x32(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_s1d15300_100x32(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_s1d15300_100x32i(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_s1d15721_240x64(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_gu800_128x64(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_gu800_160x16(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_gp1287ai_256x50(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_gp1247ai_253x63(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_gp1294ai_256x48(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_d_ssd1315_128x64_noname(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_upscale_byte(x: u8) u16;
pub extern fn u8x8_get_glyph_data(u8x8: [*c]u8x8_t, encoding: u8, buf: [*c]u8, tile_offset: u8) void;
pub extern fn u8x8_utf8_init(u8x8: [*c]u8x8_t) void;
pub extern fn u8x8_ascii_next(u8x8: [*c]u8x8_t, b: u8) u16;
pub extern fn u8x8_utf8_next(u8x8: [*c]u8x8_t, b: u8) u16;
pub extern fn u8x8_SetFont(u8x8: [*c]u8x8_t, font_8x8: [*c]const u8) void;
pub extern fn u8x8_DrawGlyph(u8x8: [*c]u8x8_t, x: u8, y: u8, encoding: u8) void;
pub extern fn u8x8_Draw2x2Glyph(u8x8: [*c]u8x8_t, x: u8, y: u8, encoding: u8) void;
pub extern fn u8x8_Draw1x2Glyph(u8x8: [*c]u8x8_t, x: u8, y: u8, encoding: u8) void;
pub extern fn u8x8_DrawString(u8x8: [*c]u8x8_t, x: u8, y: u8, s: [*c]const u8) u8;
pub extern fn u8x8_DrawUTF8(u8x8: [*c]u8x8_t, x: u8, y: u8, s: [*c]const u8) u8;
pub extern fn u8x8_Draw2x2String(u8x8: [*c]u8x8_t, x: u8, y: u8, s: [*c]const u8) u8;
pub extern fn u8x8_Draw2x2UTF8(u8x8: [*c]u8x8_t, x: u8, y: u8, s: [*c]const u8) u8;
pub extern fn u8x8_Draw1x2String(u8x8: [*c]u8x8_t, x: u8, y: u8, s: [*c]const u8) u8;
pub extern fn u8x8_Draw1x2UTF8(u8x8: [*c]u8x8_t, x: u8, y: u8, s: [*c]const u8) u8;
pub extern fn u8x8_GetUTF8Len(u8x8: [*c]u8x8_t, s: [*c]const u8) u8;
pub extern fn u8x8_u8toa(v: u8, d: u8) [*c]const u8;
pub extern fn u8x8_s8toa(v: i8, d: u8) [*c]const u8;
pub extern fn u8x8_u8tox(v: u8, d: u8) [*c]const u8;
pub extern fn u8x8_u16toa(v: u16, d: u8) [*c]const u8;
pub extern fn u8x8_utoa(v: u16) [*c]const u8;
pub extern fn u8x8_GetStringLineCnt(str: [*c]const u8) u8;
pub extern fn u8x8_GetStringLineStart(line_idx: u8, str: [*c]const u8) [*c]const u8;
pub extern fn u8x8_CopyStringLine(dest: [*c]u8, line_idx: u8, str: [*c]const u8) void;
pub extern fn u8x8_DrawUTF8Line(u8x8: [*c]u8x8_t, x: u8, y: u8, w: u8, s: [*c]const u8) u8;
pub extern fn u8x8_DrawUTF8Lines(u8x8: [*c]u8x8_t, x: u8, y: u8, w: u8, s: [*c]const u8) u8;
pub const struct__u8sl_struct = extern struct {
    visible: u8 = @import("std").mem.zeroes(u8),
    total: u8 = @import("std").mem.zeroes(u8),
    first_pos: u8 = @import("std").mem.zeroes(u8),
    current_pos: u8 = @import("std").mem.zeroes(u8),
    x: u8 = @import("std").mem.zeroes(u8),
    y: u8 = @import("std").mem.zeroes(u8),
};
pub const u8sl_t = struct__u8sl_struct;
pub const u8x8_sl_cb = ?*const fn ([*c]u8x8_t, [*c]u8sl_t, u8, ?*const anyopaque) callconv(.c) void;
pub extern fn u8sl_Next(u8sl: [*c]u8sl_t) void;
pub extern fn u8sl_Prev(u8sl: [*c]u8sl_t) void;
pub extern fn u8x8_UserInterfaceSelectionList(u8x8: [*c]u8x8_t, title: [*c]const u8, start_pos: u8, sl: [*c]const u8) u8;
pub extern fn u8x8_UserInterfaceMessage(u8x8: [*c]u8x8_t, title1: [*c]const u8, title2: [*c]const u8, title3: [*c]const u8, buttons: [*c]const u8) u8;
pub extern fn u8x8_capture_get_pixel_1(x: u16, y: u16, dest_ptr: [*c]u8, tile_width: u8) u8;
pub extern fn u8x8_capture_get_pixel_2(x: u16, y: u16, dest_ptr: [*c]u8, tile_width: u8) u8;
pub extern fn u8x8_capture_write_pbm_pre(tile_width: u8, tile_height: u8, out: ?*const fn ([*c]const u8) callconv(.c) void) void;
pub extern fn u8x8_capture_write_pbm_buffer(buffer: [*c]u8, tile_width: u8, tile_height: u8, get_pixel: ?*const fn (u16, u16, [*c]u8, u8) callconv(.c) u8, out: ?*const fn ([*c]const u8) callconv(.c) void) void;
pub extern fn u8x8_capture_write_xbm_pre(tile_width: u8, tile_height: u8, out: ?*const fn ([*c]const u8) callconv(.c) void) void;
pub extern fn u8x8_capture_write_xbm_buffer(buffer: [*c]u8, tile_width: u8, tile_height: u8, get_pixel: ?*const fn (u16, u16, [*c]u8, u8) callconv(.c) u8, out: ?*const fn ([*c]const u8) callconv(.c) void) void;
pub extern fn u8x8_UserInterfaceInputValue(u8x8: [*c]u8x8_t, title: [*c]const u8, pre: [*c]const u8, value: [*c]u8, lo: u8, hi: u8, digits: u8, post: [*c]const u8) u8;
pub extern fn u8log_Init(u8log: [*c]u8log_t, width: u8, height: u8, buf: [*c]u8) void;
pub extern fn u8log_SetCallback(u8log: [*c]u8log_t, cb: u8log_cb, aux_data: ?*anyopaque) void;
pub extern fn u8log_SetRedrawMode(u8log: [*c]u8log_t, is_redraw_line_for_each_char: u8) void;
pub extern fn u8log_SetLineHeightOffset(u8log: [*c]u8log_t, line_height_offset: i8) void;
pub extern fn u8log_WriteString(u8log: [*c]u8log_t, s: [*c]const u8) void;
pub extern fn u8log_WriteChar(u8log: [*c]u8log_t, c: u8) void;
pub extern fn u8log_WriteHex8(u8log: [*c]u8log_t, b: u8) void;
pub extern fn u8log_WriteHex16(u8log: [*c]u8log_t, v: u16) void;
pub extern fn u8log_WriteHex32(u8log: [*c]u8log_t, v: u32) void;
pub extern fn u8log_WriteDec8(u8log: [*c]u8log_t, v: u8, d: u8) void;
pub extern fn u8log_WriteDec16(u8log: [*c]u8log_t, v: u16, d: u8) void;
pub extern fn u8x8_DrawLog(u8x8: [*c]u8x8_t, x: u8, y: u8, u8log: [*c]u8log_t) void;
pub extern fn u8log_u8x8_cb(u8log: [*c]u8log_t) void;
pub const u8x8_font_amstrad_cpc_extended_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_amstrad_cpc_extended_f",
});
pub const u8x8_font_amstrad_cpc_extended_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_amstrad_cpc_extended_r",
});
pub const u8x8_font_amstrad_cpc_extended_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_amstrad_cpc_extended_n",
});
pub const u8x8_font_amstrad_cpc_extended_u: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_amstrad_cpc_extended_u",
});
pub const u8x8_font_5x7_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_5x7_f",
});
pub const u8x8_font_5x7_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_5x7_r",
});
pub const u8x8_font_5x7_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_5x7_n",
});
pub const u8x8_font_5x8_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_5x8_f",
});
pub const u8x8_font_5x8_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_5x8_r",
});
pub const u8x8_font_5x8_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_5x8_n",
});
pub const u8x8_font_8x13_1x2_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_8x13_1x2_f",
});
pub const u8x8_font_8x13_1x2_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_8x13_1x2_r",
});
pub const u8x8_font_8x13_1x2_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_8x13_1x2_n",
});
pub const u8x8_font_8x13B_1x2_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_8x13B_1x2_f",
});
pub const u8x8_font_8x13B_1x2_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_8x13B_1x2_r",
});
pub const u8x8_font_8x13B_1x2_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_8x13B_1x2_n",
});
pub const u8x8_font_7x14_1x2_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_7x14_1x2_f",
});
pub const u8x8_font_7x14_1x2_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_7x14_1x2_r",
});
pub const u8x8_font_7x14_1x2_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_7x14_1x2_n",
});
pub const u8x8_font_7x14B_1x2_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_7x14B_1x2_f",
});
pub const u8x8_font_7x14B_1x2_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_7x14B_1x2_r",
});
pub const u8x8_font_7x14B_1x2_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_7x14B_1x2_n",
});
pub const u8x8_font_open_iconic_arrow_1x1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_open_iconic_arrow_1x1",
});
pub const u8x8_font_open_iconic_check_1x1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_open_iconic_check_1x1",
});
pub const u8x8_font_open_iconic_embedded_1x1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_open_iconic_embedded_1x1",
});
pub const u8x8_font_open_iconic_play_1x1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_open_iconic_play_1x1",
});
pub const u8x8_font_open_iconic_thing_1x1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_open_iconic_thing_1x1",
});
pub const u8x8_font_open_iconic_weather_1x1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_open_iconic_weather_1x1",
});
pub const u8x8_font_open_iconic_arrow_2x2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_open_iconic_arrow_2x2",
});
pub const u8x8_font_open_iconic_check_2x2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_open_iconic_check_2x2",
});
pub const u8x8_font_open_iconic_embedded_2x2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_open_iconic_embedded_2x2",
});
pub const u8x8_font_open_iconic_play_2x2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_open_iconic_play_2x2",
});
pub const u8x8_font_open_iconic_thing_2x2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_open_iconic_thing_2x2",
});
pub const u8x8_font_open_iconic_weather_2x2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_open_iconic_weather_2x2",
});
pub const u8x8_font_open_iconic_arrow_4x4: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_open_iconic_arrow_4x4",
});
pub const u8x8_font_open_iconic_check_4x4: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_open_iconic_check_4x4",
});
pub const u8x8_font_open_iconic_embedded_4x4: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_open_iconic_embedded_4x4",
});
pub const u8x8_font_open_iconic_play_4x4: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_open_iconic_play_4x4",
});
pub const u8x8_font_open_iconic_thing_4x4: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_open_iconic_thing_4x4",
});
pub const u8x8_font_open_iconic_weather_4x4: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_open_iconic_weather_4x4",
});
pub const u8x8_font_open_iconic_arrow_8x8: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_open_iconic_arrow_8x8",
});
pub const u8x8_font_open_iconic_check_8x8: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_open_iconic_check_8x8",
});
pub const u8x8_font_open_iconic_embedded_8x8: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_open_iconic_embedded_8x8",
});
pub const u8x8_font_open_iconic_play_8x8: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_open_iconic_play_8x8",
});
pub const u8x8_font_open_iconic_thing_8x8: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_open_iconic_thing_8x8",
});
pub const u8x8_font_open_iconic_weather_8x8: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_open_iconic_weather_8x8",
});
pub const u8x8_font_profont29_2x3_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_profont29_2x3_f",
});
pub const u8x8_font_profont29_2x3_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_profont29_2x3_r",
});
pub const u8x8_font_profont29_2x3_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_profont29_2x3_n",
});
pub const u8x8_font_artossans8_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_artossans8_r",
});
pub const u8x8_font_artossans8_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_artossans8_n",
});
pub const u8x8_font_artossans8_u: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_artossans8_u",
});
pub const u8x8_font_artosserif8_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_artosserif8_r",
});
pub const u8x8_font_artosserif8_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_artosserif8_n",
});
pub const u8x8_font_artosserif8_u: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_artosserif8_u",
});
pub const u8x8_font_chroma48medium8_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_chroma48medium8_r",
});
pub const u8x8_font_chroma48medium8_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_chroma48medium8_n",
});
pub const u8x8_font_chroma48medium8_u: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_chroma48medium8_u",
});
pub const u8x8_font_saikyosansbold8_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_saikyosansbold8_n",
});
pub const u8x8_font_saikyosansbold8_u: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_saikyosansbold8_u",
});
pub const u8x8_font_torussansbold8_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_torussansbold8_r",
});
pub const u8x8_font_torussansbold8_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_torussansbold8_n",
});
pub const u8x8_font_torussansbold8_u: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_torussansbold8_u",
});
pub const u8x8_font_victoriabold8_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_victoriabold8_r",
});
pub const u8x8_font_victoriabold8_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_victoriabold8_n",
});
pub const u8x8_font_victoriabold8_u: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_victoriabold8_u",
});
pub const u8x8_font_victoriamedium8_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_victoriamedium8_r",
});
pub const u8x8_font_victoriamedium8_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_victoriamedium8_n",
});
pub const u8x8_font_victoriamedium8_u: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_victoriamedium8_u",
});
pub const u8x8_font_courB18_2x3_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_courB18_2x3_f",
});
pub const u8x8_font_courB18_2x3_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_courB18_2x3_r",
});
pub const u8x8_font_courB18_2x3_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_courB18_2x3_n",
});
pub const u8x8_font_courR18_2x3_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_courR18_2x3_f",
});
pub const u8x8_font_courR18_2x3_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_courR18_2x3_r",
});
pub const u8x8_font_courR18_2x3_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_courR18_2x3_n",
});
pub const u8x8_font_courB24_3x4_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_courB24_3x4_f",
});
pub const u8x8_font_courB24_3x4_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_courB24_3x4_r",
});
pub const u8x8_font_courB24_3x4_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_courB24_3x4_n",
});
pub const u8x8_font_courR24_3x4_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_courR24_3x4_f",
});
pub const u8x8_font_courR24_3x4_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_courR24_3x4_r",
});
pub const u8x8_font_courR24_3x4_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_courR24_3x4_n",
});
pub const u8x8_font_lucasarts_scumm_subtitle_o_2x2_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_lucasarts_scumm_subtitle_o_2x2_f",
});
pub const u8x8_font_lucasarts_scumm_subtitle_o_2x2_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_lucasarts_scumm_subtitle_o_2x2_r",
});
pub const u8x8_font_lucasarts_scumm_subtitle_o_2x2_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_lucasarts_scumm_subtitle_o_2x2_n",
});
pub const u8x8_font_lucasarts_scumm_subtitle_r_2x2_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_lucasarts_scumm_subtitle_r_2x2_f",
});
pub const u8x8_font_lucasarts_scumm_subtitle_r_2x2_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_lucasarts_scumm_subtitle_r_2x2_r",
});
pub const u8x8_font_lucasarts_scumm_subtitle_r_2x2_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_lucasarts_scumm_subtitle_r_2x2_n",
});
pub const u8x8_font_inr21_2x4_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_inr21_2x4_f",
});
pub const u8x8_font_inr21_2x4_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_inr21_2x4_r",
});
pub const u8x8_font_inr21_2x4_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_inr21_2x4_n",
});
pub const u8x8_font_inr33_3x6_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_inr33_3x6_f",
});
pub const u8x8_font_inr33_3x6_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_inr33_3x6_r",
});
pub const u8x8_font_inr33_3x6_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_inr33_3x6_n",
});
pub const u8x8_font_inr46_4x8_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_inr46_4x8_f",
});
pub const u8x8_font_inr46_4x8_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_inr46_4x8_r",
});
pub const u8x8_font_inr46_4x8_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_inr46_4x8_n",
});
pub const u8x8_font_inb21_2x4_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_inb21_2x4_f",
});
pub const u8x8_font_inb21_2x4_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_inb21_2x4_r",
});
pub const u8x8_font_inb21_2x4_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_inb21_2x4_n",
});
pub const u8x8_font_inb33_3x6_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_inb33_3x6_f",
});
pub const u8x8_font_inb33_3x6_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_inb33_3x6_r",
});
pub const u8x8_font_inb33_3x6_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_inb33_3x6_n",
});
pub const u8x8_font_inb46_4x8_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_inb46_4x8_f",
});
pub const u8x8_font_inb46_4x8_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_inb46_4x8_r",
});
pub const u8x8_font_inb46_4x8_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_inb46_4x8_n",
});
pub const u8x8_font_pressstart2p_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_pressstart2p_f",
});
pub const u8x8_font_pressstart2p_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_pressstart2p_r",
});
pub const u8x8_font_pressstart2p_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_pressstart2p_n",
});
pub const u8x8_font_pressstart2p_u: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_pressstart2p_u",
});
pub const u8x8_font_pcsenior_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_pcsenior_f",
});
pub const u8x8_font_pcsenior_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_pcsenior_r",
});
pub const u8x8_font_pcsenior_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_pcsenior_n",
});
pub const u8x8_font_pcsenior_u: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_pcsenior_u",
});
pub const u8x8_font_pxplusibmcgathin_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_pxplusibmcgathin_f",
});
pub const u8x8_font_pxplusibmcgathin_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_pxplusibmcgathin_r",
});
pub const u8x8_font_pxplusibmcgathin_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_pxplusibmcgathin_n",
});
pub const u8x8_font_pxplusibmcgathin_u: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_pxplusibmcgathin_u",
});
pub const u8x8_font_pxplusibmcga_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_pxplusibmcga_f",
});
pub const u8x8_font_pxplusibmcga_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_pxplusibmcga_r",
});
pub const u8x8_font_pxplusibmcga_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_pxplusibmcga_n",
});
pub const u8x8_font_pxplusibmcga_u: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_pxplusibmcga_u",
});
pub const u8x8_font_pxplustandynewtv_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_pxplustandynewtv_f",
});
pub const u8x8_font_pxplustandynewtv_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_pxplustandynewtv_r",
});
pub const u8x8_font_pxplustandynewtv_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_pxplustandynewtv_n",
});
pub const u8x8_font_pxplustandynewtv_u: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_pxplustandynewtv_u",
});
pub const u8x8_font_px437wyse700a_2x2_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_px437wyse700a_2x2_f",
});
pub const u8x8_font_px437wyse700a_2x2_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_px437wyse700a_2x2_r",
});
pub const u8x8_font_px437wyse700a_2x2_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_px437wyse700a_2x2_n",
});
pub const u8x8_font_px437wyse700b_2x2_f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_px437wyse700b_2x2_f",
});
pub const u8x8_font_px437wyse700b_2x2_r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_px437wyse700b_2x2_r",
});
pub const u8x8_font_px437wyse700b_2x2_n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8x8_font_px437wyse700b_2x2_n",
});
pub const u8g2_uint_t = u16;
pub const u8g2_int_t = i16;
pub const u8g2_long_t = i32;
pub const u8g2_t = struct_u8g2_struct;
pub const u8g2_draw_ll_hvline_cb = ?*const fn ([*c]u8g2_t, u8g2_uint_t, u8g2_uint_t, u8g2_uint_t, u8) callconv(.c) void;
pub const u8g2_update_dimension_cb = ?*const fn ([*c]u8g2_t) callconv(.c) void;
pub const u8g2_update_page_win_cb = ?*const fn ([*c]u8g2_t) callconv(.c) void;
pub const u8g2_draw_l90_cb = ?*const fn ([*c]u8g2_t, u8g2_uint_t, u8g2_uint_t, u8g2_uint_t, u8) callconv(.c) void;
pub const struct_u8g2_cb_struct = extern struct {
    update_dimension: u8g2_update_dimension_cb = @import("std").mem.zeroes(u8g2_update_dimension_cb),
    update_page_win: u8g2_update_page_win_cb = @import("std").mem.zeroes(u8g2_update_page_win_cb),
    draw_l90: u8g2_draw_l90_cb = @import("std").mem.zeroes(u8g2_draw_l90_cb),
};
pub const u8g2_cb_t = struct_u8g2_cb_struct;
pub const u8g2_font_calc_vref_fnptr = ?*const fn ([*c]u8g2_t) callconv(.c) u8g2_uint_t;
pub const struct__u8g2_font_decode_t = extern struct {
    decode_ptr: [*c]const u8 = @import("std").mem.zeroes([*c]const u8),
    target_x: u8g2_uint_t = @import("std").mem.zeroes(u8g2_uint_t),
    target_y: u8g2_uint_t = @import("std").mem.zeroes(u8g2_uint_t),
    x: i8 = @import("std").mem.zeroes(i8),
    y: i8 = @import("std").mem.zeroes(i8),
    glyph_width: i8 = @import("std").mem.zeroes(i8),
    glyph_height: i8 = @import("std").mem.zeroes(i8),
    decode_bit_pos: u8 = @import("std").mem.zeroes(u8),
    is_transparent: u8 = @import("std").mem.zeroes(u8),
    fg_color: u8 = @import("std").mem.zeroes(u8),
    bg_color: u8 = @import("std").mem.zeroes(u8),
    dir: u8 = @import("std").mem.zeroes(u8),
};
pub const u8g2_font_decode_t = struct__u8g2_font_decode_t;
pub const struct__u8g2_font_info_t = extern struct {
    glyph_cnt: u8 = @import("std").mem.zeroes(u8),
    bbx_mode: u8 = @import("std").mem.zeroes(u8),
    bits_per_0: u8 = @import("std").mem.zeroes(u8),
    bits_per_1: u8 = @import("std").mem.zeroes(u8),
    bits_per_char_width: u8 = @import("std").mem.zeroes(u8),
    bits_per_char_height: u8 = @import("std").mem.zeroes(u8),
    bits_per_char_x: u8 = @import("std").mem.zeroes(u8),
    bits_per_char_y: u8 = @import("std").mem.zeroes(u8),
    bits_per_delta_x: u8 = @import("std").mem.zeroes(u8),
    max_char_width: i8 = @import("std").mem.zeroes(i8),
    max_char_height: i8 = @import("std").mem.zeroes(i8),
    x_offset: i8 = @import("std").mem.zeroes(i8),
    y_offset: i8 = @import("std").mem.zeroes(i8),
    ascent_A: i8 = @import("std").mem.zeroes(i8),
    descent_g: i8 = @import("std").mem.zeroes(i8),
    ascent_para: i8 = @import("std").mem.zeroes(i8),
    descent_para: i8 = @import("std").mem.zeroes(i8),
    start_pos_upper_A: u16 = @import("std").mem.zeroes(u16),
    start_pos_lower_a: u16 = @import("std").mem.zeroes(u16),
    start_pos_unicode: u16 = @import("std").mem.zeroes(u16),
};
pub const u8g2_font_info_t = struct__u8g2_font_info_t;
pub const struct_u8g2_struct = extern struct {
    u8x8: u8x8_t = @import("std").mem.zeroes(u8x8_t),
    ll_hvline: u8g2_draw_ll_hvline_cb = @import("std").mem.zeroes(u8g2_draw_ll_hvline_cb),
    cb: [*c]const u8g2_cb_t = @import("std").mem.zeroes([*c]const u8g2_cb_t),
    tile_buf_ptr: [*c]u8 = @import("std").mem.zeroes([*c]u8),
    tile_buf_height: u8 = @import("std").mem.zeroes(u8),
    tile_curr_row: u8 = @import("std").mem.zeroes(u8),
    pixel_buf_width: u8g2_uint_t = @import("std").mem.zeroes(u8g2_uint_t),
    pixel_buf_height: u8g2_uint_t = @import("std").mem.zeroes(u8g2_uint_t),
    pixel_curr_row: u8g2_uint_t = @import("std").mem.zeroes(u8g2_uint_t),
    buf_y0: u8g2_uint_t = @import("std").mem.zeroes(u8g2_uint_t),
    buf_y1: u8g2_uint_t = @import("std").mem.zeroes(u8g2_uint_t),
    width: u8g2_uint_t = @import("std").mem.zeroes(u8g2_uint_t),
    height: u8g2_uint_t = @import("std").mem.zeroes(u8g2_uint_t),
    user_x0: u8g2_uint_t = @import("std").mem.zeroes(u8g2_uint_t),
    user_x1: u8g2_uint_t = @import("std").mem.zeroes(u8g2_uint_t),
    user_y0: u8g2_uint_t = @import("std").mem.zeroes(u8g2_uint_t),
    user_y1: u8g2_uint_t = @import("std").mem.zeroes(u8g2_uint_t),
    clip_x0: u8g2_uint_t = @import("std").mem.zeroes(u8g2_uint_t),
    clip_x1: u8g2_uint_t = @import("std").mem.zeroes(u8g2_uint_t),
    clip_y0: u8g2_uint_t = @import("std").mem.zeroes(u8g2_uint_t),
    clip_y1: u8g2_uint_t = @import("std").mem.zeroes(u8g2_uint_t),
    font: [*c]const u8 = @import("std").mem.zeroes([*c]const u8),
    font_calc_vref: u8g2_font_calc_vref_fnptr = @import("std").mem.zeroes(u8g2_font_calc_vref_fnptr),
    font_decode: u8g2_font_decode_t = @import("std").mem.zeroes(u8g2_font_decode_t),
    font_info: u8g2_font_info_t = @import("std").mem.zeroes(u8g2_font_info_t),
    is_page_clip_window_intersection: u8 = @import("std").mem.zeroes(u8),
    font_height_mode: u8 = @import("std").mem.zeroes(u8),
    font_ref_ascent: i8 = @import("std").mem.zeroes(i8),
    font_ref_descent: i8 = @import("std").mem.zeroes(i8),
    glyph_x_offset: i8 = @import("std").mem.zeroes(i8),
    bitmap_transparency: u8 = @import("std").mem.zeroes(u8),
    draw_color: u8 = @import("std").mem.zeroes(u8),
    is_auto_page_clear: u8 = @import("std").mem.zeroes(u8),
};
pub const u8g2_get_kerning_cb = ?*const fn ([*c]u8g2_t, u16, u16) callconv(.c) u8;
pub const struct__u8g2_kerning_t = extern struct {
    first_table_cnt: u16 = @import("std").mem.zeroes(u16),
    second_table_cnt: u16 = @import("std").mem.zeroes(u16),
    first_encoding_table: [*c]const u16 = @import("std").mem.zeroes([*c]const u16),
    index_to_second_table: [*c]const u16 = @import("std").mem.zeroes([*c]const u16),
    second_encoding_table: [*c]const u16 = @import("std").mem.zeroes([*c]const u16),
    kerning_values: [*c]const u8 = @import("std").mem.zeroes([*c]const u8),
};
pub const u8g2_kerning_t = struct__u8g2_kerning_t;
pub extern fn u8g2_ClearDisplay(u8g2: [*c]u8g2_t) void;
pub extern fn u8g2_draw_l90_r0(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, len: u8g2_uint_t, dir: u8) void;
pub extern const u8g2_cb_r0: u8g2_cb_t;
pub extern const u8g2_cb_r1: u8g2_cb_t;
pub extern const u8g2_cb_r2: u8g2_cb_t;
pub extern const u8g2_cb_r3: u8g2_cb_t;
pub extern const u8g2_cb_mirror: u8g2_cb_t;
pub extern const u8g2_cb_mirror_vertical: u8g2_cb_t;
pub extern fn u8g2_SetMaxClipWindow(u8g2: [*c]u8g2_t) void;
pub extern fn u8g2_SetClipWindow(u8g2: [*c]u8g2_t, clip_x0: u8g2_uint_t, clip_y0: u8g2_uint_t, clip_x1: u8g2_uint_t, clip_y1: u8g2_uint_t) void;
pub extern fn u8g2_SetupBuffer(u8g2: [*c]u8g2_t, buf: [*c]u8, tile_buf_height: u8, ll_hvline_cb: u8g2_draw_ll_hvline_cb, u8g2_cb: [*c]const u8g2_cb_t) void;
pub extern fn u8g2_SetDisplayRotation(u8g2: [*c]u8g2_t, u8g2_cb: [*c]const u8g2_cb_t) void;
pub extern fn u8g2_SendF(u8g2: [*c]u8g2_t, fmt: [*c]const u8, ...) void;
pub extern fn u8g2_Setup_null(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_m_16_4_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_16_4_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_16_4_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_16_8_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_16_8_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_16_8_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_255_2_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_255_2_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_255_2_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_9_5_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_9_5_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_9_5_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_12_5_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_12_5_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_12_5_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_8_4_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_8_4_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_8_4_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_8_16_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_8_16_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_8_16_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_12_12_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_12_12_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_12_12_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_10_16_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_10_16_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_10_16_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_16_16_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_16_16_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_16_16_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_16_20_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_16_20_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_16_20_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_20_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_20_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_20_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_32_8_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_32_8_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_32_8_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_13_8_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_13_8_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_13_8_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_8_6_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_8_6_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_8_6_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_6_8_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_6_8_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_6_8_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_12_2_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_12_2_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_12_2_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_15_4_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_15_4_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_15_4_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_12_4_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_12_4_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_12_4_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_16_12_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_16_12_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_16_12_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_32_4_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_32_4_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_32_4_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_12_8_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_12_8_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_12_8_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_16_5_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_16_5_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_16_5_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_18_4_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_18_4_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_18_4_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_4_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_4_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_4_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_24_4_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_24_4_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_24_4_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_50_30_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_50_30_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_50_30_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_18_21_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_18_21_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_18_21_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_9_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_9_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_9_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_11_6_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_11_6_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_11_6_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_12_9_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_12_9_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_12_9_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_24_8_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_24_8_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_24_8_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_30_8_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_30_8_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_30_8_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_30_15_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_30_15_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_30_15_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_30_16_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_30_16_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_30_16_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_32_16_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_32_16_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_32_16_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_16_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_16_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_16_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_24_12_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_24_12_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_24_12_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_13_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_13_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_13_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_30_20_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_30_20_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_30_20_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_40_30_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_40_30_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_40_30_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_80_40_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_80_40_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_80_40_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_8_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_8_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_8_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_17_4_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_17_4_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_17_4_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_17_8_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_17_8_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_17_8_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_17_9_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_17_9_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_17_9_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_16_32_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_16_32_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_16_32_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_26_25_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_26_25_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_26_25_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_21_48_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_21_48_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_21_48_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_38_50_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_38_50_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_38_50_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_48_17_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_48_17_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_48_17_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_48_20_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_48_20_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_48_20_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_42_20_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_42_20_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_42_20_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_12_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_12_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_12_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_32_20_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_32_20_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_32_20_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_22_13_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_22_13_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_22_13_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_10_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_10_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_10_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_19_4_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_19_4_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_19_4_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_16_9_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_16_9_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_16_9_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_17_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_17_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_17_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_26_5_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_26_5_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_26_5_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_22_9_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_22_9_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_22_9_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_25_25_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_25_25_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_25_25_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_37_16_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_37_16_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_37_16_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_40_25_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_40_25_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_40_25_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_8_1_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_8_1_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_8_1_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_4_1_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_4_1_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_4_1_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_1_1_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_1_1_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_1_1_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_13_4_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_13_4_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_13_4_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_2_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_2_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_20_2_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_32_7_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_32_7_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_32_7_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_32_6_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_32_6_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_32_6_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_48_30_1(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_48_30_2(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_m_48_30_f(page_cnt: [*c]u8) [*c]u8;
pub extern fn u8g2_Setup_ssd1305_128x32_noname_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1305_128x32_adafruit_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1305_128x32_noname_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1305_128x32_adafruit_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1305_128x32_noname_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1305_128x32_adafruit_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1305_i2c_128x32_noname_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1305_i2c_128x32_adafruit_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1305_i2c_128x32_noname_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1305_i2c_128x32_adafruit_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1305_i2c_128x32_noname_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1305_i2c_128x32_adafruit_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1305_128x64_adafruit_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1305_128x64_raystar_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1305_128x64_adafruit_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1305_128x64_raystar_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1305_128x64_adafruit_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1305_128x64_raystar_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1305_i2c_128x64_adafruit_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1305_i2c_128x64_raystar_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1305_i2c_128x64_adafruit_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1305_i2c_128x64_raystar_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1305_i2c_128x64_adafruit_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1305_i2c_128x64_raystar_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_2040x16_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_2040x16_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_2040x16_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_128x64_noname_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_128x64_vcomh0_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_128x64_alt0_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_128x64_noname_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_128x64_vcomh0_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_128x64_alt0_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_128x64_noname_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_128x64_vcomh0_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_128x64_alt0_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_128x64_noname_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_128x64_vcomh0_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_128x64_alt0_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_128x64_noname_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_128x64_vcomh0_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_128x64_alt0_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_128x64_noname_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_128x64_vcomh0_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_128x64_alt0_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1312_128x64_noname_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1312_128x64_noname_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1312_128x64_noname_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1312_i2c_128x64_noname_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1312_i2c_128x64_noname_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1312_i2c_128x64_noname_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_72x40_er_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_72x40_er_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_72x40_er_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_72x40_er_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_72x40_er_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_72x40_er_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_96x40_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_96x39_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_96x40_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_96x39_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_96x40_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_96x39_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_96x40_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_96x39_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_96x40_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_96x39_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_96x40_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_96x39_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_128x64_noname_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_128x64_vcomh0_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_128x64_winstar_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_128x64_noname_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_128x64_vcomh0_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_128x64_winstar_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_128x64_noname_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_128x64_vcomh0_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_128x64_winstar_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_i2c_128x64_noname_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_i2c_128x64_vcomh0_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_i2c_128x64_winstar_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_i2c_128x64_noname_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_i2c_128x64_vcomh0_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_i2c_128x64_winstar_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_i2c_128x64_noname_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_i2c_128x64_vcomh0_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_i2c_128x64_winstar_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_72x40_wise_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_72x40_wise_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_72x40_wise_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_i2c_72x40_wise_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_i2c_72x40_wise_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_i2c_72x40_wise_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_64x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_64x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_64x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_i2c_64x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_i2c_64x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_i2c_64x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_64x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_64x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_64x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_i2c_64x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_i2c_64x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_i2c_64x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_seeed_96x96_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_hjr_oel1m0201_96x96_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_seeed_96x96_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_hjr_oel1m0201_96x96_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_seeed_96x96_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_hjr_oel1m0201_96x96_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_i2c_seeed_96x96_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_i2c_hjr_oel1m0201_96x96_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_i2c_seeed_96x96_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_i2c_hjr_oel1m0201_96x96_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_i2c_seeed_96x96_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_i2c_hjr_oel1m0201_96x96_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_128x80_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_tk078f288_80x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_128x80_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_tk078f288_80x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_128x80_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_tk078f288_80x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_i2c_128x80_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_i2c_tk078f288_80x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_i2c_128x80_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_i2c_tk078f288_80x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_i2c_128x80_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_i2c_tk078f288_80x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_128x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_pimoroni_128x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_seeed_128x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_128x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_pimoroni_128x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_seeed_128x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_128x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_pimoroni_128x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_seeed_128x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_i2c_128x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_i2c_pimoroni_128x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_i2c_seeed_128x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_i2c_128x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_i2c_pimoroni_128x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_i2c_seeed_128x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_i2c_128x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_i2c_pimoroni_128x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1107_i2c_seeed_128x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1108_128x160_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1108_128x160_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1108_128x160_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1108_i2c_128x160_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1108_i2c_128x160_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1108_i2c_128x160_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ch1120_128x160_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ch1120_128x160_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ch1120_128x160_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ch1120_i2c_128x160_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ch1120_i2c_128x160_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ch1120_i2c_128x160_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1108_160x160_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1108_160x160_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1108_160x160_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1108_i2c_160x160_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1108_i2c_160x160_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1108_i2c_160x160_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1122_256x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1122_256x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1122_256x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1122_i2c_256x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1122_i2c_256x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1122_i2c_256x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_128x32_univision_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_128x32_winstar_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_128x32_univision_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_128x32_winstar_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_128x32_univision_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_128x32_winstar_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_128x32_univision_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_128x32_winstar_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_128x32_univision_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_128x32_winstar_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_128x32_univision_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_128x32_winstar_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_102x64_ea_oleds102_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_102x64_ea_oleds102_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_102x64_ea_oleds102_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_102x64_ea_oleds102_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_102x64_ea_oleds102_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_102x64_ea_oleds102_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_128x32_visionox_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_128x32_visionox_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_128x32_visionox_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_i2c_128x32_visionox_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_i2c_128x32_visionox_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sh1106_i2c_128x32_visionox_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_64x48_er_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_64x48_er_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_64x48_er_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_64x48_er_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_64x48_er_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_64x48_er_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_48x64_winstar_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_48x64_winstar_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_48x64_winstar_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_48x64_winstar_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_48x64_winstar_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_48x64_winstar_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_64x32_noname_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_64x32_1f_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_64x32_noname_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_64x32_1f_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_64x32_noname_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_64x32_1f_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_64x32_noname_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_64x32_1f_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_64x32_noname_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_64x32_1f_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_64x32_noname_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_64x32_1f_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_96x16_er_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_96x16_er_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_96x16_er_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_96x16_er_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_96x16_er_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1306_i2c_96x16_er_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1309_128x64_noname2_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1309_128x64_noname2_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1309_128x64_noname2_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1309_i2c_128x64_noname2_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1309_i2c_128x64_noname2_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1309_i2c_128x64_noname2_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1309_128x64_noname0_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1309_128x64_noname0_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1309_128x64_noname0_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1309_i2c_128x64_noname0_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1309_i2c_128x64_noname0_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1309_i2c_128x64_noname0_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1309_128x128_noname0_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1309_128x128_noname0_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1309_128x128_noname0_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1309_i2c_128x128_noname0_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1309_i2c_128x128_noname0_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1309_i2c_128x128_noname0_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1312_128x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1312_128x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1312_128x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1312_i2c_128x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1312_i2c_128x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1312_i2c_128x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1312_120x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1312_120x28_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1312_120x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1312_120x28_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1312_120x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1312_120x28_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1312_i2c_120x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1312_i2c_120x28_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1312_i2c_120x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1312_i2c_120x28_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1312_i2c_120x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1312_i2c_120x28_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1316_128x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1316_128x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1316_128x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1316_i2c_128x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1316_i2c_128x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1316_i2c_128x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1316_96x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1316_96x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1316_96x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1316_i2c_96x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1316_i2c_96x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1316_i2c_96x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1317_96x96_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1317_96x96_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1317_96x96_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1317_i2c_96x96_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1317_i2c_96x96_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1317_i2c_96x96_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1318_128x96_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1318_128x96_xcp_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1318_128x96_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1318_128x96_xcp_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1318_128x96_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1318_128x96_xcp_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1318_i2c_128x96_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1318_i2c_128x96_xcp_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1318_i2c_128x96_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1318_i2c_128x96_xcp_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1318_i2c_128x96_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1318_i2c_128x96_xcp_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1325_nhd_128x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1325_nhd_128x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1325_nhd_128x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1325_i2c_nhd_128x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1325_i2c_nhd_128x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1325_i2c_nhd_128x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd0323_os128064_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd0323_os128064_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd0323_os128064_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd0323_i2c_os128064_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd0323_i2c_os128064_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd0323_i2c_os128064_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1326_er_256x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1326_er_256x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1326_er_256x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1326_i2c_er_256x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1326_i2c_er_256x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1326_i2c_er_256x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_ws_96x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_ws_96x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_ws_96x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_i2c_ws_96x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_i2c_ws_96x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_i2c_ws_96x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_seeed_96x96_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_seeed_96x96_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_seeed_96x96_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_i2c_seeed_96x96_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_i2c_seeed_96x96_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_i2c_seeed_96x96_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_ea_w128128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_midas_128x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_zjy_128x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_ws_128x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_ea_w128128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_midas_128x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_zjy_128x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_ws_128x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_ea_w128128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_midas_128x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_zjy_128x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_ws_128x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_i2c_ea_w128128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_i2c_midas_128x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_i2c_zjy_128x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_i2c_ws_128x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_i2c_ea_w128128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_i2c_midas_128x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_i2c_zjy_128x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_i2c_ws_128x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_i2c_ea_w128128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_i2c_midas_128x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_i2c_zjy_128x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_i2c_ws_128x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_visionox_128x96_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_visionox_128x96_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_visionox_128x96_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_i2c_visionox_128x96_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_i2c_visionox_128x96_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1327_i2c_visionox_128x96_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1329_128x96_noname_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1329_128x96_noname_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1329_128x96_noname_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1329_96x96_noname_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1329_96x96_noname_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1329_96x96_noname_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ld7032_60x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ld7032_60x32_alt_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ld7032_60x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ld7032_60x32_alt_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ld7032_60x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ld7032_60x32_alt_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ld7032_i2c_60x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ld7032_i2c_60x32_alt_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ld7032_i2c_60x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ld7032_i2c_60x32_alt_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ld7032_i2c_60x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ld7032_i2c_60x32_alt_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ld7032_128x36_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ld7032_128x36_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ld7032_128x36_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ld7032_i2c_128x36_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ld7032_i2c_128x36_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ld7032_i2c_128x36_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_p_256x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_p_256x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_p_256x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_256x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_256x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_256x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_s_256x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_s_256x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_s_256x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_p_144x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_p_144x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_p_144x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_144x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_144x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_144x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_s_144x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_s_144x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_s_144x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_p_128x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_p_128x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_p_128x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_128x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_128x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_128x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_s_128x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_s_128x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_s_128x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_p_160x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_p_160x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_p_160x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_160x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_160x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_160x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_s_160x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_s_160x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_s_160x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_p_192x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_p_192x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_p_192x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_192x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_192x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_192x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_s_192x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_s_192x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_s_192x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_p_128x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_p_128x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_p_128x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_128x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_128x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_128x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_s_128x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_s_128x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7920_s_128x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ls013b7dh03_128x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ls013b7dh03_128x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ls013b7dh03_128x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ls027b7dh01_400x240_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ls027b7dh01_m0_400x240_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ls027b7dh01_400x240_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ls027b7dh01_m0_400x240_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ls027b7dh01_400x240_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ls027b7dh01_m0_400x240_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ls013b7dh05_144x168_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ls013b7dh05_144x168_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ls013b7dh05_144x168_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ls011b7dh03_160x68_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ls011b7dh03_160x68_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ls011b7dh03_160x68_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1701_ea_dogs102_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1701_ea_dogs102_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1701_ea_dogs102_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1701_mini12864_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1701_mini12864_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1701_mini12864_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_pcd8544_84x48_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_pcd8544_84x48_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_pcd8544_84x48_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_pcf8812_96x65_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_pcf8812_96x65_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_pcf8812_96x65_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_pcf8812_101x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_pcf8812_101x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_pcf8812_101x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_hx1230_96x68_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_hx1230_96x68_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_hx1230_96x68_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1604_jlx19264_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1604_jlx19264_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1604_jlx19264_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1604_i2c_jlx19264_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1604_i2c_jlx19264_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1604_i2c_jlx19264_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1604_jlx12864_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1604_jlx12864_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1604_jlx12864_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1604_i2c_jlx12864_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1604_i2c_jlx12864_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1604_i2c_jlx12864_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1608_erc24064_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1608_dem240064_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1608_erc24064_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1608_dem240064_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1608_erc24064_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1608_dem240064_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1608_i2c_erc24064_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1608_i2c_dem240064_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1608_i2c_erc24064_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1608_i2c_dem240064_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1608_i2c_erc24064_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1608_i2c_dem240064_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1608_erc240120_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1608_erc240120_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1608_erc240120_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1608_i2c_erc240120_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1608_i2c_erc240120_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1608_i2c_erc240120_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1608_240x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1608_240x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1608_240x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1608_i2c_240x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1608_i2c_240x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1608_i2c_240x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1609_slg19264_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1609_slg19264_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1609_slg19264_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1609_i2c_slg19264_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1609_i2c_slg19264_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1609_i2c_slg19264_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1628_128x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1628_128x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1628_128x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1628_i2c_128x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1628_i2c_128x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1628_i2c_128x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1628_256x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1628_256x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1628_256x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1628_i2c_256x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1628_i2c_256x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1628_i2c_256x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1628_256x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1628_256x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1628_256x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1628_i2c_256x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1628_i2c_256x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1628_i2c_256x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1638_160x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1638_160x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1638_160x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1638_192x96_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1638_192x96_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1638_192x96_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1638_i2c_192x96_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1638_i2c_192x96_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1638_i2c_192x96_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1638_240x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1638_240x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1638_240x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1638_i2c_240x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1638_i2c_240x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1638_i2c_240x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1610_ea_dogxl160_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1610_ea_dogxl160_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1610_ea_dogxl160_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1610_i2c_ea_dogxl160_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1610_i2c_ea_dogxl160_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1610_i2c_ea_dogxl160_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_ea_dogm240_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_ea_dogm240_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_ea_dogm240_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_i2c_ea_dogm240_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_i2c_ea_dogm240_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_i2c_ea_dogm240_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_ea_dogxl240_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_ea_dogxl240_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_ea_dogxl240_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_i2c_ea_dogxl240_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_i2c_ea_dogxl240_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_i2c_ea_dogxl240_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_ew50850_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_ew50850_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_ew50850_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_i2c_ew50850_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_i2c_ew50850_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_i2c_ew50850_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_cg160160_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_cg160160_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_cg160160_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_i2c_cg160160_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_i2c_cg160160_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_i2c_cg160160_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_ids4073_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_ids4073_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_ids4073_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_i2c_ids4073_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_i2c_ids4073_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1611_i2c_ids4073_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1698_160x160_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1698_160x160_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1698_160x160_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7511_avd_320x240_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7511_avd_320x240_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7511_avd_320x240_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7511_640x320_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7511_640x320_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7511_640x320_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7528_nhd_c160100_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7528_nhd_c160100_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7528_nhd_c160100_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7528_i2c_nhd_c160100_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7528_i2c_nhd_c160100_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7528_i2c_nhd_c160100_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7528_erc16064_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7528_erc16064_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7528_erc16064_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7528_i2c_erc16064_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7528_i2c_erc16064_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7528_i2c_erc16064_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1617_jlx128128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1617_jlx128128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1617_jlx128128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1617_i2c_jlx128128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1617_i2c_jlx128128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1617_i2c_jlx128128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_ea_dogm128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_lm6063_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_64128n_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_zolen_128x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_lm6059_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_ks0713_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_lx12864_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_erc12864_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_erc12864_alt_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_nhd_c12864_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_jlx12864_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_ea_dogm128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_lm6063_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_64128n_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_zolen_128x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_lm6059_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_ks0713_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_lx12864_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_erc12864_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_erc12864_alt_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_nhd_c12864_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_jlx12864_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_ea_dogm128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_lm6063_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_64128n_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_zolen_128x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_lm6059_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_ks0713_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_lx12864_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_erc12864_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_erc12864_alt_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_nhd_c12864_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_jlx12864_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_nhd_c12832_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_nhd_c12832_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_nhd_c12832_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7539_192x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7539_192x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7539_192x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7539_i2c_192x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7539_i2c_192x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7539_i2c_192x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1601_128x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1601_128x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1601_128x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1601_i2c_128x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1601_i2c_128x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1601_i2c_128x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1601_128x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1601_128x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1601_128x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1601_i2c_128x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1601_i2c_128x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_uc1601_i2c_128x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_ea_dogm132_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_ea_dogm132_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7565_ea_dogm132_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_pi_132x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_pi_132x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_pi_132x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_pi_132x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_pi_132x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_pi_132x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_jlx12864_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_enh_dg128064_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_enh_dg128064i_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_os12864_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_jlx12864_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_enh_dg128064_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_enh_dg128064i_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_os12864_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_jlx12864_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_enh_dg128064_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_enh_dg128064i_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_os12864_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_jlx12864_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_enh_dg128064_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_enh_dg128064i_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_os12864_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_jlx12864_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_enh_dg128064_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_enh_dg128064i_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_os12864_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_jlx12864_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_enh_dg128064_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_enh_dg128064i_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_os12864_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_erc13232_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_erc13232_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_erc13232_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_erc13232_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_erc13232_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_erc13232_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_erc12864_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_erc12864_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_erc12864_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_96x65_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_96x65_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_96x65_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_96x65_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_96x65_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_96x65_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_122x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_122x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_122x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_122x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_122x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_122x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_64x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_hem6432_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_64x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_hem6432_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_64x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_hem6432_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_64x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_hem6432_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_64x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_hem6432_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_64x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_hem6432_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_lw12832_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_yxd12832_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_lw12832_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_yxd12832_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_lw12832_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_yxd12832_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_lw12832_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_lw12832_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7567_i2c_lw12832_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7571_128x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7571_128x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7571_128x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7571_i2c_128x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7571_i2c_128x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7571_i2c_128x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7571_128x96_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7571_g12896_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7571_128x96_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7571_g12896_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7571_128x96_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7571_g12896_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7571_i2c_128x96_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7571_i2c_g12896_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7571_i2c_128x96_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7571_i2c_g12896_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7571_i2c_128x96_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7571_i2c_g12896_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7302_122x250_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7302_122x250_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7302_122x250_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7305_122x250_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7305_122x250_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7305_122x250_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7305_200x200_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7305_200x200_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7305_200x200_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7305_168x384_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7305_168x384_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7305_168x384_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7305_300x400_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7305_300x400_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7305_300x400_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7586s_s028hn118a_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7586s_s028hn118a_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7586s_s028hn118a_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7586s_jlx384160_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7586s_jlx384160_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7586s_jlx384160_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7586s_erc240160_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7586s_ymc240160_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7586s_erc240160_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7586s_ymc240160_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7586s_erc240160_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7586s_ymc240160_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7586s_jlx320160_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7586s_jlx320160_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7586s_jlx320160_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7586s_md240128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7586s_md240128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7586s_md240128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7588_jlx12864_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7588_jlx12864_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7588_jlx12864_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7588_i2c_jlx12864_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7588_i2c_jlx12864_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st7588_i2c_jlx12864_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75160_jm16096_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75160_jm16096_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75160_jm16096_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75160_i2c_jm16096_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75160_i2c_jm16096_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75160_i2c_jm16096_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75161_jlx160160_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75161_jlx160160_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75161_jlx160160_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75161_i2c_jlx160160_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75161_i2c_jlx160160_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75161_i2c_jlx160160_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx256128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_wo256x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx256128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_wo256x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx256128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_wo256x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx256128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_wo256x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx256128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_wo256x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx256128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_wo256x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_128x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_128x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_128x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_128x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_128x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_128x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx256160_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx256160m_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx256160_alt_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx256160_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx256160m_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx256160_alt_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx256160_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx256160m_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx256160_alt_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx256160_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx256160m_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx256160_alt_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx256160_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx256160m_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx256160_alt_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx256160_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx256160m_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx256160_alt_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx240160_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx240160_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx240160_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx240160_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx240160_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx240160_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx25664_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx25664_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx25664_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx25664_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx25664_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx25664_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx172104_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx172104_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx172104_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx172104_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx172104_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx172104_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx19296_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx19296_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx19296_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx19296_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx19296_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx19296_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx16080_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx16080_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_jlx16080_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx16080_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx16080_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75256_i2c_jlx16080_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75320_jlx320240_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75320_jlx320240_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75320_jlx320240_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75320_i2c_jlx320240_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75320_i2c_jlx320240_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_st75320_i2c_jlx320240_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_nt7534_tg12864r_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_nt7534_tg12864r_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_nt7534_tg12864r_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ist3020_erc19264_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ist3020_erc19264_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ist3020_erc19264_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ist3088_320x240_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ist3088_320x240_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ist3088_320x240_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ist7920_128x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ist7920_128x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ist7920_128x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sbn1661_122x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sbn1661_122x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sbn1661_122x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sed1520_122x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sed1520_122x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sed1520_122x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ks0108_128x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ks0108_128x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ks0108_128x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ks0108_erm19264_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ks0108_erm19264_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ks0108_erm19264_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t7932_150x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t7932_150x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t7932_150x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_hd44102_100x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_hd44102_100x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_hd44102_100x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_lc7981_160x80_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_lc7981_160x80_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_lc7981_160x80_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_lc7981_160x160_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_lc7981_160x160_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_lc7981_160x160_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_lc7981_240x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_lc7981_240x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_lc7981_240x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_lc7981_240x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_lc7981_240x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_lc7981_240x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_lc7981_128x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_lc7981_128x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_lc7981_128x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t6963_240x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t6963_240x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t6963_240x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t6963_240x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t6963_240x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t6963_240x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t6963_256x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t6963_256x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t6963_256x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t6963_128x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t6963_128x64_alt_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t6963_128x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t6963_128x64_alt_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t6963_128x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t6963_128x64_alt_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t6963_160x80_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t6963_160x80_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t6963_160x80_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t6963_128x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t6963_128x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t6963_128x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t6963_128x160_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t6963_128x160_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_t6963_128x160_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1320_160x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1320_160x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1320_160x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1320_128x72_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1320_128x72_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1320_128x72_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1320_160x132_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1320_160x132_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1320_160x132_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1320_160x80_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1320_160x80_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1320_160x80_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1320_i2c_160x80_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1320_i2c_160x80_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1320_i2c_160x80_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1322_240x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1322_topwin_240x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1322_240x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1322_topwin_240x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1322_240x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1322_topwin_240x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1322_nhd_256x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1322_zjy_256x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1322_nhd_256x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1322_zjy_256x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1322_nhd_256x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1322_zjy_256x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1322_nhd_128x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1322_nhd_128x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1322_nhd_128x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1362z_256x64_oel1m0033we_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1362z_256x64_oel1m0033we_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1362z_256x64_oel1m0033we_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1362z_i2c_256x64_oel1m0033we_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1362z_i2c_256x64_oel1m0033we_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1362z_i2c_256x64_oel1m0033we_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1362_256x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1362_256x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1362_256x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1362_i2c_256x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1362_i2c_256x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1362_i2c_256x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1362_206x36_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1362_206x36_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1362_206x36_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1362_i2c_206x36_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1362_i2c_206x36_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1362_i2c_206x36_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1363_256x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1363_256x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1363_256x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1363_i2c_256x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1363_i2c_256x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1363_i2c_256x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1606_172x72_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1606_172x72_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1606_172x72_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1607_200x200_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1607_gd_200x200_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1607_ws_200x200_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1607_200x200_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1607_gd_200x200_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1607_ws_200x200_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1607_200x200_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1607_gd_200x200_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1607_ws_200x200_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_il3820_296x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_il3820_v2_296x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_il3820_296x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_il3820_v2_296x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_il3820_296x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_il3820_v2_296x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sed1330_240x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sed1330_240x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sed1330_240x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sed1330_240x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sed1330_240x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sed1330_240x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sed1330_256x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sed1330_256x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sed1330_256x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ra8835_nhd_240x128_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ra8835_nhd_240x128_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ra8835_nhd_240x128_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ra8835_320x240_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ra8835_320x240_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ra8835_320x240_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sed1330_320x200_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sed1330_320x200_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_sed1330_320x200_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_max7219_64x8_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_max7219_64x8_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_max7219_64x8_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_max7219_32x8_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_max7219_32x8_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_max7219_32x8_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_max7219_8x8_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_max7219_8x8_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_max7219_8x8_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_s1d15300_lm6023_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_s1d15300_lm6023_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_s1d15300_lm6023_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_s1d15300_97x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_s1d15300_100x32_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_s1d15300_100x32i_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_s1d15300_97x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_s1d15300_100x32_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_s1d15300_100x32i_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_s1d15300_97x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_s1d15300_100x32_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_s1d15300_100x32i_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_s1d15e06_160100_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_s1d15e06_160100_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_s1d15e06_160100_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_s1d15721_240x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_s1d15721_240x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_s1d15721_240x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_gu800_128x64_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_gu800_128x64_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_gu800_128x64_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_gu800_160x16_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_gu800_160x16_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_gu800_160x16_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_gp1287ai_256x50_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_gp1287ai_256x50_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_gp1287ai_256x50_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_gp1247ai_253x63_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_gp1247ai_253x63_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_gp1247ai_253x63_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_gp1294ai_256x48_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_gp1294ai_256x48_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_gp1294ai_256x48_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_a2printer_384x240_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_a2printer_384x240_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_a2printer_384x240_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1315_128x64_noname_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1315_128x64_noname_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1315_128x64_noname_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1315_i2c_128x64_noname_1(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1315_i2c_128x64_noname_2(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_Setup_ssd1315_i2c_128x64_noname_f(u8g2: [*c]u8g2_t, rotation: [*c]const u8g2_cb_t, byte_cb: u8x8_msg_cb, gpio_and_delay_cb: u8x8_msg_cb) void;
pub extern fn u8g2_SendBuffer(u8g2: [*c]u8g2_t) void;
pub extern fn u8g2_ClearBuffer(u8g2: [*c]u8g2_t) void;
pub extern fn u8g2_SetBufferCurrTileRow(u8g2: [*c]u8g2_t, row: u8) void;
pub extern fn u8g2_FirstPage(u8g2: [*c]u8g2_t) void;
pub extern fn u8g2_NextPage(u8g2: [*c]u8g2_t) u8;
pub extern fn u8g2_UpdateDisplayArea(u8g2: [*c]u8g2_t, tx: u8, ty: u8, tw: u8, th: u8) void;
pub extern fn u8g2_UpdateDisplay(u8g2: [*c]u8g2_t) void;
pub extern fn u8g2_WriteBufferPBM(u8g2: [*c]u8g2_t, out: ?*const fn ([*c]const u8) callconv(.c) void) void;
pub extern fn u8g2_WriteBufferXBM(u8g2: [*c]u8g2_t, out: ?*const fn ([*c]const u8) callconv(.c) void) void;
pub extern fn u8g2_WriteBufferPBM2(u8g2: [*c]u8g2_t, out: ?*const fn ([*c]const u8) callconv(.c) void) void;
pub extern fn u8g2_WriteBufferXBM2(u8g2: [*c]u8g2_t, out: ?*const fn ([*c]const u8) callconv(.c) void) void;
pub extern fn u8g2_ll_hvline_vertical_top_lsb(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, len: u8g2_uint_t, dir: u8) void;
pub extern fn u8g2_ll_hvline_horizontal_right_lsb(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, len: u8g2_uint_t, dir: u8) void;
pub extern fn u8g2_DrawHVLine(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, len: u8g2_uint_t, dir: u8) void;
pub extern fn u8g2_DrawHLine(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, len: u8g2_uint_t) void;
pub extern fn u8g2_DrawVLine(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, len: u8g2_uint_t) void;
pub extern fn u8g2_DrawPixel(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t) void;
pub extern fn u8g2_SetDrawColor(u8g2: [*c]u8g2_t, color: u8) void;
pub extern fn u8g2_SetBitmapMode(u8g2: [*c]u8g2_t, is_transparent: u8) void;
pub extern fn u8g2_DrawHorizontalBitmap(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, len: u8g2_uint_t, b: [*c]const u8) void;
pub extern fn u8g2_DrawBitmap(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, cnt: u8g2_uint_t, h: u8g2_uint_t, bitmap: [*c]const u8) void;
pub extern fn u8g2_DrawXBM(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, w: u8g2_uint_t, h: u8g2_uint_t, bitmap: [*c]const u8) void;
pub extern fn u8g2_DrawXBMP(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, w: u8g2_uint_t, h: u8g2_uint_t, bitmap: [*c]const u8) void;
pub extern fn u8g2_IsIntersection(u8g2: [*c]u8g2_t, x0: u8g2_uint_t, y0: u8g2_uint_t, x1: u8g2_uint_t, y1: u8g2_uint_t) u8;
pub extern fn u8g2_DrawCircle(u8g2: [*c]u8g2_t, x0: u8g2_uint_t, y0: u8g2_uint_t, rad: u8g2_uint_t, option: u8) void;
pub extern fn u8g2_DrawDisc(u8g2: [*c]u8g2_t, x0: u8g2_uint_t, y0: u8g2_uint_t, rad: u8g2_uint_t, option: u8) void;
pub extern fn u8g2_DrawEllipse(u8g2: [*c]u8g2_t, x0: u8g2_uint_t, y0: u8g2_uint_t, rx: u8g2_uint_t, ry: u8g2_uint_t, option: u8) void;
pub extern fn u8g2_DrawFilledEllipse(u8g2: [*c]u8g2_t, x0: u8g2_uint_t, y0: u8g2_uint_t, rx: u8g2_uint_t, ry: u8g2_uint_t, option: u8) void;
pub extern fn u8g2_DrawArc(u8g2: [*c]u8g2_t, x0: u8g2_uint_t, y0: u8g2_uint_t, rad: u8g2_uint_t, start: u8, end: u8) void;
pub extern fn u8g2_DrawLine(u8g2: [*c]u8g2_t, x1: u8g2_uint_t, y1: u8g2_uint_t, x2: u8g2_uint_t, y2: u8g2_uint_t) void;
pub extern fn u8g2_DrawBox(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, w: u8g2_uint_t, h: u8g2_uint_t) void;
pub extern fn u8g2_DrawFrame(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, w: u8g2_uint_t, h: u8g2_uint_t) void;
pub extern fn u8g2_DrawRBox(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, w: u8g2_uint_t, h: u8g2_uint_t, r: u8g2_uint_t) void;
pub extern fn u8g2_DrawRFrame(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, w: u8g2_uint_t, h: u8g2_uint_t, r: u8g2_uint_t) void;
pub extern fn u8g2_DrawButtonFrame(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, flags: u8g2_uint_t, text_width: u8g2_uint_t, padding_h: u8g2_uint_t, padding_v: u8g2_uint_t) void;
pub extern fn u8g2_DrawButtonUTF8(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, flags: u8g2_uint_t, width: u8g2_uint_t, padding_h: u8g2_uint_t, padding_v: u8g2_uint_t, text: [*c]const u8) void;
pub extern fn u8g2_ClearPolygonXY() void;
pub extern fn u8g2_AddPolygonXY(u8g2: [*c]u8g2_t, x: i16, y: i16) void;
pub extern fn u8g2_DrawPolygon(u8g2: [*c]u8g2_t) void;
pub extern fn u8g2_DrawTriangle(u8g2: [*c]u8g2_t, x0: i16, y0: i16, x1: i16, y1: i16, x2: i16, y2: i16) void;
pub extern fn u8g2_GetKerning(u8g2: [*c]u8g2_t, kerning: [*c]u8g2_kerning_t, e1: u16, e2: u16) u8;
pub extern fn u8g2_GetKerningByTable(u8g2: [*c]u8g2_t, kt: [*c]const u16, e1: u16, e2: u16) u8;
pub extern fn u8g2_add_vector_y(dy: u8g2_uint_t, x: i8, y: i8, dir: u8) u8g2_uint_t;
pub extern fn u8g2_add_vector_x(dx: u8g2_uint_t, x: i8, y: i8, dir: u8) u8g2_uint_t;
pub extern fn u8g2_GetFontSize(font_arg: [*c]const u8) usize;
pub extern fn u8g2_SetFont(u8g2: [*c]u8g2_t, font: [*c]const u8) void;
pub extern fn u8g2_SetFontMode(u8g2: [*c]u8g2_t, is_transparent: u8) void;
pub extern fn u8g2_IsGlyph(u8g2: [*c]u8g2_t, requested_encoding: u16) u8;
pub extern fn u8g2_GetGlyphWidth(u8g2: [*c]u8g2_t, requested_encoding: u16) i8;
pub extern fn u8g2_DrawGlyph(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, encoding: u16) u8g2_uint_t;
pub extern fn u8g2_DrawGlyphX2(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, encoding: u16) u8g2_uint_t;
pub extern fn u8g2_GetStrX(u8g2: [*c]u8g2_t, s: [*c]const u8) i8;
pub extern fn u8g2_GetXOffsetGlyph(u8g2: [*c]u8g2_t, encoding: u16) i8;
pub extern fn u8g2_GetXOffsetUTF8(u8g2: [*c]u8g2_t, utf8: [*c]const u8) i8;
pub extern fn u8g2_SetFontDirection(u8g2: [*c]u8g2_t, dir: u8) void;
pub extern fn u8g2_DrawStr(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, str: [*c]const u8) u8g2_uint_t;
pub extern fn u8g2_DrawStrX2(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, str: [*c]const u8) u8g2_uint_t;
pub extern fn u8g2_DrawUTF8(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, str: [*c]const u8) u8g2_uint_t;
pub extern fn u8g2_DrawUTF8X2(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, str: [*c]const u8) u8g2_uint_t;
pub extern fn u8g2_DrawExtendedUTF8(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, to_left: u8, kerning: [*c]u8g2_kerning_t, str: [*c]const u8) u8g2_uint_t;
pub extern fn u8g2_DrawExtUTF8(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, to_left: u8, kerning_table: [*c]const u16, str: [*c]const u8) u8g2_uint_t;
pub extern fn u8g2_IsAllValidUTF8(u8g2: [*c]u8g2_t, str: [*c]const u8) u8;
pub extern fn u8g2_GetStrWidth(u8g2: [*c]u8g2_t, s: [*c]const u8) u8g2_uint_t;
pub extern fn u8g2_GetUTF8Width(u8g2: [*c]u8g2_t, str: [*c]const u8) u8g2_uint_t;
pub extern fn u8g2_SetFontPosBaseline(u8g2: [*c]u8g2_t) void;
pub extern fn u8g2_SetFontPosBottom(u8g2: [*c]u8g2_t) void;
pub extern fn u8g2_SetFontPosTop(u8g2: [*c]u8g2_t) void;
pub extern fn u8g2_SetFontPosCenter(u8g2: [*c]u8g2_t) void;
pub extern fn u8g2_SetFontRefHeightText(u8g2: [*c]u8g2_t) void;
pub extern fn u8g2_SetFontRefHeightExtendedText(u8g2: [*c]u8g2_t) void;
pub extern fn u8g2_SetFontRefHeightAll(u8g2: [*c]u8g2_t) void;
pub extern fn u8g2_DrawHB(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, data: [*c]const u8) void;
pub extern fn u8g2_DrawLog(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, u8log: [*c]u8log_t) void;
pub extern fn u8log_u8g2_cb(u8log: [*c]u8log_t) void;
pub extern fn u8g2_DrawUTF8Line(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, w: u8g2_uint_t, s: [*c]const u8, border_size: u8, is_invert: u8) void;
pub extern fn u8g2_DrawUTF8Lines(u8g2: [*c]u8g2_t, x: u8g2_uint_t, y: u8g2_uint_t, w: u8g2_uint_t, line_height: u8g2_uint_t, s: [*c]const u8) u8g2_uint_t;
pub extern fn u8g2_UserInterfaceSelectionList(u8g2: [*c]u8g2_t, title: [*c]const u8, start_pos: u8, sl: [*c]const u8) u8;
pub extern fn u8g2_UserInterfaceMessage(u8g2: [*c]u8g2_t, title1: [*c]const u8, title2: [*c]const u8, title3: [*c]const u8, buttons: [*c]const u8) u8;
pub extern fn u8g2_UserInterfaceInputValue(u8g2: [*c]u8g2_t, title: [*c]const u8, pre: [*c]const u8, value: [*c]u8, lo: u8, hi: u8, digits: u8, post: [*c]const u8) u8;
pub extern fn u8g2_SetupBuffer_SDL_128x64(u8g2: [*c]u8g2_t, u8g2_cb: [*c]const u8g2_cb_t) void;
pub extern fn u8g2_SetupBuffer_SDL_128x64_4(u8g2: [*c]u8g2_t, u8g2_cb: [*c]const u8g2_cb_t) void;
pub extern fn u8g2_SetupBuffer_SDL_128x64_1(u8g2: [*c]u8g2_t, u8g2_cb: [*c]const u8g2_cb_t) void;
pub extern fn u8g2_SetupBuffer_SDL_256x128(u8g2: [*c]u8g2_t, u8g2_cb: [*c]const u8g2_cb_t) void;
pub extern fn u8g2_SetupBuffer_TGA_DESC(u8g2: [*c]u8g2_t, u8g2_cb: [*c]const u8g2_cb_t) void;
pub extern fn u8g2_SetupBuffer_TGA_LCD(u8g2: [*c]u8g2_t, u8g2_cb: [*c]const u8g2_cb_t) void;
pub extern fn u8g2_SetupBitmap(u8g2: [*c]u8g2_t, u8g2_cb: [*c]const u8g2_cb_t, pixel_width: u16, pixel_height: u16) void;
pub extern fn u8g2_SetupLinuxFb(u8g2: [*c]u8g2_t, u8g2_cb: [*c]const u8g2_cb_t, fb_device: [*c]const u8) void;
pub extern fn u8g2_SetupBuffer_Utf8(u8g2: [*c]u8g2_t, u8g2_cb: [*c]const u8g2_cb_t) void;
pub const u8g2_font_u8glib_4_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_u8glib_4_tf",
});
pub const u8g2_font_u8glib_4_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_u8glib_4_tr",
});
pub const u8g2_font_u8glib_4_hf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_u8glib_4_hf",
});
pub const u8g2_font_u8glib_4_hr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_u8glib_4_hr",
});
pub const u8g2_font_m2icon_5_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_m2icon_5_tf",
});
pub const u8g2_font_m2icon_7_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_m2icon_7_tf",
});
pub const u8g2_font_m2icon_9_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_m2icon_9_tf",
});
pub const u8g2_font_emoticons21_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_emoticons21_tr",
});
pub const u8g2_font_battery19_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_battery19_tn",
});
pub const u8g2_font_battery24_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_battery24_tr",
});
pub const u8g2_font_squeezed_r6_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_squeezed_r6_tr",
});
pub const u8g2_font_squeezed_r6_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_squeezed_r6_tn",
});
pub const u8g2_font_squeezed_b6_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_squeezed_b6_tr",
});
pub const u8g2_font_squeezed_b6_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_squeezed_b6_tn",
});
pub const u8g2_font_squeezed_r7_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_squeezed_r7_tr",
});
pub const u8g2_font_squeezed_r7_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_squeezed_r7_tn",
});
pub const u8g2_font_squeezed_b7_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_squeezed_b7_tr",
});
pub const u8g2_font_squeezed_b7_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_squeezed_b7_tn",
});
pub const u8g2_font_percent_circle_25_hn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_percent_circle_25_hn",
});
pub const u8g2_font_freedoomr10_tu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_freedoomr10_tu",
});
pub const u8g2_font_freedoomr10_mu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_freedoomr10_mu",
});
pub const u8g2_font_freedoomr25_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_freedoomr25_tn",
});
pub const u8g2_font_freedoomr25_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_freedoomr25_mn",
});
pub const u8g2_font_7Segments_26x42_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7Segments_26x42_mn",
});
pub const u8g2_font_7_Seg_33x19_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7_Seg_33x19_mn",
});
pub const u8g2_font_7_Seg_41x21_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7_Seg_41x21_mn",
});
pub const u8g2_font_tiny5_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tiny5_tf",
});
pub const u8g2_font_tiny5_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tiny5_tr",
});
pub const u8g2_font_tiny5_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tiny5_te",
});
pub const u8g2_font_tiny5_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tiny5_t_all",
});
pub const u8g2_font_04b_03b_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_04b_03b_tr",
});
pub const u8g2_font_04b_03_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_04b_03_tr",
});
pub const u8g2_font_amstrad_cpc_extended_8f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_amstrad_cpc_extended_8f",
});
pub const u8g2_font_amstrad_cpc_extended_8r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_amstrad_cpc_extended_8r",
});
pub const u8g2_font_amstrad_cpc_extended_8n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_amstrad_cpc_extended_8n",
});
pub const u8g2_font_amstrad_cpc_extended_8u: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_amstrad_cpc_extended_8u",
});
pub const u8g2_font_cursor_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cursor_tf",
});
pub const u8g2_font_cursor_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cursor_tr",
});
pub const u8g2_font_micro_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_micro_tr",
});
pub const u8g2_font_micro_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_micro_tn",
});
pub const u8g2_font_micro_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_micro_mr",
});
pub const u8g2_font_micro_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_micro_mn",
});
pub const u8g2_font_4x6_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_4x6_tf",
});
pub const u8g2_font_4x6_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_4x6_tr",
});
pub const u8g2_font_4x6_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_4x6_tn",
});
pub const u8g2_font_4x6_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_4x6_mf",
});
pub const u8g2_font_4x6_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_4x6_mr",
});
pub const u8g2_font_4x6_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_4x6_mn",
});
pub const u8g2_font_4x6_t_cyrillic: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_4x6_t_cyrillic",
});
pub const u8g2_font_5x7_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_5x7_tf",
});
pub const u8g2_font_5x7_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_5x7_tr",
});
pub const u8g2_font_5x7_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_5x7_tn",
});
pub const u8g2_font_5x7_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_5x7_mf",
});
pub const u8g2_font_5x7_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_5x7_mr",
});
pub const u8g2_font_5x7_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_5x7_mn",
});
pub const u8g2_font_5x7_t_cyrillic: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_5x7_t_cyrillic",
});
pub const u8g2_font_5x8_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_5x8_tf",
});
pub const u8g2_font_5x8_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_5x8_tr",
});
pub const u8g2_font_5x8_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_5x8_tn",
});
pub const u8g2_font_5x8_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_5x8_mf",
});
pub const u8g2_font_5x8_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_5x8_mr",
});
pub const u8g2_font_5x8_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_5x8_mn",
});
pub const u8g2_font_5x8_t_cyrillic: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_5x8_t_cyrillic",
});
pub const u8g2_font_6x10_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x10_tf",
});
pub const u8g2_font_6x10_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x10_tr",
});
pub const u8g2_font_6x10_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x10_tn",
});
pub const u8g2_font_6x10_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x10_mf",
});
pub const u8g2_font_6x10_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x10_mr",
});
pub const u8g2_font_6x10_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x10_mn",
});
pub const u8g2_font_6x12_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x12_tf",
});
pub const u8g2_font_6x12_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x12_tr",
});
pub const u8g2_font_6x12_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x12_tn",
});
pub const u8g2_font_6x12_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x12_te",
});
pub const u8g2_font_6x12_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x12_mf",
});
pub const u8g2_font_6x12_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x12_mr",
});
pub const u8g2_font_6x12_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x12_mn",
});
pub const u8g2_font_6x12_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x12_me",
});
pub const u8g2_font_6x12_t_symbols: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x12_t_symbols",
});
pub const u8g2_font_6x12_m_symbols: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x12_m_symbols",
});
pub const u8g2_font_6x12_t_cyrillic: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x12_t_cyrillic",
});
pub const u8g2_font_6x13_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x13_tf",
});
pub const u8g2_font_6x13_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x13_tr",
});
pub const u8g2_font_6x13_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x13_tn",
});
pub const u8g2_font_6x13_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x13_te",
});
pub const u8g2_font_6x13_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x13_mf",
});
pub const u8g2_font_6x13_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x13_mr",
});
pub const u8g2_font_6x13_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x13_mn",
});
pub const u8g2_font_6x13_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x13_me",
});
pub const u8g2_font_6x13_t_hebrew: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x13_t_hebrew",
});
pub const u8g2_font_6x13_t_cyrillic: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x13_t_cyrillic",
});
pub const u8g2_font_6x13B_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x13B_tf",
});
pub const u8g2_font_6x13B_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x13B_tr",
});
pub const u8g2_font_6x13B_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x13B_tn",
});
pub const u8g2_font_6x13B_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x13B_mf",
});
pub const u8g2_font_6x13B_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x13B_mr",
});
pub const u8g2_font_6x13B_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x13B_mn",
});
pub const u8g2_font_6x13B_t_hebrew: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x13B_t_hebrew",
});
pub const u8g2_font_6x13B_t_cyrillic: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x13B_t_cyrillic",
});
pub const u8g2_font_6x13O_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x13O_tf",
});
pub const u8g2_font_6x13O_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x13O_tr",
});
pub const u8g2_font_6x13O_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x13O_tn",
});
pub const u8g2_font_6x13O_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x13O_mf",
});
pub const u8g2_font_6x13O_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x13O_mr",
});
pub const u8g2_font_6x13O_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_6x13O_mn",
});
pub const u8g2_font_7x13_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x13_tf",
});
pub const u8g2_font_7x13_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x13_tr",
});
pub const u8g2_font_7x13_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x13_tn",
});
pub const u8g2_font_7x13_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x13_te",
});
pub const u8g2_font_7x13_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x13_mf",
});
pub const u8g2_font_7x13_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x13_mr",
});
pub const u8g2_font_7x13_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x13_mn",
});
pub const u8g2_font_7x13_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x13_me",
});
pub const u8g2_font_7x13_t_symbols: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x13_t_symbols",
});
pub const u8g2_font_7x13_m_symbols: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x13_m_symbols",
});
pub const u8g2_font_7x13_t_cyrillic: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x13_t_cyrillic",
});
pub const u8g2_font_7x13B_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x13B_tf",
});
pub const u8g2_font_7x13B_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x13B_tr",
});
pub const u8g2_font_7x13B_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x13B_tn",
});
pub const u8g2_font_7x13B_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x13B_mf",
});
pub const u8g2_font_7x13B_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x13B_mr",
});
pub const u8g2_font_7x13B_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x13B_mn",
});
pub const u8g2_font_7x13O_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x13O_tf",
});
pub const u8g2_font_7x13O_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x13O_tr",
});
pub const u8g2_font_7x13O_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x13O_tn",
});
pub const u8g2_font_7x13O_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x13O_mf",
});
pub const u8g2_font_7x13O_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x13O_mr",
});
pub const u8g2_font_7x13O_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x13O_mn",
});
pub const u8g2_font_7x14_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x14_tf",
});
pub const u8g2_font_7x14_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x14_tr",
});
pub const u8g2_font_7x14_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x14_tn",
});
pub const u8g2_font_7x14_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x14_mf",
});
pub const u8g2_font_7x14_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x14_mr",
});
pub const u8g2_font_7x14_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x14_mn",
});
pub const u8g2_font_7x14B_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x14B_tf",
});
pub const u8g2_font_7x14B_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x14B_tr",
});
pub const u8g2_font_7x14B_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x14B_tn",
});
pub const u8g2_font_7x14B_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x14B_mf",
});
pub const u8g2_font_7x14B_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x14B_mr",
});
pub const u8g2_font_7x14B_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_7x14B_mn",
});
pub const u8g2_font_8x13_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_8x13_tf",
});
pub const u8g2_font_8x13_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_8x13_tr",
});
pub const u8g2_font_8x13_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_8x13_tn",
});
pub const u8g2_font_8x13_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_8x13_te",
});
pub const u8g2_font_8x13_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_8x13_mf",
});
pub const u8g2_font_8x13_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_8x13_mr",
});
pub const u8g2_font_8x13_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_8x13_mn",
});
pub const u8g2_font_8x13_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_8x13_me",
});
pub const u8g2_font_8x13_t_symbols: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_8x13_t_symbols",
});
pub const u8g2_font_8x13_m_symbols: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_8x13_m_symbols",
});
pub const u8g2_font_8x13_t_cyrillic: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_8x13_t_cyrillic",
});
pub const u8g2_font_8x13B_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_8x13B_tf",
});
pub const u8g2_font_8x13B_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_8x13B_tr",
});
pub const u8g2_font_8x13B_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_8x13B_tn",
});
pub const u8g2_font_8x13B_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_8x13B_mf",
});
pub const u8g2_font_8x13B_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_8x13B_mr",
});
pub const u8g2_font_8x13B_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_8x13B_mn",
});
pub const u8g2_font_8x13O_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_8x13O_tf",
});
pub const u8g2_font_8x13O_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_8x13O_tr",
});
pub const u8g2_font_8x13O_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_8x13O_tn",
});
pub const u8g2_font_8x13O_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_8x13O_mf",
});
pub const u8g2_font_8x13O_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_8x13O_mr",
});
pub const u8g2_font_8x13O_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_8x13O_mn",
});
pub const u8g2_font_9x15_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x15_tf",
});
pub const u8g2_font_9x15_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x15_tr",
});
pub const u8g2_font_9x15_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x15_tn",
});
pub const u8g2_font_9x15_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x15_te",
});
pub const u8g2_font_9x15_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x15_mf",
});
pub const u8g2_font_9x15_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x15_mr",
});
pub const u8g2_font_9x15_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x15_mn",
});
pub const u8g2_font_9x15_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x15_me",
});
pub const u8g2_font_9x15_t_symbols: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x15_t_symbols",
});
pub const u8g2_font_9x15_m_symbols: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x15_m_symbols",
});
pub const u8g2_font_9x15_t_cyrillic: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x15_t_cyrillic",
});
pub const u8g2_font_9x15B_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x15B_tf",
});
pub const u8g2_font_9x15B_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x15B_tr",
});
pub const u8g2_font_9x15B_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x15B_tn",
});
pub const u8g2_font_9x15B_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x15B_mf",
});
pub const u8g2_font_9x15B_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x15B_mr",
});
pub const u8g2_font_9x15B_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x15B_mn",
});
pub const u8g2_font_9x18_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x18_tf",
});
pub const u8g2_font_9x18_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x18_tr",
});
pub const u8g2_font_9x18_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x18_tn",
});
pub const u8g2_font_9x18_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x18_mf",
});
pub const u8g2_font_9x18_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x18_mr",
});
pub const u8g2_font_9x18_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x18_mn",
});
pub const u8g2_font_9x18B_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x18B_tf",
});
pub const u8g2_font_9x18B_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x18B_tr",
});
pub const u8g2_font_9x18B_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x18B_tn",
});
pub const u8g2_font_9x18B_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x18B_mf",
});
pub const u8g2_font_9x18B_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x18B_mr",
});
pub const u8g2_font_9x18B_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x18B_mn",
});
pub const u8g2_font_10x20_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_10x20_tf",
});
pub const u8g2_font_10x20_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_10x20_tr",
});
pub const u8g2_font_10x20_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_10x20_tn",
});
pub const u8g2_font_10x20_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_10x20_te",
});
pub const u8g2_font_10x20_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_10x20_mf",
});
pub const u8g2_font_10x20_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_10x20_mr",
});
pub const u8g2_font_10x20_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_10x20_mn",
});
pub const u8g2_font_10x20_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_10x20_me",
});
pub const u8g2_font_10x20_t_greek: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_10x20_t_greek",
});
pub const u8g2_font_10x20_t_cyrillic: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_10x20_t_cyrillic",
});
pub const u8g2_font_10x20_t_arabic: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_10x20_t_arabic",
});
pub const u8g2_font_siji_t_6x10: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_siji_t_6x10",
});
pub const u8g2_font_waffle_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_waffle_t_all",
});
pub const u8g2_font_tom_thumb_4x6_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tom_thumb_4x6_t_all",
});
pub const u8g2_font_tom_thumb_4x6_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tom_thumb_4x6_tf",
});
pub const u8g2_font_tom_thumb_4x6_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tom_thumb_4x6_tr",
});
pub const u8g2_font_tom_thumb_4x6_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tom_thumb_4x6_tn",
});
pub const u8g2_font_tom_thumb_4x6_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tom_thumb_4x6_te",
});
pub const u8g2_font_tom_thumb_4x6_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tom_thumb_4x6_mf",
});
pub const u8g2_font_tom_thumb_4x6_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tom_thumb_4x6_mr",
});
pub const u8g2_font_tom_thumb_4x6_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tom_thumb_4x6_mn",
});
pub const u8g2_font_tom_thumb_4x6_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tom_thumb_4x6_me",
});
pub const u8g2_font_mystery_quest_24_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mystery_quest_24_tf",
});
pub const u8g2_font_mystery_quest_24_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mystery_quest_24_tr",
});
pub const u8g2_font_mystery_quest_24_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mystery_quest_24_tn",
});
pub const u8g2_font_mystery_quest_28_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mystery_quest_28_tf",
});
pub const u8g2_font_mystery_quest_28_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mystery_quest_28_tr",
});
pub const u8g2_font_mystery_quest_28_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mystery_quest_28_tn",
});
pub const u8g2_font_mystery_quest_32_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mystery_quest_32_tr",
});
pub const u8g2_font_mystery_quest_32_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mystery_quest_32_tn",
});
pub const u8g2_font_mystery_quest_36_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mystery_quest_36_tn",
});
pub const u8g2_font_mystery_quest_42_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mystery_quest_42_tn",
});
pub const u8g2_font_mystery_quest_48_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mystery_quest_48_tn",
});
pub const u8g2_font_mystery_quest_56_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mystery_quest_56_tn",
});
pub const u8g2_font_t0_11_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_11_tf",
});
pub const u8g2_font_t0_11_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_11_tr",
});
pub const u8g2_font_t0_11_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_11_tn",
});
pub const u8g2_font_t0_11_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_11_te",
});
pub const u8g2_font_t0_11_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_11_mf",
});
pub const u8g2_font_t0_11_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_11_mr",
});
pub const u8g2_font_t0_11_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_11_mn",
});
pub const u8g2_font_t0_11_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_11_me",
});
pub const u8g2_font_t0_11_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_11_t_all",
});
pub const u8g2_font_t0_11_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_11_t_symbol",
});
pub const u8g2_font_t0_11b_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_11b_tf",
});
pub const u8g2_font_t0_11b_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_11b_tr",
});
pub const u8g2_font_t0_11b_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_11b_tn",
});
pub const u8g2_font_t0_11b_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_11b_te",
});
pub const u8g2_font_t0_11b_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_11b_mf",
});
pub const u8g2_font_t0_11b_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_11b_mr",
});
pub const u8g2_font_t0_11b_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_11b_mn",
});
pub const u8g2_font_t0_11b_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_11b_me",
});
pub const u8g2_font_t0_12_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_12_tf",
});
pub const u8g2_font_t0_12_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_12_tr",
});
pub const u8g2_font_t0_12_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_12_tn",
});
pub const u8g2_font_t0_12_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_12_te",
});
pub const u8g2_font_t0_12_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_12_mf",
});
pub const u8g2_font_t0_12_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_12_mr",
});
pub const u8g2_font_t0_12_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_12_mn",
});
pub const u8g2_font_t0_12_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_12_me",
});
pub const u8g2_font_t0_12_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_12_t_symbol",
});
pub const u8g2_font_t0_12b_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_12b_tf",
});
pub const u8g2_font_t0_12b_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_12b_tr",
});
pub const u8g2_font_t0_12b_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_12b_tn",
});
pub const u8g2_font_t0_12b_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_12b_te",
});
pub const u8g2_font_t0_12b_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_12b_mf",
});
pub const u8g2_font_t0_12b_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_12b_mr",
});
pub const u8g2_font_t0_12b_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_12b_mn",
});
pub const u8g2_font_t0_12b_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_12b_me",
});
pub const u8g2_font_t0_13_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_13_tf",
});
pub const u8g2_font_t0_13_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_13_tr",
});
pub const u8g2_font_t0_13_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_13_tn",
});
pub const u8g2_font_t0_13_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_13_te",
});
pub const u8g2_font_t0_13_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_13_mf",
});
pub const u8g2_font_t0_13_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_13_mr",
});
pub const u8g2_font_t0_13_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_13_mn",
});
pub const u8g2_font_t0_13_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_13_me",
});
pub const u8g2_font_t0_13_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_13_t_symbol",
});
pub const u8g2_font_t0_13b_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_13b_tf",
});
pub const u8g2_font_t0_13b_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_13b_tr",
});
pub const u8g2_font_t0_13b_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_13b_tn",
});
pub const u8g2_font_t0_13b_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_13b_te",
});
pub const u8g2_font_t0_13b_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_13b_mf",
});
pub const u8g2_font_t0_13b_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_13b_mr",
});
pub const u8g2_font_t0_13b_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_13b_mn",
});
pub const u8g2_font_t0_13b_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_13b_me",
});
pub const u8g2_font_t0_14_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_14_tf",
});
pub const u8g2_font_t0_14_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_14_tr",
});
pub const u8g2_font_t0_14_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_14_tn",
});
pub const u8g2_font_t0_14_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_14_te",
});
pub const u8g2_font_t0_14_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_14_mf",
});
pub const u8g2_font_t0_14_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_14_mr",
});
pub const u8g2_font_t0_14_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_14_mn",
});
pub const u8g2_font_t0_14_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_14_me",
});
pub const u8g2_font_t0_14_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_14_t_symbol",
});
pub const u8g2_font_t0_14b_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_14b_tf",
});
pub const u8g2_font_t0_14b_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_14b_tr",
});
pub const u8g2_font_t0_14b_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_14b_tn",
});
pub const u8g2_font_t0_14b_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_14b_te",
});
pub const u8g2_font_t0_14b_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_14b_mf",
});
pub const u8g2_font_t0_14b_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_14b_mr",
});
pub const u8g2_font_t0_14b_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_14b_mn",
});
pub const u8g2_font_t0_14b_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_14b_me",
});
pub const u8g2_font_t0_15_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_15_tf",
});
pub const u8g2_font_t0_15_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_15_tr",
});
pub const u8g2_font_t0_15_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_15_tn",
});
pub const u8g2_font_t0_15_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_15_te",
});
pub const u8g2_font_t0_15_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_15_mf",
});
pub const u8g2_font_t0_15_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_15_mr",
});
pub const u8g2_font_t0_15_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_15_mn",
});
pub const u8g2_font_t0_15_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_15_me",
});
pub const u8g2_font_t0_15_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_15_t_symbol",
});
pub const u8g2_font_t0_15b_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_15b_tf",
});
pub const u8g2_font_t0_15b_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_15b_tr",
});
pub const u8g2_font_t0_15b_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_15b_tn",
});
pub const u8g2_font_t0_15b_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_15b_te",
});
pub const u8g2_font_t0_15b_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_15b_mf",
});
pub const u8g2_font_t0_15b_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_15b_mr",
});
pub const u8g2_font_t0_15b_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_15b_mn",
});
pub const u8g2_font_t0_15b_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_15b_me",
});
pub const u8g2_font_t0_16_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_16_tf",
});
pub const u8g2_font_t0_16_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_16_tr",
});
pub const u8g2_font_t0_16_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_16_tn",
});
pub const u8g2_font_t0_16_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_16_te",
});
pub const u8g2_font_t0_16_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_16_mf",
});
pub const u8g2_font_t0_16_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_16_mr",
});
pub const u8g2_font_t0_16_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_16_mn",
});
pub const u8g2_font_t0_16_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_16_me",
});
pub const u8g2_font_t0_16_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_16_t_symbol",
});
pub const u8g2_font_t0_16b_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_16b_tf",
});
pub const u8g2_font_t0_16b_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_16b_tr",
});
pub const u8g2_font_t0_16b_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_16b_tn",
});
pub const u8g2_font_t0_16b_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_16b_te",
});
pub const u8g2_font_t0_16b_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_16b_mf",
});
pub const u8g2_font_t0_16b_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_16b_mr",
});
pub const u8g2_font_t0_16b_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_16b_mn",
});
pub const u8g2_font_t0_16b_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_16b_me",
});
pub const u8g2_font_t0_17_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_17_tf",
});
pub const u8g2_font_t0_17_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_17_tr",
});
pub const u8g2_font_t0_17_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_17_tn",
});
pub const u8g2_font_t0_17_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_17_te",
});
pub const u8g2_font_t0_17_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_17_mf",
});
pub const u8g2_font_t0_17_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_17_mr",
});
pub const u8g2_font_t0_17_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_17_mn",
});
pub const u8g2_font_t0_17_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_17_me",
});
pub const u8g2_font_t0_17_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_17_t_symbol",
});
pub const u8g2_font_t0_17b_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_17b_tf",
});
pub const u8g2_font_t0_17b_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_17b_tr",
});
pub const u8g2_font_t0_17b_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_17b_tn",
});
pub const u8g2_font_t0_17b_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_17b_te",
});
pub const u8g2_font_t0_17b_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_17b_mf",
});
pub const u8g2_font_t0_17b_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_17b_mr",
});
pub const u8g2_font_t0_17b_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_17b_mn",
});
pub const u8g2_font_t0_17b_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_17b_me",
});
pub const u8g2_font_t0_18_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_18_tf",
});
pub const u8g2_font_t0_18_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_18_tr",
});
pub const u8g2_font_t0_18_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_18_tn",
});
pub const u8g2_font_t0_18_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_18_te",
});
pub const u8g2_font_t0_18_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_18_mf",
});
pub const u8g2_font_t0_18_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_18_mr",
});
pub const u8g2_font_t0_18_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_18_mn",
});
pub const u8g2_font_t0_18_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_18_me",
});
pub const u8g2_font_t0_18_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_18_t_symbol",
});
pub const u8g2_font_t0_18b_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_18b_tf",
});
pub const u8g2_font_t0_18b_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_18b_tr",
});
pub const u8g2_font_t0_18b_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_18b_tn",
});
pub const u8g2_font_t0_18b_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_18b_te",
});
pub const u8g2_font_t0_18b_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_18b_mf",
});
pub const u8g2_font_t0_18b_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_18b_mr",
});
pub const u8g2_font_t0_18b_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_18b_mn",
});
pub const u8g2_font_t0_18b_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_18b_me",
});
pub const u8g2_font_t0_22_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_22_tf",
});
pub const u8g2_font_t0_22_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_22_tr",
});
pub const u8g2_font_t0_22_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_22_tn",
});
pub const u8g2_font_t0_22_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_22_te",
});
pub const u8g2_font_t0_22_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_22_mf",
});
pub const u8g2_font_t0_22_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_22_mr",
});
pub const u8g2_font_t0_22_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_22_mn",
});
pub const u8g2_font_t0_22_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_22_me",
});
pub const u8g2_font_t0_22_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_22_t_symbol",
});
pub const u8g2_font_t0_22b_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_22b_tf",
});
pub const u8g2_font_t0_22b_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_22b_tr",
});
pub const u8g2_font_t0_22b_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_22b_tn",
});
pub const u8g2_font_t0_22b_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_22b_te",
});
pub const u8g2_font_t0_22b_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_22b_mf",
});
pub const u8g2_font_t0_22b_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_22b_mr",
});
pub const u8g2_font_t0_22b_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_22b_mn",
});
pub const u8g2_font_t0_22b_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_22b_me",
});
pub const u8g2_font_t0_30_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_30_tf",
});
pub const u8g2_font_t0_30_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_30_tr",
});
pub const u8g2_font_t0_30_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_30_tn",
});
pub const u8g2_font_t0_30_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_30_te",
});
pub const u8g2_font_t0_30_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_30_mf",
});
pub const u8g2_font_t0_30_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_30_mr",
});
pub const u8g2_font_t0_30_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_30_mn",
});
pub const u8g2_font_t0_30_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_30_me",
});
pub const u8g2_font_t0_30_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_30_t_symbol",
});
pub const u8g2_font_t0_30b_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_30b_tf",
});
pub const u8g2_font_t0_30b_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_30b_tr",
});
pub const u8g2_font_t0_30b_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_30b_tn",
});
pub const u8g2_font_t0_30b_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_30b_te",
});
pub const u8g2_font_t0_30b_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_30b_mf",
});
pub const u8g2_font_t0_30b_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_30b_mr",
});
pub const u8g2_font_t0_30b_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_30b_mn",
});
pub const u8g2_font_t0_30b_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_30b_me",
});
pub const u8g2_font_t0_40_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_40_tf",
});
pub const u8g2_font_t0_40_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_40_tr",
});
pub const u8g2_font_t0_40_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_40_tn",
});
pub const u8g2_font_t0_40_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_40_te",
});
pub const u8g2_font_t0_40_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_40_mf",
});
pub const u8g2_font_t0_40_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_40_mr",
});
pub const u8g2_font_t0_40_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_40_mn",
});
pub const u8g2_font_t0_40_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_40_me",
});
pub const u8g2_font_t0_40_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_40_t_symbol",
});
pub const u8g2_font_t0_40b_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_40b_tf",
});
pub const u8g2_font_t0_40b_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_40b_tr",
});
pub const u8g2_font_t0_40b_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_40b_tn",
});
pub const u8g2_font_t0_40b_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_40b_te",
});
pub const u8g2_font_t0_40b_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_40b_mf",
});
pub const u8g2_font_t0_40b_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_40b_mr",
});
pub const u8g2_font_t0_40b_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_40b_mn",
});
pub const u8g2_font_t0_40b_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_t0_40b_me",
});
pub const u8g2_font_open_iconic_all_1x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_all_1x_t",
});
pub const u8g2_font_open_iconic_app_1x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_app_1x_t",
});
pub const u8g2_font_open_iconic_arrow_1x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_arrow_1x_t",
});
pub const u8g2_font_open_iconic_check_1x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_check_1x_t",
});
pub const u8g2_font_open_iconic_email_1x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_email_1x_t",
});
pub const u8g2_font_open_iconic_embedded_1x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_embedded_1x_t",
});
pub const u8g2_font_open_iconic_gui_1x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_gui_1x_t",
});
pub const u8g2_font_open_iconic_human_1x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_human_1x_t",
});
pub const u8g2_font_open_iconic_mime_1x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_mime_1x_t",
});
pub const u8g2_font_open_iconic_other_1x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_other_1x_t",
});
pub const u8g2_font_open_iconic_play_1x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_play_1x_t",
});
pub const u8g2_font_open_iconic_text_1x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_text_1x_t",
});
pub const u8g2_font_open_iconic_thing_1x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_thing_1x_t",
});
pub const u8g2_font_open_iconic_weather_1x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_weather_1x_t",
});
pub const u8g2_font_open_iconic_www_1x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_www_1x_t",
});
pub const u8g2_font_open_iconic_all_2x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_all_2x_t",
});
pub const u8g2_font_open_iconic_app_2x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_app_2x_t",
});
pub const u8g2_font_open_iconic_arrow_2x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_arrow_2x_t",
});
pub const u8g2_font_open_iconic_check_2x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_check_2x_t",
});
pub const u8g2_font_open_iconic_email_2x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_email_2x_t",
});
pub const u8g2_font_open_iconic_embedded_2x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_embedded_2x_t",
});
pub const u8g2_font_open_iconic_gui_2x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_gui_2x_t",
});
pub const u8g2_font_open_iconic_human_2x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_human_2x_t",
});
pub const u8g2_font_open_iconic_mime_2x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_mime_2x_t",
});
pub const u8g2_font_open_iconic_other_2x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_other_2x_t",
});
pub const u8g2_font_open_iconic_play_2x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_play_2x_t",
});
pub const u8g2_font_open_iconic_text_2x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_text_2x_t",
});
pub const u8g2_font_open_iconic_thing_2x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_thing_2x_t",
});
pub const u8g2_font_open_iconic_weather_2x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_weather_2x_t",
});
pub const u8g2_font_open_iconic_www_2x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_www_2x_t",
});
pub const u8g2_font_open_iconic_all_4x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_all_4x_t",
});
pub const u8g2_font_open_iconic_app_4x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_app_4x_t",
});
pub const u8g2_font_open_iconic_arrow_4x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_arrow_4x_t",
});
pub const u8g2_font_open_iconic_check_4x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_check_4x_t",
});
pub const u8g2_font_open_iconic_email_4x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_email_4x_t",
});
pub const u8g2_font_open_iconic_embedded_4x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_embedded_4x_t",
});
pub const u8g2_font_open_iconic_gui_4x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_gui_4x_t",
});
pub const u8g2_font_open_iconic_human_4x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_human_4x_t",
});
pub const u8g2_font_open_iconic_mime_4x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_mime_4x_t",
});
pub const u8g2_font_open_iconic_other_4x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_other_4x_t",
});
pub const u8g2_font_open_iconic_play_4x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_play_4x_t",
});
pub const u8g2_font_open_iconic_text_4x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_text_4x_t",
});
pub const u8g2_font_open_iconic_thing_4x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_thing_4x_t",
});
pub const u8g2_font_open_iconic_weather_4x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_weather_4x_t",
});
pub const u8g2_font_open_iconic_www_4x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_www_4x_t",
});
pub const u8g2_font_open_iconic_all_6x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_all_6x_t",
});
pub const u8g2_font_open_iconic_app_6x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_app_6x_t",
});
pub const u8g2_font_open_iconic_arrow_6x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_arrow_6x_t",
});
pub const u8g2_font_open_iconic_check_6x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_check_6x_t",
});
pub const u8g2_font_open_iconic_email_6x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_email_6x_t",
});
pub const u8g2_font_open_iconic_embedded_6x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_embedded_6x_t",
});
pub const u8g2_font_open_iconic_gui_6x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_gui_6x_t",
});
pub const u8g2_font_open_iconic_human_6x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_human_6x_t",
});
pub const u8g2_font_open_iconic_mime_6x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_mime_6x_t",
});
pub const u8g2_font_open_iconic_other_6x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_other_6x_t",
});
pub const u8g2_font_open_iconic_play_6x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_play_6x_t",
});
pub const u8g2_font_open_iconic_text_6x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_text_6x_t",
});
pub const u8g2_font_open_iconic_thing_6x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_thing_6x_t",
});
pub const u8g2_font_open_iconic_weather_6x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_weather_6x_t",
});
pub const u8g2_font_open_iconic_www_6x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_www_6x_t",
});
pub const u8g2_font_open_iconic_all_8x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_all_8x_t",
});
pub const u8g2_font_open_iconic_app_8x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_app_8x_t",
});
pub const u8g2_font_open_iconic_arrow_8x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_arrow_8x_t",
});
pub const u8g2_font_open_iconic_check_8x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_check_8x_t",
});
pub const u8g2_font_open_iconic_email_8x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_email_8x_t",
});
pub const u8g2_font_open_iconic_embedded_8x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_embedded_8x_t",
});
pub const u8g2_font_open_iconic_gui_8x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_gui_8x_t",
});
pub const u8g2_font_open_iconic_human_8x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_human_8x_t",
});
pub const u8g2_font_open_iconic_mime_8x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_mime_8x_t",
});
pub const u8g2_font_open_iconic_other_8x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_other_8x_t",
});
pub const u8g2_font_open_iconic_play_8x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_play_8x_t",
});
pub const u8g2_font_open_iconic_text_8x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_text_8x_t",
});
pub const u8g2_font_open_iconic_thing_8x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_thing_8x_t",
});
pub const u8g2_font_open_iconic_weather_8x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_weather_8x_t",
});
pub const u8g2_font_open_iconic_www_8x_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_open_iconic_www_8x_t",
});
pub const u8g2_font_streamline_all_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_all_t",
});
pub const u8g2_font_streamline_building_real_estate_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_building_real_estate_t",
});
pub const u8g2_font_streamline_business_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_business_t",
});
pub const u8g2_font_streamline_coding_apps_websites_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_coding_apps_websites_t",
});
pub const u8g2_font_streamline_computers_devices_electronics_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_computers_devices_electronics_t",
});
pub const u8g2_font_streamline_content_files_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_content_files_t",
});
pub const u8g2_font_streamline_design_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_design_t",
});
pub const u8g2_font_streamline_ecology_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_ecology_t",
});
pub const u8g2_font_streamline_email_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_email_t",
});
pub const u8g2_font_streamline_entertainment_events_hobbies_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_entertainment_events_hobbies_t",
});
pub const u8g2_font_streamline_food_drink_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_food_drink_t",
});
pub const u8g2_font_streamline_hand_signs_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_hand_signs_t",
});
pub const u8g2_font_streamline_health_beauty_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_health_beauty_t",
});
pub const u8g2_font_streamline_interface_essential_action_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_action_t",
});
pub const u8g2_font_streamline_interface_essential_alert_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_alert_t",
});
pub const u8g2_font_streamline_interface_essential_audio_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_audio_t",
});
pub const u8g2_font_streamline_interface_essential_calendar_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_calendar_t",
});
pub const u8g2_font_streamline_interface_essential_chart_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_chart_t",
});
pub const u8g2_font_streamline_interface_essential_circle_triangle_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_circle_triangle_t",
});
pub const u8g2_font_streamline_interface_essential_cog_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_cog_t",
});
pub const u8g2_font_streamline_interface_essential_cursor_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_cursor_t",
});
pub const u8g2_font_streamline_interface_essential_dial_pad_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_dial_pad_t",
});
pub const u8g2_font_streamline_interface_essential_edit_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_edit_t",
});
pub const u8g2_font_streamline_interface_essential_expand_shrink_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_expand_shrink_t",
});
pub const u8g2_font_streamline_interface_essential_eye_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_eye_t",
});
pub const u8g2_font_streamline_interface_essential_file_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_file_t",
});
pub const u8g2_font_streamline_interface_essential_help_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_help_t",
});
pub const u8g2_font_streamline_interface_essential_hierarchy_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_hierarchy_t",
});
pub const u8g2_font_streamline_interface_essential_home_menu_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_home_menu_t",
});
pub const u8g2_font_streamline_interface_essential_id_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_id_t",
});
pub const u8g2_font_streamline_interface_essential_key_lock_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_key_lock_t",
});
pub const u8g2_font_streamline_interface_essential_link_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_link_t",
});
pub const u8g2_font_streamline_interface_essential_loading_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_loading_t",
});
pub const u8g2_font_streamline_interface_essential_login_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_login_t",
});
pub const u8g2_font_streamline_interface_essential_other_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_other_t",
});
pub const u8g2_font_streamline_interface_essential_paginate_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_paginate_t",
});
pub const u8g2_font_streamline_interface_essential_search_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_search_t",
});
pub const u8g2_font_streamline_interface_essential_setting_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_setting_t",
});
pub const u8g2_font_streamline_interface_essential_share_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_share_t",
});
pub const u8g2_font_streamline_interface_essential_text_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_text_t",
});
pub const u8g2_font_streamline_interface_essential_wifi_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_wifi_t",
});
pub const u8g2_font_streamline_interface_essential_zoom_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_interface_essential_zoom_t",
});
pub const u8g2_font_streamline_internet_network_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_internet_network_t",
});
pub const u8g2_font_streamline_logo_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_logo_t",
});
pub const u8g2_font_streamline_map_navigation_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_map_navigation_t",
});
pub const u8g2_font_streamline_money_payments_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_money_payments_t",
});
pub const u8g2_font_streamline_music_audio_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_music_audio_t",
});
pub const u8g2_font_streamline_pet_animals_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_pet_animals_t",
});
pub const u8g2_font_streamline_phone_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_phone_t",
});
pub const u8g2_font_streamline_photography_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_photography_t",
});
pub const u8g2_font_streamline_romance_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_romance_t",
});
pub const u8g2_font_streamline_school_science_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_school_science_t",
});
pub const u8g2_font_streamline_shopping_shipping_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_shopping_shipping_t",
});
pub const u8g2_font_streamline_social_rewards_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_social_rewards_t",
});
pub const u8g2_font_streamline_technology_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_technology_t",
});
pub const u8g2_font_streamline_transportation_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_transportation_t",
});
pub const u8g2_font_streamline_travel_wayfinding_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_travel_wayfinding_t",
});
pub const u8g2_font_streamline_users_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_users_t",
});
pub const u8g2_font_streamline_video_movies_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_video_movies_t",
});
pub const u8g2_font_streamline_weather_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_streamline_weather_t",
});
pub const u8g2_font_profont10_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont10_tf",
});
pub const u8g2_font_profont10_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont10_tr",
});
pub const u8g2_font_profont10_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont10_tn",
});
pub const u8g2_font_profont10_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont10_mf",
});
pub const u8g2_font_profont10_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont10_mr",
});
pub const u8g2_font_profont10_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont10_mn",
});
pub const u8g2_font_profont11_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont11_tf",
});
pub const u8g2_font_profont11_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont11_tr",
});
pub const u8g2_font_profont11_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont11_tn",
});
pub const u8g2_font_profont11_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont11_mf",
});
pub const u8g2_font_profont11_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont11_mr",
});
pub const u8g2_font_profont11_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont11_mn",
});
pub const u8g2_font_profont12_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont12_tf",
});
pub const u8g2_font_profont12_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont12_tr",
});
pub const u8g2_font_profont12_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont12_tn",
});
pub const u8g2_font_profont12_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont12_mf",
});
pub const u8g2_font_profont12_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont12_mr",
});
pub const u8g2_font_profont12_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont12_mn",
});
pub const u8g2_font_profont15_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont15_tf",
});
pub const u8g2_font_profont15_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont15_tr",
});
pub const u8g2_font_profont15_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont15_tn",
});
pub const u8g2_font_profont15_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont15_mf",
});
pub const u8g2_font_profont15_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont15_mr",
});
pub const u8g2_font_profont15_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont15_mn",
});
pub const u8g2_font_profont17_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont17_tf",
});
pub const u8g2_font_profont17_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont17_tr",
});
pub const u8g2_font_profont17_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont17_tn",
});
pub const u8g2_font_profont17_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont17_mf",
});
pub const u8g2_font_profont17_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont17_mr",
});
pub const u8g2_font_profont17_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont17_mn",
});
pub const u8g2_font_profont22_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont22_tf",
});
pub const u8g2_font_profont22_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont22_tr",
});
pub const u8g2_font_profont22_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont22_tn",
});
pub const u8g2_font_profont22_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont22_mf",
});
pub const u8g2_font_profont22_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont22_mr",
});
pub const u8g2_font_profont22_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont22_mn",
});
pub const u8g2_font_profont29_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont29_tf",
});
pub const u8g2_font_profont29_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont29_tr",
});
pub const u8g2_font_profont29_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont29_tn",
});
pub const u8g2_font_profont29_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont29_mf",
});
pub const u8g2_font_profont29_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont29_mr",
});
pub const u8g2_font_profont29_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_profont29_mn",
});
pub const u8g2_font_samim_10_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_samim_10_t_all",
});
pub const u8g2_font_samim_12_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_samim_12_t_all",
});
pub const u8g2_font_samim_14_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_samim_14_t_all",
});
pub const u8g2_font_samim_16_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_samim_16_t_all",
});
pub const u8g2_font_samim_fd_10_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_samim_fd_10_t_all",
});
pub const u8g2_font_samim_fd_12_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_samim_fd_12_t_all",
});
pub const u8g2_font_samim_fd_14_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_samim_fd_14_t_all",
});
pub const u8g2_font_samim_fd_16_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_samim_fd_16_t_all",
});
pub const u8g2_font_ganj_nameh_sans10_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ganj_nameh_sans10_t_all",
});
pub const u8g2_font_ganj_nameh_sans12_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ganj_nameh_sans12_t_all",
});
pub const u8g2_font_ganj_nameh_sans14_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ganj_nameh_sans14_t_all",
});
pub const u8g2_font_ganj_nameh_sans16_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ganj_nameh_sans16_t_all",
});
pub const u8g2_font_iranian_sans_8_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_iranian_sans_8_t_all",
});
pub const u8g2_font_iranian_sans_10_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_iranian_sans_10_t_all",
});
pub const u8g2_font_iranian_sans_12_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_iranian_sans_12_t_all",
});
pub const u8g2_font_iranian_sans_14_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_iranian_sans_14_t_all",
});
pub const u8g2_font_iranian_sans_16_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_iranian_sans_16_t_all",
});
pub const u8g2_font_mozart_nbp_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mozart_nbp_tf",
});
pub const u8g2_font_mozart_nbp_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mozart_nbp_tr",
});
pub const u8g2_font_mozart_nbp_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mozart_nbp_tn",
});
pub const u8g2_font_mozart_nbp_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mozart_nbp_t_all",
});
pub const u8g2_font_mozart_nbp_h_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mozart_nbp_h_all",
});
pub const u8g2_font_glasstown_nbp_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_glasstown_nbp_tf",
});
pub const u8g2_font_glasstown_nbp_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_glasstown_nbp_tr",
});
pub const u8g2_font_glasstown_nbp_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_glasstown_nbp_tn",
});
pub const u8g2_font_glasstown_nbp_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_glasstown_nbp_t_all",
});
pub const u8g2_font_shylock_nbp_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_shylock_nbp_tf",
});
pub const u8g2_font_shylock_nbp_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_shylock_nbp_tr",
});
pub const u8g2_font_shylock_nbp_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_shylock_nbp_tn",
});
pub const u8g2_font_shylock_nbp_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_shylock_nbp_t_all",
});
pub const u8g2_font_roentgen_nbp_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_roentgen_nbp_tf",
});
pub const u8g2_font_roentgen_nbp_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_roentgen_nbp_tr",
});
pub const u8g2_font_roentgen_nbp_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_roentgen_nbp_tn",
});
pub const u8g2_font_roentgen_nbp_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_roentgen_nbp_t_all",
});
pub const u8g2_font_roentgen_nbp_h_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_roentgen_nbp_h_all",
});
pub const u8g2_font_calibration_gothic_nbp_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_calibration_gothic_nbp_tf",
});
pub const u8g2_font_calibration_gothic_nbp_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_calibration_gothic_nbp_tr",
});
pub const u8g2_font_calibration_gothic_nbp_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_calibration_gothic_nbp_tn",
});
pub const u8g2_font_calibration_gothic_nbp_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_calibration_gothic_nbp_t_all",
});
pub const u8g2_font_smart_patrol_nbp_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_smart_patrol_nbp_tf",
});
pub const u8g2_font_smart_patrol_nbp_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_smart_patrol_nbp_tr",
});
pub const u8g2_font_smart_patrol_nbp_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_smart_patrol_nbp_tn",
});
pub const u8g2_font_prospero_bold_nbp_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_prospero_bold_nbp_tf",
});
pub const u8g2_font_prospero_bold_nbp_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_prospero_bold_nbp_tr",
});
pub const u8g2_font_prospero_bold_nbp_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_prospero_bold_nbp_tn",
});
pub const u8g2_font_prospero_nbp_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_prospero_nbp_tf",
});
pub const u8g2_font_prospero_nbp_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_prospero_nbp_tr",
});
pub const u8g2_font_prospero_nbp_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_prospero_nbp_tn",
});
pub const u8g2_font_balthasar_regular_nbp_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_balthasar_regular_nbp_tf",
});
pub const u8g2_font_balthasar_regular_nbp_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_balthasar_regular_nbp_tr",
});
pub const u8g2_font_balthasar_regular_nbp_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_balthasar_regular_nbp_tn",
});
pub const u8g2_font_balthasar_titling_nbp_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_balthasar_titling_nbp_tf",
});
pub const u8g2_font_balthasar_titling_nbp_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_balthasar_titling_nbp_tr",
});
pub const u8g2_font_balthasar_titling_nbp_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_balthasar_titling_nbp_tn",
});
pub const u8g2_font_synchronizer_nbp_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_synchronizer_nbp_tf",
});
pub const u8g2_font_synchronizer_nbp_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_synchronizer_nbp_tr",
});
pub const u8g2_font_synchronizer_nbp_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_synchronizer_nbp_tn",
});
pub const u8g2_font_mercutio_basic_nbp_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mercutio_basic_nbp_tf",
});
pub const u8g2_font_mercutio_basic_nbp_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mercutio_basic_nbp_tr",
});
pub const u8g2_font_mercutio_basic_nbp_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mercutio_basic_nbp_tn",
});
pub const u8g2_font_mercutio_basic_nbp_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mercutio_basic_nbp_t_all",
});
pub const u8g2_font_mercutio_sc_nbp_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mercutio_sc_nbp_tf",
});
pub const u8g2_font_mercutio_sc_nbp_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mercutio_sc_nbp_tr",
});
pub const u8g2_font_mercutio_sc_nbp_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mercutio_sc_nbp_tn",
});
pub const u8g2_font_mercutio_sc_nbp_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mercutio_sc_nbp_t_all",
});
pub const u8g2_font_miranda_nbp_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_miranda_nbp_tf",
});
pub const u8g2_font_miranda_nbp_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_miranda_nbp_tr",
});
pub const u8g2_font_miranda_nbp_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_miranda_nbp_tn",
});
pub const u8g2_font_nine_by_five_nbp_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_nine_by_five_nbp_tf",
});
pub const u8g2_font_nine_by_five_nbp_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_nine_by_five_nbp_tr",
});
pub const u8g2_font_nine_by_five_nbp_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_nine_by_five_nbp_tn",
});
pub const u8g2_font_nine_by_five_nbp_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_nine_by_five_nbp_t_all",
});
pub const u8g2_font_rosencrantz_nbp_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_rosencrantz_nbp_tf",
});
pub const u8g2_font_rosencrantz_nbp_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_rosencrantz_nbp_tr",
});
pub const u8g2_font_rosencrantz_nbp_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_rosencrantz_nbp_tn",
});
pub const u8g2_font_rosencrantz_nbp_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_rosencrantz_nbp_t_all",
});
pub const u8g2_font_guildenstern_nbp_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_guildenstern_nbp_tf",
});
pub const u8g2_font_guildenstern_nbp_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_guildenstern_nbp_tr",
});
pub const u8g2_font_guildenstern_nbp_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_guildenstern_nbp_tn",
});
pub const u8g2_font_guildenstern_nbp_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_guildenstern_nbp_t_all",
});
pub const u8g2_font_astragal_nbp_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_astragal_nbp_tf",
});
pub const u8g2_font_astragal_nbp_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_astragal_nbp_tr",
});
pub const u8g2_font_astragal_nbp_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_astragal_nbp_tn",
});
pub const u8g2_font_habsburgchancery_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_habsburgchancery_tf",
});
pub const u8g2_font_habsburgchancery_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_habsburgchancery_tr",
});
pub const u8g2_font_habsburgchancery_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_habsburgchancery_tn",
});
pub const u8g2_font_habsburgchancery_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_habsburgchancery_t_all",
});
pub const u8g2_font_missingplanet_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_missingplanet_tf",
});
pub const u8g2_font_missingplanet_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_missingplanet_tr",
});
pub const u8g2_font_missingplanet_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_missingplanet_tn",
});
pub const u8g2_font_missingplanet_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_missingplanet_t_all",
});
pub const u8g2_font_ordinarybasis_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ordinarybasis_tf",
});
pub const u8g2_font_ordinarybasis_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ordinarybasis_tr",
});
pub const u8g2_font_ordinarybasis_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ordinarybasis_tn",
});
pub const u8g2_font_ordinarybasis_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ordinarybasis_t_all",
});
pub const u8g2_font_pixelmordred_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pixelmordred_tf",
});
pub const u8g2_font_pixelmordred_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pixelmordred_tr",
});
pub const u8g2_font_pixelmordred_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pixelmordred_tn",
});
pub const u8g2_font_pixelmordred_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pixelmordred_t_all",
});
pub const u8g2_font_secretaryhand_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_secretaryhand_tf",
});
pub const u8g2_font_secretaryhand_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_secretaryhand_tr",
});
pub const u8g2_font_secretaryhand_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_secretaryhand_tn",
});
pub const u8g2_font_secretaryhand_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_secretaryhand_t_all",
});
pub const u8g2_font_garbagecan_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_garbagecan_tf",
});
pub const u8g2_font_garbagecan_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_garbagecan_tr",
});
pub const u8g2_font_beanstalk_mel_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_beanstalk_mel_tr",
});
pub const u8g2_font_beanstalk_mel_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_beanstalk_mel_tn",
});
pub const u8g2_font_cube_mel_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cube_mel_tr",
});
pub const u8g2_font_cube_mel_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cube_mel_tn",
});
pub const u8g2_font_mademoiselle_mel_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mademoiselle_mel_tr",
});
pub const u8g2_font_mademoiselle_mel_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mademoiselle_mel_tn",
});
pub const u8g2_font_pieceofcake_mel_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pieceofcake_mel_tr",
});
pub const u8g2_font_pieceofcake_mel_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pieceofcake_mel_tn",
});
pub const u8g2_font_press_mel_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_press_mel_tr",
});
pub const u8g2_font_press_mel_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_press_mel_tn",
});
pub const u8g2_font_repress_mel_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_repress_mel_tr",
});
pub const u8g2_font_repress_mel_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_repress_mel_tn",
});
pub const u8g2_font_sticker_mel_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_sticker_mel_tr",
});
pub const u8g2_font_sticker_mel_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_sticker_mel_tn",
});
pub const u8g2_font_celibatemonk_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_celibatemonk_tr",
});
pub const u8g2_font_disrespectfulteenager_tu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_disrespectfulteenager_tu",
});
pub const u8g2_font_michaelmouse_tu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_michaelmouse_tu",
});
pub const u8g2_font_sandyforest_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_sandyforest_tr",
});
pub const u8g2_font_sandyforest_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_sandyforest_tn",
});
pub const u8g2_font_sandyforest_tu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_sandyforest_tu",
});
pub const u8g2_font_cupcakemetoyourleader_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cupcakemetoyourleader_tr",
});
pub const u8g2_font_cupcakemetoyourleader_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cupcakemetoyourleader_tn",
});
pub const u8g2_font_cupcakemetoyourleader_tu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cupcakemetoyourleader_tu",
});
pub const u8g2_font_oldwizard_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_oldwizard_tf",
});
pub const u8g2_font_oldwizard_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_oldwizard_tr",
});
pub const u8g2_font_oldwizard_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_oldwizard_tn",
});
pub const u8g2_font_oldwizard_tu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_oldwizard_tu",
});
pub const u8g2_font_squirrel_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_squirrel_tr",
});
pub const u8g2_font_squirrel_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_squirrel_tn",
});
pub const u8g2_font_squirrel_tu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_squirrel_tu",
});
pub const u8g2_font_diodesemimono_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_diodesemimono_tr",
});
pub const u8g2_font_questgiver_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_questgiver_tr",
});
pub const u8g2_font_seraphimb1_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_seraphimb1_tr",
});
pub const u8g2_font_resoledbold_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_resoledbold_tr",
});
pub const u8g2_font_resoledmedium_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_resoledmedium_tr",
});
pub const u8g2_font_jinxedwizards_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_jinxedwizards_tr",
});
pub const u8g2_font_lastpriestess_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lastpriestess_tr",
});
pub const u8g2_font_lastpriestess_tu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lastpriestess_tu",
});
pub const u8g2_font_bitcasual_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_bitcasual_tf",
});
pub const u8g2_font_bitcasual_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_bitcasual_tr",
});
pub const u8g2_font_bitcasual_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_bitcasual_tn",
});
pub const u8g2_font_bitcasual_tu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_bitcasual_tu",
});
pub const u8g2_font_bitcasual_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_bitcasual_t_all",
});
pub const u8g2_font_koleeko_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_koleeko_tf",
});
pub const u8g2_font_koleeko_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_koleeko_tr",
});
pub const u8g2_font_koleeko_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_koleeko_tn",
});
pub const u8g2_font_koleeko_tu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_koleeko_tu",
});
pub const u8g2_font_tenfatguys_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tenfatguys_tf",
});
pub const u8g2_font_tenfatguys_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tenfatguys_tr",
});
pub const u8g2_font_tenfatguys_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tenfatguys_tn",
});
pub const u8g2_font_tenfatguys_tu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tenfatguys_tu",
});
pub const u8g2_font_tenfatguys_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tenfatguys_t_all",
});
pub const u8g2_font_tenstamps_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tenstamps_mf",
});
pub const u8g2_font_tenstamps_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tenstamps_mr",
});
pub const u8g2_font_tenstamps_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tenstamps_mn",
});
pub const u8g2_font_tenstamps_mu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tenstamps_mu",
});
pub const u8g2_font_tenthinguys_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tenthinguys_tf",
});
pub const u8g2_font_tenthinguys_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tenthinguys_tr",
});
pub const u8g2_font_tenthinguys_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tenthinguys_tn",
});
pub const u8g2_font_tenthinguys_tu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tenthinguys_tu",
});
pub const u8g2_font_tenthinguys_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tenthinguys_t_all",
});
pub const u8g2_font_tenthinnerguys_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tenthinnerguys_tf",
});
pub const u8g2_font_tenthinnerguys_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tenthinnerguys_tr",
});
pub const u8g2_font_tenthinnerguys_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tenthinnerguys_tn",
});
pub const u8g2_font_tenthinnerguys_tu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tenthinnerguys_tu",
});
pub const u8g2_font_tenthinnerguys_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tenthinnerguys_t_all",
});
pub const u8g2_font_twelvedings_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_twelvedings_t_all",
});
pub const u8g2_font_frigidaire_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_frigidaire_mr",
});
pub const u8g2_font_lord_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lord_mr",
});
pub const u8g2_font_abel_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_abel_mr",
});
pub const u8g2_font_fewture_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fewture_tf",
});
pub const u8g2_font_fewture_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fewture_tr",
});
pub const u8g2_font_fewture_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fewture_tn",
});
pub const u8g2_font_halftone_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_halftone_tf",
});
pub const u8g2_font_halftone_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_halftone_tr",
});
pub const u8g2_font_halftone_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_halftone_tn",
});
pub const u8g2_font_nerhoe_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_nerhoe_tf",
});
pub const u8g2_font_nerhoe_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_nerhoe_tr",
});
pub const u8g2_font_nerhoe_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_nerhoe_tn",
});
pub const u8g2_font_oskool_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_oskool_tf",
});
pub const u8g2_font_oskool_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_oskool_tr",
});
pub const u8g2_font_oskool_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_oskool_tn",
});
pub const u8g2_font_tinytim_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tinytim_tf",
});
pub const u8g2_font_tinytim_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tinytim_tr",
});
pub const u8g2_font_tinytim_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tinytim_tn",
});
pub const u8g2_font_tooseornament_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tooseornament_tf",
});
pub const u8g2_font_tooseornament_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tooseornament_tr",
});
pub const u8g2_font_tooseornament_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tooseornament_tn",
});
pub const u8g2_font_bauhaus2015_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_bauhaus2015_tr",
});
pub const u8g2_font_bauhaus2015_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_bauhaus2015_tn",
});
pub const u8g2_font_finderskeepers_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_finderskeepers_tf",
});
pub const u8g2_font_finderskeepers_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_finderskeepers_tr",
});
pub const u8g2_font_finderskeepers_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_finderskeepers_tn",
});
pub const u8g2_font_sirclivethebold_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_sirclivethebold_tr",
});
pub const u8g2_font_sirclivethebold_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_sirclivethebold_tn",
});
pub const u8g2_font_sirclive_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_sirclive_tr",
});
pub const u8g2_font_sirclive_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_sirclive_tn",
});
pub const u8g2_font_adventurer_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_adventurer_tf",
});
pub const u8g2_font_adventurer_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_adventurer_tr",
});
pub const u8g2_font_adventurer_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_adventurer_t_all",
});
pub const u8g2_font_bracketedbabies_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_bracketedbabies_tr",
});
pub const u8g2_font_frikativ_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_frikativ_tf",
});
pub const u8g2_font_frikativ_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_frikativ_tr",
});
pub const u8g2_font_frikativ_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_frikativ_t_all",
});
pub const u8g2_font_fancypixels_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fancypixels_tf",
});
pub const u8g2_font_fancypixels_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fancypixels_tr",
});
pub const u8g2_font_heavybottom_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_heavybottom_tr",
});
pub const u8g2_font_iconquadpix_m_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_iconquadpix_m_all",
});
pub const u8g2_font_tallpix_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tallpix_tr",
});
pub const u8g2_font_botmaker_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_botmaker_te",
});
pub const u8g2_font_efraneextracondensed_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_efraneextracondensed_te",
});
pub const u8g2_font_minimal3x3_tu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_minimal3x3_tu",
});
pub const u8g2_font_3x3basic_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_3x3basic_tr",
});
pub const u8g2_font_tiny_gk_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tiny_gk_tr",
});
pub const u8g2_font_threepix_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_threepix_tr",
});
pub const u8g2_font_eventhrees_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_eventhrees_tr",
});
pub const u8g2_font_fourmat_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fourmat_tf",
});
pub const u8g2_font_fourmat_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fourmat_tr",
});
pub const u8g2_font_fourmat_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fourmat_te",
});
pub const u8g2_font_tiny_simon_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tiny_simon_tr",
});
pub const u8g2_font_tiny_simon_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tiny_simon_mr",
});
pub const u8g2_font_smolfont_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_smolfont_tf",
});
pub const u8g2_font_smolfont_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_smolfont_tr",
});
pub const u8g2_font_smolfont_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_smolfont_te",
});
pub const u8g2_font_tinyunicode_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tinyunicode_tf",
});
pub const u8g2_font_tinyunicode_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tinyunicode_tr",
});
pub const u8g2_font_tinyunicode_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tinyunicode_te",
});
pub const u8g2_font_micropixel_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_micropixel_tf",
});
pub const u8g2_font_micropixel_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_micropixel_tr",
});
pub const u8g2_font_micropixel_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_micropixel_te",
});
pub const u8g2_font_tinypixie2_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tinypixie2_tr",
});
pub const u8g2_font_standardized3x5_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_standardized3x5_tr",
});
pub const u8g2_font_fivepx_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fivepx_tr",
});
pub const u8g2_font_3x5im_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_3x5im_tr",
});
pub const u8g2_font_3x5im_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_3x5im_te",
});
pub const u8g2_font_3x5im_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_3x5im_mr",
});
pub const u8g2_font_wedge_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wedge_tr",
});
pub const u8g2_font_kibibyte_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_kibibyte_tr",
});
pub const u8g2_font_kibibyte_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_kibibyte_te",
});
pub const u8g2_font_tinyface_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tinyface_tr",
});
pub const u8g2_font_tinyface_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tinyface_te",
});
pub const u8g2_font_smallsimple_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_smallsimple_tr",
});
pub const u8g2_font_smallsimple_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_smallsimple_te",
});
pub const u8g2_font_simple1_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_simple1_tf",
});
pub const u8g2_font_simple1_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_simple1_tr",
});
pub const u8g2_font_simple1_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_simple1_te",
});
pub const u8g2_font_likeminecraft_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_likeminecraft_te",
});
pub const u8g2_font_medsans_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_medsans_tr",
});
pub const u8g2_font_heisans_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_heisans_tr",
});
pub const u8g2_font_originalsans_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_originalsans_tr",
});
pub const u8g2_font_minicute_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_minicute_tr",
});
pub const u8g2_font_minicute_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_minicute_te",
});
pub const u8g2_font_scrum_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_scrum_tf",
});
pub const u8g2_font_scrum_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_scrum_tr",
});
pub const u8g2_font_scrum_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_scrum_te",
});
pub const u8g2_font_stylishcharm_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_stylishcharm_tr",
});
pub const u8g2_font_stylishcharm_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_stylishcharm_te",
});
pub const u8g2_font_sisterserif_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_sisterserif_tr",
});
pub const u8g2_font_princess_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_princess_tr",
});
pub const u8g2_font_princess_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_princess_te",
});
pub const u8g2_font_dystopia_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_dystopia_tr",
});
pub const u8g2_font_dystopia_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_dystopia_te",
});
pub const u8g2_font_lastapprenticethin_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lastapprenticethin_tr",
});
pub const u8g2_font_lastapprenticethin_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lastapprenticethin_te",
});
pub const u8g2_font_lastapprenticebold_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lastapprenticebold_tr",
});
pub const u8g2_font_lastapprenticebold_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lastapprenticebold_te",
});
pub const u8g2_font_bpixel_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_bpixel_tr",
});
pub const u8g2_font_bpixel_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_bpixel_te",
});
pub const u8g2_font_bpixeldouble_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_bpixeldouble_tr",
});
pub const u8g2_font_mildras_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mildras_tr",
});
pub const u8g2_font_mildras_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_mildras_te",
});
pub const u8g2_font_minuteconsole_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_minuteconsole_mr",
});
pub const u8g2_font_minuteconsole_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_minuteconsole_tr",
});
pub const u8g2_font_busdisplay11x5_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_busdisplay11x5_tr",
});
pub const u8g2_font_busdisplay11x5_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_busdisplay11x5_te",
});
pub const u8g2_font_busdisplay8x5_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_busdisplay8x5_tr",
});
pub const u8g2_font_sticker100complete_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_sticker100complete_tr",
});
pub const u8g2_font_sticker100complete_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_sticker100complete_te",
});
pub const u8g2_font_doomalpha04_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_doomalpha04_tr",
});
pub const u8g2_font_doomalpha04_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_doomalpha04_te",
});
pub const u8g2_font_greenbloodserif2_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_greenbloodserif2_tr",
});
pub const u8g2_font_eckpixel_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_eckpixel_tr",
});
pub const u8g2_font_elispe_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_elispe_tr",
});
pub const u8g2_font_neuecraft_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_neuecraft_tr",
});
pub const u8g2_font_neuecraft_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_neuecraft_te",
});
pub const u8g2_font_8bitclassic_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_8bitclassic_tf",
});
pub const u8g2_font_8bitclassic_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_8bitclassic_tr",
});
pub const u8g2_font_8bitclassic_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_8bitclassic_te",
});
pub const u8g2_font_littlemissloudonbold_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_littlemissloudonbold_tr",
});
pub const u8g2_font_littlemissloudonbold_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_littlemissloudonbold_te",
});
pub const u8g2_font_commodore64_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_commodore64_tr",
});
pub const u8g2_font_new3x9pixelfont_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_new3x9pixelfont_tf",
});
pub const u8g2_font_new3x9pixelfont_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_new3x9pixelfont_tr",
});
pub const u8g2_font_new3x9pixelfont_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_new3x9pixelfont_te",
});
pub const u8g2_font_sonicmania_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_sonicmania_tr",
});
pub const u8g2_font_sonicmania_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_sonicmania_te",
});
pub const u8g2_font_bytesize_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_bytesize_tf",
});
pub const u8g2_font_bytesize_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_bytesize_tr",
});
pub const u8g2_font_bytesize_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_bytesize_te",
});
pub const u8g2_font_pixzillav1_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pixzillav1_tf",
});
pub const u8g2_font_pixzillav1_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pixzillav1_tr",
});
pub const u8g2_font_pixzillav1_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pixzillav1_te",
});
pub const u8g2_font_ciircle13_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ciircle13_tr",
});
pub const u8g2_font_pxclassic_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxclassic_tf",
});
pub const u8g2_font_pxclassic_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxclassic_tr",
});
pub const u8g2_font_pxclassic_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxclassic_te",
});
pub const u8g2_font_moosenooks_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_moosenooks_tr",
});
pub const u8g2_font_tallpixelextended_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tallpixelextended_tf",
});
pub const u8g2_font_tallpixelextended_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tallpixelextended_tr",
});
pub const u8g2_font_tallpixelextended_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_tallpixelextended_te",
});
pub const u8g2_font_BBSesque_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_BBSesque_tf",
});
pub const u8g2_font_BBSesque_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_BBSesque_tr",
});
pub const u8g2_font_BBSesque_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_BBSesque_te",
});
pub const u8g2_font_Born2bSportySlab_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_Born2bSportySlab_tf",
});
pub const u8g2_font_Born2bSportySlab_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_Born2bSportySlab_tr",
});
pub const u8g2_font_Born2bSportySlab_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_Born2bSportySlab_te",
});
pub const u8g2_font_Born2bSportySlab_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_Born2bSportySlab_t_all",
});
pub const u8g2_font_Born2bSportyV2_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_Born2bSportyV2_tf",
});
pub const u8g2_font_Born2bSportyV2_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_Born2bSportyV2_tr",
});
pub const u8g2_font_Born2bSportyV2_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_Born2bSportyV2_te",
});
pub const u8g2_font_CursivePixel_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_CursivePixel_tr",
});
pub const u8g2_font_Engrish_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_Engrish_tf",
});
pub const u8g2_font_Engrish_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_Engrish_tr",
});
pub const u8g2_font_ImpactBits_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ImpactBits_tr",
});
pub const u8g2_font_IPAandRUSLCD_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_IPAandRUSLCD_tf",
});
pub const u8g2_font_IPAandRUSLCD_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_IPAandRUSLCD_tr",
});
pub const u8g2_font_IPAandRUSLCD_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_IPAandRUSLCD_te",
});
pub const u8g2_font_PixelTheatre_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_PixelTheatre_tr",
});
pub const u8g2_font_PixelTheatre_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_PixelTheatre_te",
});
pub const u8g2_font_HelvetiPixel_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_HelvetiPixel_tr",
});
pub const u8g2_font_TimesNewPixel_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_TimesNewPixel_tr",
});
pub const u8g2_font_BitTypeWriter_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_BitTypeWriter_tr",
});
pub const u8g2_font_BitTypeWriter_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_BitTypeWriter_te",
});
pub const u8g2_font_Georgia7px_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_Georgia7px_tf",
});
pub const u8g2_font_Georgia7px_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_Georgia7px_tr",
});
pub const u8g2_font_Georgia7px_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_Georgia7px_te",
});
pub const u8g2_font_Wizzard_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_Wizzard_tr",
});
pub const u8g2_font_HelvetiPixelOutline_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_HelvetiPixelOutline_tr",
});
pub const u8g2_font_HelvetiPixelOutline_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_HelvetiPixelOutline_te",
});
pub const u8g2_font_Untitled16PixelSansSerifBitmap_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_Untitled16PixelSansSerifBitmap_tr",
});
pub const u8g2_font_UnnamedDOSFontIV_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_UnnamedDOSFontIV_tr",
});
pub const u8g2_font_Terminal_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_Terminal_tr",
});
pub const u8g2_font_Terminal_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_Terminal_te",
});
pub const u8g2_font_NokiaLargeBold_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_NokiaLargeBold_tf",
});
pub const u8g2_font_NokiaLargeBold_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_NokiaLargeBold_tr",
});
pub const u8g2_font_NokiaLargeBold_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_NokiaLargeBold_te",
});
pub const u8g2_font_NokiaSmallBold_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_NokiaSmallBold_tf",
});
pub const u8g2_font_NokiaSmallBold_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_NokiaSmallBold_tr",
});
pub const u8g2_font_NokiaSmallBold_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_NokiaSmallBold_te",
});
pub const u8g2_font_NokiaSmallPlain_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_NokiaSmallPlain_tf",
});
pub const u8g2_font_NokiaSmallPlain_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_NokiaSmallPlain_tr",
});
pub const u8g2_font_NokiaSmallPlain_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_NokiaSmallPlain_te",
});
pub const u8g2_font_12x6LED_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_12x6LED_tf",
});
pub const u8g2_font_12x6LED_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_12x6LED_tr",
});
pub const u8g2_font_12x6LED_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_12x6LED_mn",
});
pub const u8g2_font_9x6LED_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x6LED_tf",
});
pub const u8g2_font_9x6LED_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x6LED_tr",
});
pub const u8g2_font_9x6LED_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_9x6LED_mn",
});
pub const u8g2_font_calblk36_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_calblk36_tr",
});
pub const u8g2_font_callite24_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_callite24_tr",
});
pub const u8g2_font_spleen5x8_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen5x8_mf",
});
pub const u8g2_font_spleen5x8_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen5x8_mr",
});
pub const u8g2_font_spleen5x8_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen5x8_mn",
});
pub const u8g2_font_spleen5x8_mu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen5x8_mu",
});
pub const u8g2_font_spleen5x8_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen5x8_me",
});
pub const u8g2_font_spleen6x12_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen6x12_mf",
});
pub const u8g2_font_spleen6x12_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen6x12_mr",
});
pub const u8g2_font_spleen6x12_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen6x12_mn",
});
pub const u8g2_font_spleen6x12_mu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen6x12_mu",
});
pub const u8g2_font_spleen6x12_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen6x12_me",
});
pub const u8g2_font_spleen8x16_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen8x16_mf",
});
pub const u8g2_font_spleen8x16_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen8x16_mr",
});
pub const u8g2_font_spleen8x16_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen8x16_mn",
});
pub const u8g2_font_spleen8x16_mu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen8x16_mu",
});
pub const u8g2_font_spleen8x16_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen8x16_me",
});
pub const u8g2_font_spleen12x24_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen12x24_mf",
});
pub const u8g2_font_spleen12x24_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen12x24_mr",
});
pub const u8g2_font_spleen12x24_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen12x24_mn",
});
pub const u8g2_font_spleen12x24_mu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen12x24_mu",
});
pub const u8g2_font_spleen12x24_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen12x24_me",
});
pub const u8g2_font_spleen16x32_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen16x32_mf",
});
pub const u8g2_font_spleen16x32_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen16x32_mr",
});
pub const u8g2_font_spleen16x32_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen16x32_mn",
});
pub const u8g2_font_spleen16x32_mu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen16x32_mu",
});
pub const u8g2_font_spleen16x32_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen16x32_me",
});
pub const u8g2_font_spleen32x64_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen32x64_mf",
});
pub const u8g2_font_spleen32x64_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen32x64_mr",
});
pub const u8g2_font_spleen32x64_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen32x64_mn",
});
pub const u8g2_font_spleen32x64_mu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen32x64_mu",
});
pub const u8g2_font_spleen32x64_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_spleen32x64_me",
});
pub const u8g2_font_nokiafc22_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_nokiafc22_tf",
});
pub const u8g2_font_nokiafc22_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_nokiafc22_tr",
});
pub const u8g2_font_nokiafc22_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_nokiafc22_tn",
});
pub const u8g2_font_nokiafc22_tu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_nokiafc22_tu",
});
pub const u8g2_font_VCR_OSD_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_VCR_OSD_tf",
});
pub const u8g2_font_VCR_OSD_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_VCR_OSD_tr",
});
pub const u8g2_font_VCR_OSD_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_VCR_OSD_tn",
});
pub const u8g2_font_VCR_OSD_tu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_VCR_OSD_tu",
});
pub const u8g2_font_VCR_OSD_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_VCR_OSD_mf",
});
pub const u8g2_font_VCR_OSD_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_VCR_OSD_mr",
});
pub const u8g2_font_VCR_OSD_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_VCR_OSD_mn",
});
pub const u8g2_font_VCR_OSD_mu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_VCR_OSD_mu",
});
pub const u8g2_font_Pixellari_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_Pixellari_tf",
});
pub const u8g2_font_Pixellari_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_Pixellari_tr",
});
pub const u8g2_font_Pixellari_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_Pixellari_tn",
});
pub const u8g2_font_Pixellari_tu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_Pixellari_tu",
});
pub const u8g2_font_Pixellari_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_Pixellari_te",
});
pub const u8g2_font_pixelpoiiz_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pixelpoiiz_tr",
});
pub const u8g2_font_DigitalDiscoThin_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_DigitalDiscoThin_tf",
});
pub const u8g2_font_DigitalDiscoThin_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_DigitalDiscoThin_tr",
});
pub const u8g2_font_DigitalDiscoThin_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_DigitalDiscoThin_tn",
});
pub const u8g2_font_DigitalDiscoThin_tu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_DigitalDiscoThin_tu",
});
pub const u8g2_font_DigitalDiscoThin_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_DigitalDiscoThin_te",
});
pub const u8g2_font_DigitalDisco_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_DigitalDisco_tf",
});
pub const u8g2_font_DigitalDisco_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_DigitalDisco_tr",
});
pub const u8g2_font_DigitalDisco_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_DigitalDisco_tn",
});
pub const u8g2_font_DigitalDisco_tu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_DigitalDisco_tu",
});
pub const u8g2_font_DigitalDisco_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_DigitalDisco_te",
});
pub const u8g2_font_pearfont_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pearfont_tr",
});
pub const u8g2_font_etl14thai_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_etl14thai_t",
});
pub const u8g2_font_etl16thai_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_etl16thai_t",
});
pub const u8g2_font_etl24thai_t: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_etl24thai_t",
});
pub const u8g2_font_crox1cb_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox1cb_tf",
});
pub const u8g2_font_crox1cb_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox1cb_tr",
});
pub const u8g2_font_crox1cb_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox1cb_tn",
});
pub const u8g2_font_crox1cb_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox1cb_mf",
});
pub const u8g2_font_crox1cb_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox1cb_mr",
});
pub const u8g2_font_crox1cb_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox1cb_mn",
});
pub const u8g2_font_crox1c_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox1c_tf",
});
pub const u8g2_font_crox1c_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox1c_tr",
});
pub const u8g2_font_crox1c_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox1c_tn",
});
pub const u8g2_font_crox1c_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox1c_mf",
});
pub const u8g2_font_crox1c_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox1c_mr",
});
pub const u8g2_font_crox1c_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox1c_mn",
});
pub const u8g2_font_crox1hb_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox1hb_tf",
});
pub const u8g2_font_crox1hb_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox1hb_tr",
});
pub const u8g2_font_crox1hb_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox1hb_tn",
});
pub const u8g2_font_crox1h_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox1h_tf",
});
pub const u8g2_font_crox1h_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox1h_tr",
});
pub const u8g2_font_crox1h_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox1h_tn",
});
pub const u8g2_font_crox1tb_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox1tb_tf",
});
pub const u8g2_font_crox1tb_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox1tb_tr",
});
pub const u8g2_font_crox1tb_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox1tb_tn",
});
pub const u8g2_font_crox1t_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox1t_tf",
});
pub const u8g2_font_crox1t_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox1t_tr",
});
pub const u8g2_font_crox1t_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox1t_tn",
});
pub const u8g2_font_crox2cb_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox2cb_tf",
});
pub const u8g2_font_crox2cb_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox2cb_tr",
});
pub const u8g2_font_crox2cb_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox2cb_tn",
});
pub const u8g2_font_crox2cb_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox2cb_mf",
});
pub const u8g2_font_crox2cb_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox2cb_mr",
});
pub const u8g2_font_crox2cb_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox2cb_mn",
});
pub const u8g2_font_crox2c_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox2c_tf",
});
pub const u8g2_font_crox2c_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox2c_tr",
});
pub const u8g2_font_crox2c_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox2c_tn",
});
pub const u8g2_font_crox2c_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox2c_mf",
});
pub const u8g2_font_crox2c_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox2c_mr",
});
pub const u8g2_font_crox2c_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox2c_mn",
});
pub const u8g2_font_crox2hb_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox2hb_tf",
});
pub const u8g2_font_crox2hb_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox2hb_tr",
});
pub const u8g2_font_crox2hb_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox2hb_tn",
});
pub const u8g2_font_crox2h_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox2h_tf",
});
pub const u8g2_font_crox2h_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox2h_tr",
});
pub const u8g2_font_crox2h_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox2h_tn",
});
pub const u8g2_font_crox2tb_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox2tb_tf",
});
pub const u8g2_font_crox2tb_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox2tb_tr",
});
pub const u8g2_font_crox2tb_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox2tb_tn",
});
pub const u8g2_font_crox2t_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox2t_tf",
});
pub const u8g2_font_crox2t_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox2t_tr",
});
pub const u8g2_font_crox2t_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox2t_tn",
});
pub const u8g2_font_crox3cb_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox3cb_tf",
});
pub const u8g2_font_crox3cb_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox3cb_tr",
});
pub const u8g2_font_crox3cb_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox3cb_tn",
});
pub const u8g2_font_crox3cb_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox3cb_mf",
});
pub const u8g2_font_crox3cb_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox3cb_mr",
});
pub const u8g2_font_crox3cb_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox3cb_mn",
});
pub const u8g2_font_crox3c_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox3c_tf",
});
pub const u8g2_font_crox3c_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox3c_tr",
});
pub const u8g2_font_crox3c_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox3c_tn",
});
pub const u8g2_font_crox3c_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox3c_mf",
});
pub const u8g2_font_crox3c_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox3c_mr",
});
pub const u8g2_font_crox3c_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox3c_mn",
});
pub const u8g2_font_crox3hb_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox3hb_tf",
});
pub const u8g2_font_crox3hb_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox3hb_tr",
});
pub const u8g2_font_crox3hb_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox3hb_tn",
});
pub const u8g2_font_crox3h_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox3h_tf",
});
pub const u8g2_font_crox3h_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox3h_tr",
});
pub const u8g2_font_crox3h_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox3h_tn",
});
pub const u8g2_font_crox3tb_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox3tb_tf",
});
pub const u8g2_font_crox3tb_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox3tb_tr",
});
pub const u8g2_font_crox3tb_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox3tb_tn",
});
pub const u8g2_font_crox3t_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox3t_tf",
});
pub const u8g2_font_crox3t_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox3t_tr",
});
pub const u8g2_font_crox3t_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox3t_tn",
});
pub const u8g2_font_crox4hb_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox4hb_tf",
});
pub const u8g2_font_crox4hb_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox4hb_tr",
});
pub const u8g2_font_crox4hb_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox4hb_tn",
});
pub const u8g2_font_crox4h_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox4h_tf",
});
pub const u8g2_font_crox4h_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox4h_tr",
});
pub const u8g2_font_crox4h_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox4h_tn",
});
pub const u8g2_font_crox4tb_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox4tb_tf",
});
pub const u8g2_font_crox4tb_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox4tb_tr",
});
pub const u8g2_font_crox4tb_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox4tb_tn",
});
pub const u8g2_font_crox4t_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox4t_tf",
});
pub const u8g2_font_crox4t_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox4t_tr",
});
pub const u8g2_font_crox4t_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox4t_tn",
});
pub const u8g2_font_crox5hb_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox5hb_tf",
});
pub const u8g2_font_crox5hb_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox5hb_tr",
});
pub const u8g2_font_crox5hb_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox5hb_tn",
});
pub const u8g2_font_crox5h_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox5h_tf",
});
pub const u8g2_font_crox5h_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox5h_tr",
});
pub const u8g2_font_crox5h_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox5h_tn",
});
pub const u8g2_font_crox5tb_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox5tb_tf",
});
pub const u8g2_font_crox5tb_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox5tb_tr",
});
pub const u8g2_font_crox5tb_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox5tb_tn",
});
pub const u8g2_font_crox5t_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox5t_tf",
});
pub const u8g2_font_crox5t_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox5t_tr",
});
pub const u8g2_font_crox5t_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_crox5t_tn",
});
pub const u8g2_font_cu12_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cu12_tf",
});
pub const u8g2_font_cu12_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cu12_tr",
});
pub const u8g2_font_cu12_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cu12_tn",
});
pub const u8g2_font_cu12_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cu12_te",
});
pub const u8g2_font_cu12_hf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cu12_hf",
});
pub const u8g2_font_cu12_hr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cu12_hr",
});
pub const u8g2_font_cu12_hn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cu12_hn",
});
pub const u8g2_font_cu12_he: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cu12_he",
});
pub const u8g2_font_cu12_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cu12_mf",
});
pub const u8g2_font_cu12_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cu12_mr",
});
pub const u8g2_font_cu12_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cu12_mn",
});
pub const u8g2_font_cu12_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cu12_me",
});
pub const u8g2_font_cu12_t_symbols: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cu12_t_symbols",
});
pub const u8g2_font_cu12_h_symbols: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cu12_h_symbols",
});
pub const u8g2_font_cu12_t_greek: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cu12_t_greek",
});
pub const u8g2_font_cu12_t_cyrillic: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cu12_t_cyrillic",
});
pub const u8g2_font_cu12_t_tibetan: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cu12_t_tibetan",
});
pub const u8g2_font_cu12_t_hebrew: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cu12_t_hebrew",
});
pub const u8g2_font_cu12_t_arabic: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cu12_t_arabic",
});
pub const u8g2_font_unifont_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_tf",
});
pub const u8g2_font_unifont_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_tr",
});
pub const u8g2_font_unifont_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_te",
});
pub const u8g2_font_unifont_t_latin: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_latin",
});
pub const u8g2_font_unifont_t_extended: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_extended",
});
pub const u8g2_font_unifont_t_72_73: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_72_73",
});
pub const u8g2_font_unifont_t_0_72_73: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_0_72_73",
});
pub const u8g2_font_unifont_t_75: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_75",
});
pub const u8g2_font_unifont_t_0_75: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_0_75",
});
pub const u8g2_font_unifont_t_76: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_76",
});
pub const u8g2_font_unifont_t_0_76: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_0_76",
});
pub const u8g2_font_unifont_t_77: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_77",
});
pub const u8g2_font_unifont_t_0_77: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_0_77",
});
pub const u8g2_font_unifont_t_78_79: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_78_79",
});
pub const u8g2_font_unifont_t_0_78_79: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_0_78_79",
});
pub const u8g2_font_unifont_t_86: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_86",
});
pub const u8g2_font_unifont_t_0_86: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_0_86",
});
pub const u8g2_font_unifont_t_greek: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_greek",
});
pub const u8g2_font_unifont_t_cyrillic: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_cyrillic",
});
pub const u8g2_font_unifont_t_hebrew: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_hebrew",
});
pub const u8g2_font_unifont_t_bengali: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_bengali",
});
pub const u8g2_font_unifont_t_tibetan: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_tibetan",
});
pub const u8g2_font_unifont_t_urdu: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_urdu",
});
pub const u8g2_font_unifont_t_polish: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_polish",
});
pub const u8g2_font_unifont_t_devanagari: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_devanagari",
});
pub const u8g2_font_unifont_t_malayalam: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_malayalam",
});
pub const u8g2_font_unifont_t_arabic: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_arabic",
});
pub const u8g2_font_unifont_t_symbols: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_symbols",
});
pub const u8g2_font_unifont_h_symbols: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_h_symbols",
});
pub const u8g2_font_unifont_t_emoticons: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_emoticons",
});
pub const u8g2_font_unifont_t_animals: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_animals",
});
pub const u8g2_font_unifont_t_domino: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_domino",
});
pub const u8g2_font_unifont_t_cards: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_cards",
});
pub const u8g2_font_unifont_t_weather: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_weather",
});
pub const u8g2_font_unifont_t_chinese1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_chinese1",
});
pub const u8g2_font_unifont_t_chinese2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_chinese2",
});
pub const u8g2_font_unifont_t_chinese3: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_chinese3",
});
pub const u8g2_font_unifont_t_gb2312: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_gb2312",
});
pub const u8g2_font_unifont_t_gb2312a: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_gb2312a",
});
pub const u8g2_font_unifont_t_gb2312b: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_gb2312b",
});
pub const u8g2_font_unifont_t_japanese1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_japanese1",
});
pub const u8g2_font_unifont_t_japanese2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_japanese2",
});
pub const u8g2_font_unifont_t_japanese3: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_japanese3",
});
pub const u8g2_font_unifont_t_korean1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_korean1",
});
pub const u8g2_font_unifont_t_korean2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_korean2",
});
pub const u8g2_font_unifont_t_vietnamese1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_vietnamese1",
});
pub const u8g2_font_unifont_t_vietnamese2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_unifont_t_vietnamese2",
});
pub const u8g2_font_gb16st_t_1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_gb16st_t_1",
});
pub const u8g2_font_gb16st_t_2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_gb16st_t_2",
});
pub const u8g2_font_gb16st_t_3: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_gb16st_t_3",
});
pub const u8g2_font_gb24st_t_1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_gb24st_t_1",
});
pub const u8g2_font_gb24st_t_2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_gb24st_t_2",
});
pub const u8g2_font_gb24st_t_3: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_gb24st_t_3",
});
pub const u8g2_font_wqy12_t_chinese1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy12_t_chinese1",
});
pub const u8g2_font_wqy12_t_chinese2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy12_t_chinese2",
});
pub const u8g2_font_wqy12_t_chinese3: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy12_t_chinese3",
});
pub const u8g2_font_wqy12_t_gb2312: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy12_t_gb2312",
});
pub const u8g2_font_wqy12_t_gb2312a: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy12_t_gb2312a",
});
pub const u8g2_font_wqy12_t_gb2312b: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy12_t_gb2312b",
});
pub const u8g2_font_wqy13_t_chinese1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy13_t_chinese1",
});
pub const u8g2_font_wqy13_t_chinese2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy13_t_chinese2",
});
pub const u8g2_font_wqy13_t_chinese3: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy13_t_chinese3",
});
pub const u8g2_font_wqy13_t_gb2312: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy13_t_gb2312",
});
pub const u8g2_font_wqy13_t_gb2312a: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy13_t_gb2312a",
});
pub const u8g2_font_wqy13_t_gb2312b: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy13_t_gb2312b",
});
pub const u8g2_font_wqy14_t_chinese1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy14_t_chinese1",
});
pub const u8g2_font_wqy14_t_chinese2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy14_t_chinese2",
});
pub const u8g2_font_wqy14_t_chinese3: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy14_t_chinese3",
});
pub const u8g2_font_wqy14_t_gb2312: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy14_t_gb2312",
});
pub const u8g2_font_wqy14_t_gb2312a: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy14_t_gb2312a",
});
pub const u8g2_font_wqy14_t_gb2312b: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy14_t_gb2312b",
});
pub const u8g2_font_wqy15_t_chinese1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy15_t_chinese1",
});
pub const u8g2_font_wqy15_t_chinese2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy15_t_chinese2",
});
pub const u8g2_font_wqy15_t_chinese3: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy15_t_chinese3",
});
pub const u8g2_font_wqy15_t_gb2312: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy15_t_gb2312",
});
pub const u8g2_font_wqy15_t_gb2312a: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy15_t_gb2312a",
});
pub const u8g2_font_wqy15_t_gb2312b: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy15_t_gb2312b",
});
pub const u8g2_font_wqy16_t_chinese1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy16_t_chinese1",
});
pub const u8g2_font_wqy16_t_chinese2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy16_t_chinese2",
});
pub const u8g2_font_wqy16_t_chinese3: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy16_t_chinese3",
});
pub const u8g2_font_wqy16_t_gb2312: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy16_t_gb2312",
});
pub const u8g2_font_wqy16_t_gb2312a: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy16_t_gb2312a",
});
pub const u8g2_font_wqy16_t_gb2312b: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_wqy16_t_gb2312b",
});
pub const u8g2_font_boutique_bitmap_7x7_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_7x7_tf",
});
pub const u8g2_font_boutique_bitmap_7x7_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_7x7_tr",
});
pub const u8g2_font_boutique_bitmap_7x7_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_7x7_tn",
});
pub const u8g2_font_boutique_bitmap_7x7_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_7x7_te",
});
pub const u8g2_font_boutique_bitmap_7x7_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_7x7_t_all",
});
pub const u8g2_font_boutique_bitmap_7x7_t_chinese1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_7x7_t_chinese1",
});
pub const u8g2_font_boutique_bitmap_7x7_t_chinese2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_7x7_t_chinese2",
});
pub const u8g2_font_boutique_bitmap_7x7_t_chinese3: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_7x7_t_chinese3",
});
pub const u8g2_font_boutique_bitmap_7x7_t_gb2312: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_7x7_t_gb2312",
});
pub const u8g2_font_boutique_bitmap_7x7_t_gb2312a: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_7x7_t_gb2312a",
});
pub const u8g2_font_boutique_bitmap_7x7_t_gb2312b: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_7x7_t_gb2312b",
});
pub const u8g2_font_boutique_bitmap_9x9_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_9x9_tf",
});
pub const u8g2_font_boutique_bitmap_9x9_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_9x9_tr",
});
pub const u8g2_font_boutique_bitmap_9x9_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_9x9_tn",
});
pub const u8g2_font_boutique_bitmap_9x9_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_9x9_te",
});
pub const u8g2_font_boutique_bitmap_9x9_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_9x9_t_all",
});
pub const u8g2_font_boutique_bitmap_9x9_t_chinese1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_9x9_t_chinese1",
});
pub const u8g2_font_boutique_bitmap_9x9_t_chinese2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_9x9_t_chinese2",
});
pub const u8g2_font_boutique_bitmap_9x9_t_chinese3: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_9x9_t_chinese3",
});
pub const u8g2_font_boutique_bitmap_9x9_t_gb2312: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_9x9_t_gb2312",
});
pub const u8g2_font_boutique_bitmap_9x9_t_gb2312a: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_9x9_t_gb2312a",
});
pub const u8g2_font_boutique_bitmap_9x9_t_gb2312b: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_9x9_t_gb2312b",
});
pub const u8g2_font_boutique_bitmap_9x9_bold_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_9x9_bold_tf",
});
pub const u8g2_font_boutique_bitmap_9x9_bold_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_9x9_bold_tr",
});
pub const u8g2_font_boutique_bitmap_9x9_bold_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_9x9_bold_tn",
});
pub const u8g2_font_boutique_bitmap_9x9_bold_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_9x9_bold_te",
});
pub const u8g2_font_boutique_bitmap_9x9_bold_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_9x9_bold_t_all",
});
pub const u8g2_font_boutique_bitmap_9x9_bold_t_chinese1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_9x9_bold_t_chinese1",
});
pub const u8g2_font_boutique_bitmap_9x9_bold_t_chinese2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_9x9_bold_t_chinese2",
});
pub const u8g2_font_boutique_bitmap_9x9_bold_t_chinese3: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_9x9_bold_t_chinese3",
});
pub const u8g2_font_boutique_bitmap_9x9_bold_t_gb2312: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_9x9_bold_t_gb2312",
});
pub const u8g2_font_boutique_bitmap_9x9_bold_t_gb2312a: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_9x9_bold_t_gb2312a",
});
pub const u8g2_font_boutique_bitmap_9x9_bold_t_gb2312b: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_boutique_bitmap_9x9_bold_t_gb2312b",
});
pub const u8g2_font_b10_t_japanese1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_b10_t_japanese1",
});
pub const u8g2_font_b10_t_japanese2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_b10_t_japanese2",
});
pub const u8g2_font_b10_b_t_japanese1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_b10_b_t_japanese1",
});
pub const u8g2_font_b10_b_t_japanese2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_b10_b_t_japanese2",
});
pub const u8g2_font_f10_t_japanese1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_f10_t_japanese1",
});
pub const u8g2_font_f10_t_japanese2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_f10_t_japanese2",
});
pub const u8g2_font_f10_b_t_japanese1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_f10_b_t_japanese1",
});
pub const u8g2_font_f10_b_t_japanese2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_f10_b_t_japanese2",
});
pub const u8g2_font_b12_t_japanese1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_b12_t_japanese1",
});
pub const u8g2_font_b12_t_japanese2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_b12_t_japanese2",
});
pub const u8g2_font_b12_t_japanese3: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_b12_t_japanese3",
});
pub const u8g2_font_b12_b_t_japanese1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_b12_b_t_japanese1",
});
pub const u8g2_font_b12_b_t_japanese2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_b12_b_t_japanese2",
});
pub const u8g2_font_b12_b_t_japanese3: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_b12_b_t_japanese3",
});
pub const u8g2_font_f12_t_japanese1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_f12_t_japanese1",
});
pub const u8g2_font_f12_t_japanese2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_f12_t_japanese2",
});
pub const u8g2_font_f12_b_t_japanese1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_f12_b_t_japanese1",
});
pub const u8g2_font_f12_b_t_japanese2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_f12_b_t_japanese2",
});
pub const u8g2_font_b16_t_japanese1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_b16_t_japanese1",
});
pub const u8g2_font_b16_t_japanese2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_b16_t_japanese2",
});
pub const u8g2_font_b16_t_japanese3: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_b16_t_japanese3",
});
pub const u8g2_font_b16_b_t_japanese1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_b16_b_t_japanese1",
});
pub const u8g2_font_b16_b_t_japanese2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_b16_b_t_japanese2",
});
pub const u8g2_font_b16_b_t_japanese3: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_b16_b_t_japanese3",
});
pub const u8g2_font_f16_t_japanese1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_f16_t_japanese1",
});
pub const u8g2_font_f16_t_japanese2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_f16_t_japanese2",
});
pub const u8g2_font_f16_b_t_japanese1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_f16_b_t_japanese1",
});
pub const u8g2_font_f16_b_t_japanese2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_f16_b_t_japanese2",
});
pub const u8g2_font_artossans8_8r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_artossans8_8r",
});
pub const u8g2_font_artossans8_8n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_artossans8_8n",
});
pub const u8g2_font_artossans8_8u: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_artossans8_8u",
});
pub const u8g2_font_artosserif8_8r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_artosserif8_8r",
});
pub const u8g2_font_artosserif8_8n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_artosserif8_8n",
});
pub const u8g2_font_artosserif8_8u: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_artosserif8_8u",
});
pub const u8g2_font_chroma48medium8_8r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_chroma48medium8_8r",
});
pub const u8g2_font_chroma48medium8_8n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_chroma48medium8_8n",
});
pub const u8g2_font_chroma48medium8_8u: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_chroma48medium8_8u",
});
pub const u8g2_font_saikyosansbold8_8n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_saikyosansbold8_8n",
});
pub const u8g2_font_saikyosansbold8_8u: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_saikyosansbold8_8u",
});
pub const u8g2_font_torussansbold8_8r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_torussansbold8_8r",
});
pub const u8g2_font_torussansbold8_8n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_torussansbold8_8n",
});
pub const u8g2_font_torussansbold8_8u: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_torussansbold8_8u",
});
pub const u8g2_font_victoriabold8_8r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_victoriabold8_8r",
});
pub const u8g2_font_victoriabold8_8n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_victoriabold8_8n",
});
pub const u8g2_font_victoriabold8_8u: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_victoriabold8_8u",
});
pub const u8g2_font_victoriamedium8_8r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_victoriamedium8_8r",
});
pub const u8g2_font_victoriamedium8_8n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_victoriamedium8_8n",
});
pub const u8g2_font_victoriamedium8_8u: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_victoriamedium8_8u",
});
pub const u8g2_font_courB08_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courB08_tf",
});
pub const u8g2_font_courB08_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courB08_tr",
});
pub const u8g2_font_courB08_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courB08_tn",
});
pub const u8g2_font_courB10_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courB10_tf",
});
pub const u8g2_font_courB10_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courB10_tr",
});
pub const u8g2_font_courB10_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courB10_tn",
});
pub const u8g2_font_courB12_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courB12_tf",
});
pub const u8g2_font_courB12_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courB12_tr",
});
pub const u8g2_font_courB12_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courB12_tn",
});
pub const u8g2_font_courB14_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courB14_tf",
});
pub const u8g2_font_courB14_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courB14_tr",
});
pub const u8g2_font_courB14_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courB14_tn",
});
pub const u8g2_font_courB18_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courB18_tf",
});
pub const u8g2_font_courB18_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courB18_tr",
});
pub const u8g2_font_courB18_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courB18_tn",
});
pub const u8g2_font_courB24_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courB24_tf",
});
pub const u8g2_font_courB24_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courB24_tr",
});
pub const u8g2_font_courB24_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courB24_tn",
});
pub const u8g2_font_courR08_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courR08_tf",
});
pub const u8g2_font_courR08_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courR08_tr",
});
pub const u8g2_font_courR08_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courR08_tn",
});
pub const u8g2_font_courR10_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courR10_tf",
});
pub const u8g2_font_courR10_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courR10_tr",
});
pub const u8g2_font_courR10_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courR10_tn",
});
pub const u8g2_font_courR12_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courR12_tf",
});
pub const u8g2_font_courR12_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courR12_tr",
});
pub const u8g2_font_courR12_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courR12_tn",
});
pub const u8g2_font_courR14_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courR14_tf",
});
pub const u8g2_font_courR14_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courR14_tr",
});
pub const u8g2_font_courR14_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courR14_tn",
});
pub const u8g2_font_courR18_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courR18_tf",
});
pub const u8g2_font_courR18_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courR18_tr",
});
pub const u8g2_font_courR18_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courR18_tn",
});
pub const u8g2_font_courR24_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courR24_tf",
});
pub const u8g2_font_courR24_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courR24_tr",
});
pub const u8g2_font_courR24_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_courR24_tn",
});
pub const u8g2_font_helvB08_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvB08_tf",
});
pub const u8g2_font_helvB08_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvB08_tr",
});
pub const u8g2_font_helvB08_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvB08_tn",
});
pub const u8g2_font_helvB08_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvB08_te",
});
pub const u8g2_font_helvB10_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvB10_tf",
});
pub const u8g2_font_helvB10_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvB10_tr",
});
pub const u8g2_font_helvB10_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvB10_tn",
});
pub const u8g2_font_helvB10_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvB10_te",
});
pub const u8g2_font_helvB12_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvB12_tf",
});
pub const u8g2_font_helvB12_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvB12_tr",
});
pub const u8g2_font_helvB12_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvB12_tn",
});
pub const u8g2_font_helvB12_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvB12_te",
});
pub const u8g2_font_helvB14_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvB14_tf",
});
pub const u8g2_font_helvB14_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvB14_tr",
});
pub const u8g2_font_helvB14_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvB14_tn",
});
pub const u8g2_font_helvB14_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvB14_te",
});
pub const u8g2_font_helvB18_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvB18_tf",
});
pub const u8g2_font_helvB18_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvB18_tr",
});
pub const u8g2_font_helvB18_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvB18_tn",
});
pub const u8g2_font_helvB18_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvB18_te",
});
pub const u8g2_font_helvB24_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvB24_tf",
});
pub const u8g2_font_helvB24_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvB24_tr",
});
pub const u8g2_font_helvB24_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvB24_tn",
});
pub const u8g2_font_helvB24_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvB24_te",
});
pub const u8g2_font_helvR08_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvR08_tf",
});
pub const u8g2_font_helvR08_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvR08_tr",
});
pub const u8g2_font_helvR08_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvR08_tn",
});
pub const u8g2_font_helvR08_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvR08_te",
});
pub const u8g2_font_helvR10_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvR10_tf",
});
pub const u8g2_font_helvR10_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvR10_tr",
});
pub const u8g2_font_helvR10_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvR10_tn",
});
pub const u8g2_font_helvR10_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvR10_te",
});
pub const u8g2_font_helvR12_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvR12_tf",
});
pub const u8g2_font_helvR12_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvR12_tr",
});
pub const u8g2_font_helvR12_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvR12_tn",
});
pub const u8g2_font_helvR12_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvR12_te",
});
pub const u8g2_font_helvR14_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvR14_tf",
});
pub const u8g2_font_helvR14_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvR14_tr",
});
pub const u8g2_font_helvR14_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvR14_tn",
});
pub const u8g2_font_helvR14_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvR14_te",
});
pub const u8g2_font_helvR18_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvR18_tf",
});
pub const u8g2_font_helvR18_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvR18_tr",
});
pub const u8g2_font_helvR18_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvR18_tn",
});
pub const u8g2_font_helvR18_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvR18_te",
});
pub const u8g2_font_helvR24_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvR24_tf",
});
pub const u8g2_font_helvR24_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvR24_tr",
});
pub const u8g2_font_helvR24_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvR24_tn",
});
pub const u8g2_font_helvR24_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_helvR24_te",
});
pub const u8g2_font_ncenB08_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenB08_tf",
});
pub const u8g2_font_ncenB08_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenB08_tr",
});
pub const u8g2_font_ncenB08_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenB08_tn",
});
pub const u8g2_font_ncenB08_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenB08_te",
});
pub const u8g2_font_ncenB10_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenB10_tf",
});
pub const u8g2_font_ncenB10_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenB10_tr",
});
pub const u8g2_font_ncenB10_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenB10_tn",
});
pub const u8g2_font_ncenB10_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenB10_te",
});
pub const u8g2_font_ncenB12_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenB12_tf",
});
pub const u8g2_font_ncenB12_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenB12_tr",
});
pub const u8g2_font_ncenB12_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenB12_tn",
});
pub const u8g2_font_ncenB12_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenB12_te",
});
pub const u8g2_font_ncenB14_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenB14_tf",
});
pub const u8g2_font_ncenB14_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenB14_tr",
});
pub const u8g2_font_ncenB14_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenB14_tn",
});
pub const u8g2_font_ncenB14_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenB14_te",
});
pub const u8g2_font_ncenB18_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenB18_tf",
});
pub const u8g2_font_ncenB18_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenB18_tr",
});
pub const u8g2_font_ncenB18_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenB18_tn",
});
pub const u8g2_font_ncenB18_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenB18_te",
});
pub const u8g2_font_ncenB24_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenB24_tf",
});
pub const u8g2_font_ncenB24_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenB24_tr",
});
pub const u8g2_font_ncenB24_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenB24_tn",
});
pub const u8g2_font_ncenB24_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenB24_te",
});
pub const u8g2_font_ncenR08_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenR08_tf",
});
pub const u8g2_font_ncenR08_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenR08_tr",
});
pub const u8g2_font_ncenR08_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenR08_tn",
});
pub const u8g2_font_ncenR08_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenR08_te",
});
pub const u8g2_font_ncenR10_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenR10_tf",
});
pub const u8g2_font_ncenR10_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenR10_tr",
});
pub const u8g2_font_ncenR10_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenR10_tn",
});
pub const u8g2_font_ncenR10_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenR10_te",
});
pub const u8g2_font_ncenR12_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenR12_tf",
});
pub const u8g2_font_ncenR12_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenR12_tr",
});
pub const u8g2_font_ncenR12_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenR12_tn",
});
pub const u8g2_font_ncenR12_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenR12_te",
});
pub const u8g2_font_ncenR14_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenR14_tf",
});
pub const u8g2_font_ncenR14_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenR14_tr",
});
pub const u8g2_font_ncenR14_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenR14_tn",
});
pub const u8g2_font_ncenR14_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenR14_te",
});
pub const u8g2_font_ncenR18_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenR18_tf",
});
pub const u8g2_font_ncenR18_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenR18_tr",
});
pub const u8g2_font_ncenR18_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenR18_tn",
});
pub const u8g2_font_ncenR18_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenR18_te",
});
pub const u8g2_font_ncenR24_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenR24_tf",
});
pub const u8g2_font_ncenR24_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenR24_tr",
});
pub const u8g2_font_ncenR24_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenR24_tn",
});
pub const u8g2_font_ncenR24_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_ncenR24_te",
});
pub const u8g2_font_timB08_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timB08_tf",
});
pub const u8g2_font_timB08_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timB08_tr",
});
pub const u8g2_font_timB08_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timB08_tn",
});
pub const u8g2_font_timB10_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timB10_tf",
});
pub const u8g2_font_timB10_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timB10_tr",
});
pub const u8g2_font_timB10_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timB10_tn",
});
pub const u8g2_font_timB12_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timB12_tf",
});
pub const u8g2_font_timB12_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timB12_tr",
});
pub const u8g2_font_timB12_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timB12_tn",
});
pub const u8g2_font_timB14_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timB14_tf",
});
pub const u8g2_font_timB14_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timB14_tr",
});
pub const u8g2_font_timB14_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timB14_tn",
});
pub const u8g2_font_timB18_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timB18_tf",
});
pub const u8g2_font_timB18_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timB18_tr",
});
pub const u8g2_font_timB18_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timB18_tn",
});
pub const u8g2_font_timB24_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timB24_tf",
});
pub const u8g2_font_timB24_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timB24_tr",
});
pub const u8g2_font_timB24_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timB24_tn",
});
pub const u8g2_font_timR08_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timR08_tf",
});
pub const u8g2_font_timR08_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timR08_tr",
});
pub const u8g2_font_timR08_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timR08_tn",
});
pub const u8g2_font_timR10_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timR10_tf",
});
pub const u8g2_font_timR10_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timR10_tr",
});
pub const u8g2_font_timR10_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timR10_tn",
});
pub const u8g2_font_timR12_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timR12_tf",
});
pub const u8g2_font_timR12_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timR12_tr",
});
pub const u8g2_font_timR12_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timR12_tn",
});
pub const u8g2_font_timR14_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timR14_tf",
});
pub const u8g2_font_timR14_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timR14_tr",
});
pub const u8g2_font_timR14_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timR14_tn",
});
pub const u8g2_font_timR18_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timR18_tf",
});
pub const u8g2_font_timR18_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timR18_tr",
});
pub const u8g2_font_timR18_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timR18_tn",
});
pub const u8g2_font_timR24_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timR24_tf",
});
pub const u8g2_font_timR24_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timR24_tr",
});
pub const u8g2_font_timR24_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_timR24_tn",
});
pub const u8g2_font_lubB08_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB08_tf",
});
pub const u8g2_font_lubB08_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB08_tr",
});
pub const u8g2_font_lubB08_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB08_tn",
});
pub const u8g2_font_lubB08_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB08_te",
});
pub const u8g2_font_lubB10_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB10_tf",
});
pub const u8g2_font_lubB10_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB10_tr",
});
pub const u8g2_font_lubB10_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB10_tn",
});
pub const u8g2_font_lubB10_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB10_te",
});
pub const u8g2_font_lubB12_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB12_tf",
});
pub const u8g2_font_lubB12_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB12_tr",
});
pub const u8g2_font_lubB12_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB12_tn",
});
pub const u8g2_font_lubB12_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB12_te",
});
pub const u8g2_font_lubB14_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB14_tf",
});
pub const u8g2_font_lubB14_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB14_tr",
});
pub const u8g2_font_lubB14_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB14_tn",
});
pub const u8g2_font_lubB14_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB14_te",
});
pub const u8g2_font_lubB18_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB18_tf",
});
pub const u8g2_font_lubB18_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB18_tr",
});
pub const u8g2_font_lubB18_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB18_tn",
});
pub const u8g2_font_lubB18_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB18_te",
});
pub const u8g2_font_lubB19_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB19_tf",
});
pub const u8g2_font_lubB19_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB19_tr",
});
pub const u8g2_font_lubB19_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB19_tn",
});
pub const u8g2_font_lubB19_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB19_te",
});
pub const u8g2_font_lubB24_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB24_tf",
});
pub const u8g2_font_lubB24_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB24_tr",
});
pub const u8g2_font_lubB24_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB24_tn",
});
pub const u8g2_font_lubB24_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubB24_te",
});
pub const u8g2_font_lubBI08_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI08_tf",
});
pub const u8g2_font_lubBI08_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI08_tr",
});
pub const u8g2_font_lubBI08_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI08_tn",
});
pub const u8g2_font_lubBI08_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI08_te",
});
pub const u8g2_font_lubBI10_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI10_tf",
});
pub const u8g2_font_lubBI10_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI10_tr",
});
pub const u8g2_font_lubBI10_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI10_tn",
});
pub const u8g2_font_lubBI10_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI10_te",
});
pub const u8g2_font_lubBI12_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI12_tf",
});
pub const u8g2_font_lubBI12_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI12_tr",
});
pub const u8g2_font_lubBI12_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI12_tn",
});
pub const u8g2_font_lubBI12_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI12_te",
});
pub const u8g2_font_lubBI14_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI14_tf",
});
pub const u8g2_font_lubBI14_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI14_tr",
});
pub const u8g2_font_lubBI14_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI14_tn",
});
pub const u8g2_font_lubBI14_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI14_te",
});
pub const u8g2_font_lubBI18_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI18_tf",
});
pub const u8g2_font_lubBI18_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI18_tr",
});
pub const u8g2_font_lubBI18_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI18_tn",
});
pub const u8g2_font_lubBI18_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI18_te",
});
pub const u8g2_font_lubBI19_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI19_tf",
});
pub const u8g2_font_lubBI19_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI19_tr",
});
pub const u8g2_font_lubBI19_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI19_tn",
});
pub const u8g2_font_lubBI19_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI19_te",
});
pub const u8g2_font_lubBI24_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI24_tf",
});
pub const u8g2_font_lubBI24_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI24_tr",
});
pub const u8g2_font_lubBI24_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI24_tn",
});
pub const u8g2_font_lubBI24_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubBI24_te",
});
pub const u8g2_font_lubI08_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI08_tf",
});
pub const u8g2_font_lubI08_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI08_tr",
});
pub const u8g2_font_lubI08_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI08_tn",
});
pub const u8g2_font_lubI08_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI08_te",
});
pub const u8g2_font_lubI10_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI10_tf",
});
pub const u8g2_font_lubI10_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI10_tr",
});
pub const u8g2_font_lubI10_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI10_tn",
});
pub const u8g2_font_lubI10_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI10_te",
});
pub const u8g2_font_lubI12_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI12_tf",
});
pub const u8g2_font_lubI12_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI12_tr",
});
pub const u8g2_font_lubI12_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI12_tn",
});
pub const u8g2_font_lubI12_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI12_te",
});
pub const u8g2_font_lubI14_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI14_tf",
});
pub const u8g2_font_lubI14_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI14_tr",
});
pub const u8g2_font_lubI14_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI14_tn",
});
pub const u8g2_font_lubI14_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI14_te",
});
pub const u8g2_font_lubI18_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI18_tf",
});
pub const u8g2_font_lubI18_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI18_tr",
});
pub const u8g2_font_lubI18_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI18_tn",
});
pub const u8g2_font_lubI18_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI18_te",
});
pub const u8g2_font_lubI19_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI19_tf",
});
pub const u8g2_font_lubI19_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI19_tr",
});
pub const u8g2_font_lubI19_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI19_tn",
});
pub const u8g2_font_lubI19_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI19_te",
});
pub const u8g2_font_lubI24_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI24_tf",
});
pub const u8g2_font_lubI24_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI24_tr",
});
pub const u8g2_font_lubI24_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI24_tn",
});
pub const u8g2_font_lubI24_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubI24_te",
});
pub const u8g2_font_luBIS08_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS08_tf",
});
pub const u8g2_font_luBIS08_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS08_tr",
});
pub const u8g2_font_luBIS08_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS08_tn",
});
pub const u8g2_font_luBIS08_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS08_te",
});
pub const u8g2_font_luBIS10_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS10_tf",
});
pub const u8g2_font_luBIS10_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS10_tr",
});
pub const u8g2_font_luBIS10_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS10_tn",
});
pub const u8g2_font_luBIS10_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS10_te",
});
pub const u8g2_font_luBIS12_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS12_tf",
});
pub const u8g2_font_luBIS12_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS12_tr",
});
pub const u8g2_font_luBIS12_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS12_tn",
});
pub const u8g2_font_luBIS12_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS12_te",
});
pub const u8g2_font_luBIS14_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS14_tf",
});
pub const u8g2_font_luBIS14_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS14_tr",
});
pub const u8g2_font_luBIS14_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS14_tn",
});
pub const u8g2_font_luBIS14_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS14_te",
});
pub const u8g2_font_luBIS18_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS18_tf",
});
pub const u8g2_font_luBIS18_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS18_tr",
});
pub const u8g2_font_luBIS18_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS18_tn",
});
pub const u8g2_font_luBIS18_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS18_te",
});
pub const u8g2_font_luBIS19_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS19_tf",
});
pub const u8g2_font_luBIS19_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS19_tr",
});
pub const u8g2_font_luBIS19_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS19_tn",
});
pub const u8g2_font_luBIS19_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS19_te",
});
pub const u8g2_font_luBIS24_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS24_tf",
});
pub const u8g2_font_luBIS24_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS24_tr",
});
pub const u8g2_font_luBIS24_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS24_tn",
});
pub const u8g2_font_luBIS24_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBIS24_te",
});
pub const u8g2_font_lubR08_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR08_tf",
});
pub const u8g2_font_lubR08_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR08_tr",
});
pub const u8g2_font_lubR08_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR08_tn",
});
pub const u8g2_font_lubR08_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR08_te",
});
pub const u8g2_font_lubR10_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR10_tf",
});
pub const u8g2_font_lubR10_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR10_tr",
});
pub const u8g2_font_lubR10_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR10_tn",
});
pub const u8g2_font_lubR10_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR10_te",
});
pub const u8g2_font_lubR12_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR12_tf",
});
pub const u8g2_font_lubR12_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR12_tr",
});
pub const u8g2_font_lubR12_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR12_tn",
});
pub const u8g2_font_lubR12_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR12_te",
});
pub const u8g2_font_lubR14_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR14_tf",
});
pub const u8g2_font_lubR14_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR14_tr",
});
pub const u8g2_font_lubR14_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR14_tn",
});
pub const u8g2_font_lubR14_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR14_te",
});
pub const u8g2_font_lubR18_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR18_tf",
});
pub const u8g2_font_lubR18_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR18_tr",
});
pub const u8g2_font_lubR18_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR18_tn",
});
pub const u8g2_font_lubR18_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR18_te",
});
pub const u8g2_font_lubR19_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR19_tf",
});
pub const u8g2_font_lubR19_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR19_tr",
});
pub const u8g2_font_lubR19_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR19_tn",
});
pub const u8g2_font_lubR19_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR19_te",
});
pub const u8g2_font_lubR24_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR24_tf",
});
pub const u8g2_font_lubR24_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR24_tr",
});
pub const u8g2_font_lubR24_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR24_tn",
});
pub const u8g2_font_lubR24_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lubR24_te",
});
pub const u8g2_font_luBS08_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS08_tf",
});
pub const u8g2_font_luBS08_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS08_tr",
});
pub const u8g2_font_luBS08_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS08_tn",
});
pub const u8g2_font_luBS08_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS08_te",
});
pub const u8g2_font_luBS10_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS10_tf",
});
pub const u8g2_font_luBS10_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS10_tr",
});
pub const u8g2_font_luBS10_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS10_tn",
});
pub const u8g2_font_luBS10_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS10_te",
});
pub const u8g2_font_luBS12_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS12_tf",
});
pub const u8g2_font_luBS12_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS12_tr",
});
pub const u8g2_font_luBS12_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS12_tn",
});
pub const u8g2_font_luBS12_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS12_te",
});
pub const u8g2_font_luBS14_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS14_tf",
});
pub const u8g2_font_luBS14_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS14_tr",
});
pub const u8g2_font_luBS14_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS14_tn",
});
pub const u8g2_font_luBS14_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS14_te",
});
pub const u8g2_font_luBS18_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS18_tf",
});
pub const u8g2_font_luBS18_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS18_tr",
});
pub const u8g2_font_luBS18_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS18_tn",
});
pub const u8g2_font_luBS18_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS18_te",
});
pub const u8g2_font_luBS19_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS19_tf",
});
pub const u8g2_font_luBS19_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS19_tr",
});
pub const u8g2_font_luBS19_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS19_tn",
});
pub const u8g2_font_luBS19_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS19_te",
});
pub const u8g2_font_luBS24_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS24_tf",
});
pub const u8g2_font_luBS24_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS24_tr",
});
pub const u8g2_font_luBS24_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS24_tn",
});
pub const u8g2_font_luBS24_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luBS24_te",
});
pub const u8g2_font_luIS08_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS08_tf",
});
pub const u8g2_font_luIS08_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS08_tr",
});
pub const u8g2_font_luIS08_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS08_tn",
});
pub const u8g2_font_luIS08_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS08_te",
});
pub const u8g2_font_luIS10_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS10_tf",
});
pub const u8g2_font_luIS10_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS10_tr",
});
pub const u8g2_font_luIS10_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS10_tn",
});
pub const u8g2_font_luIS10_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS10_te",
});
pub const u8g2_font_luIS12_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS12_tf",
});
pub const u8g2_font_luIS12_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS12_tr",
});
pub const u8g2_font_luIS12_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS12_tn",
});
pub const u8g2_font_luIS12_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS12_te",
});
pub const u8g2_font_luIS14_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS14_tf",
});
pub const u8g2_font_luIS14_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS14_tr",
});
pub const u8g2_font_luIS14_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS14_tn",
});
pub const u8g2_font_luIS14_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS14_te",
});
pub const u8g2_font_luIS18_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS18_tf",
});
pub const u8g2_font_luIS18_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS18_tr",
});
pub const u8g2_font_luIS18_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS18_tn",
});
pub const u8g2_font_luIS18_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS18_te",
});
pub const u8g2_font_luIS19_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS19_tf",
});
pub const u8g2_font_luIS19_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS19_tr",
});
pub const u8g2_font_luIS19_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS19_tn",
});
pub const u8g2_font_luIS19_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS19_te",
});
pub const u8g2_font_luIS24_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS24_tf",
});
pub const u8g2_font_luIS24_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS24_tr",
});
pub const u8g2_font_luIS24_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS24_tn",
});
pub const u8g2_font_luIS24_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luIS24_te",
});
pub const u8g2_font_luRS08_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS08_tf",
});
pub const u8g2_font_luRS08_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS08_tr",
});
pub const u8g2_font_luRS08_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS08_tn",
});
pub const u8g2_font_luRS08_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS08_te",
});
pub const u8g2_font_luRS10_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS10_tf",
});
pub const u8g2_font_luRS10_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS10_tr",
});
pub const u8g2_font_luRS10_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS10_tn",
});
pub const u8g2_font_luRS10_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS10_te",
});
pub const u8g2_font_luRS12_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS12_tf",
});
pub const u8g2_font_luRS12_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS12_tr",
});
pub const u8g2_font_luRS12_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS12_tn",
});
pub const u8g2_font_luRS12_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS12_te",
});
pub const u8g2_font_luRS14_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS14_tf",
});
pub const u8g2_font_luRS14_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS14_tr",
});
pub const u8g2_font_luRS14_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS14_tn",
});
pub const u8g2_font_luRS14_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS14_te",
});
pub const u8g2_font_luRS18_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS18_tf",
});
pub const u8g2_font_luRS18_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS18_tr",
});
pub const u8g2_font_luRS18_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS18_tn",
});
pub const u8g2_font_luRS18_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS18_te",
});
pub const u8g2_font_luRS19_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS19_tf",
});
pub const u8g2_font_luRS19_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS19_tr",
});
pub const u8g2_font_luRS19_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS19_tn",
});
pub const u8g2_font_luRS19_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS19_te",
});
pub const u8g2_font_luRS24_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS24_tf",
});
pub const u8g2_font_luRS24_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS24_tr",
});
pub const u8g2_font_luRS24_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS24_tn",
});
pub const u8g2_font_luRS24_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_luRS24_te",
});
pub const u8g2_font_baby_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_baby_tf",
});
pub const u8g2_font_baby_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_baby_tr",
});
pub const u8g2_font_baby_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_baby_tn",
});
pub const u8g2_font_blipfest_07_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_blipfest_07_tr",
});
pub const u8g2_font_blipfest_07_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_blipfest_07_tn",
});
pub const u8g2_font_chikita_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_chikita_tf",
});
pub const u8g2_font_chikita_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_chikita_tr",
});
pub const u8g2_font_chikita_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_chikita_tn",
});
pub const u8g2_font_lucasfont_alternate_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lucasfont_alternate_tf",
});
pub const u8g2_font_lucasfont_alternate_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lucasfont_alternate_tr",
});
pub const u8g2_font_lucasfont_alternate_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lucasfont_alternate_tn",
});
pub const u8g2_font_p01type_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_p01type_tf",
});
pub const u8g2_font_p01type_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_p01type_tr",
});
pub const u8g2_font_p01type_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_p01type_tn",
});
pub const u8g2_font_pixelle_micro_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pixelle_micro_tr",
});
pub const u8g2_font_pixelle_micro_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pixelle_micro_tn",
});
pub const u8g2_font_robot_de_niro_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_robot_de_niro_tf",
});
pub const u8g2_font_robot_de_niro_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_robot_de_niro_tr",
});
pub const u8g2_font_robot_de_niro_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_robot_de_niro_tn",
});
pub const u8g2_font_trixel_square_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_trixel_square_tf",
});
pub const u8g2_font_trixel_square_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_trixel_square_tr",
});
pub const u8g2_font_trixel_square_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_trixel_square_tn",
});
pub const u8g2_font_haxrcorp4089_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_haxrcorp4089_tr",
});
pub const u8g2_font_haxrcorp4089_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_haxrcorp4089_tn",
});
pub const u8g2_font_haxrcorp4089_t_cyrillic: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_haxrcorp4089_t_cyrillic",
});
pub const u8g2_font_bubble_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_bubble_tr",
});
pub const u8g2_font_bubble_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_bubble_tn",
});
pub const u8g2_font_cardimon_pixel_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cardimon_pixel_tf",
});
pub const u8g2_font_cardimon_pixel_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cardimon_pixel_tr",
});
pub const u8g2_font_cardimon_pixel_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_cardimon_pixel_tn",
});
pub const u8g2_font_maniac_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_maniac_tf",
});
pub const u8g2_font_maniac_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_maniac_tr",
});
pub const u8g2_font_maniac_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_maniac_tn",
});
pub const u8g2_font_maniac_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_maniac_te",
});
pub const u8g2_font_lucasarts_scumm_subtitle_o_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lucasarts_scumm_subtitle_o_tf",
});
pub const u8g2_font_lucasarts_scumm_subtitle_o_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lucasarts_scumm_subtitle_o_tr",
});
pub const u8g2_font_lucasarts_scumm_subtitle_o_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lucasarts_scumm_subtitle_o_tn",
});
pub const u8g2_font_lucasarts_scumm_subtitle_r_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lucasarts_scumm_subtitle_r_tf",
});
pub const u8g2_font_lucasarts_scumm_subtitle_r_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lucasarts_scumm_subtitle_r_tr",
});
pub const u8g2_font_lucasarts_scumm_subtitle_r_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_lucasarts_scumm_subtitle_r_tn",
});
pub const u8g2_font_utopia24_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_utopia24_tf",
});
pub const u8g2_font_utopia24_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_utopia24_tr",
});
pub const u8g2_font_utopia24_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_utopia24_tn",
});
pub const u8g2_font_utopia24_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_utopia24_te",
});
pub const u8g2_font_m_c_kids_nes_credits_font_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_m_c_kids_nes_credits_font_tr",
});
pub const u8g2_font_chargen_92_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_chargen_92_tf",
});
pub const u8g2_font_chargen_92_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_chargen_92_tr",
});
pub const u8g2_font_chargen_92_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_chargen_92_tn",
});
pub const u8g2_font_chargen_92_te: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_chargen_92_te",
});
pub const u8g2_font_chargen_92_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_chargen_92_mf",
});
pub const u8g2_font_chargen_92_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_chargen_92_mr",
});
pub const u8g2_font_chargen_92_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_chargen_92_mn",
});
pub const u8g2_font_chargen_92_me: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_chargen_92_me",
});
pub const u8g2_font_fub11_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub11_tf",
});
pub const u8g2_font_fub11_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub11_tr",
});
pub const u8g2_font_fub11_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub11_tn",
});
pub const u8g2_font_fub14_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub14_tf",
});
pub const u8g2_font_fub14_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub14_tr",
});
pub const u8g2_font_fub14_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub14_tn",
});
pub const u8g2_font_fub17_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub17_tf",
});
pub const u8g2_font_fub17_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub17_tr",
});
pub const u8g2_font_fub17_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub17_tn",
});
pub const u8g2_font_fub20_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub20_tf",
});
pub const u8g2_font_fub20_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub20_tr",
});
pub const u8g2_font_fub20_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub20_tn",
});
pub const u8g2_font_fub25_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub25_tf",
});
pub const u8g2_font_fub25_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub25_tr",
});
pub const u8g2_font_fub25_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub25_tn",
});
pub const u8g2_font_fub30_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub30_tf",
});
pub const u8g2_font_fub30_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub30_tr",
});
pub const u8g2_font_fub30_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub30_tn",
});
pub const u8g2_font_fub35_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub35_tf",
});
pub const u8g2_font_fub35_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub35_tr",
});
pub const u8g2_font_fub35_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub35_tn",
});
pub const u8g2_font_fub42_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub42_tf",
});
pub const u8g2_font_fub42_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub42_tr",
});
pub const u8g2_font_fub42_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub42_tn",
});
pub const u8g2_font_fub49_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub49_tn",
});
pub const u8g2_font_fub11_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub11_t_symbol",
});
pub const u8g2_font_fub14_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub14_t_symbol",
});
pub const u8g2_font_fub17_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub17_t_symbol",
});
pub const u8g2_font_fub20_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub20_t_symbol",
});
pub const u8g2_font_fub25_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub25_t_symbol",
});
pub const u8g2_font_fub30_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub30_t_symbol",
});
pub const u8g2_font_fub35_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub35_t_symbol",
});
pub const u8g2_font_fub42_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub42_t_symbol",
});
pub const u8g2_font_fub49_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fub49_t_symbol",
});
pub const u8g2_font_fur11_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur11_tf",
});
pub const u8g2_font_fur11_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur11_tr",
});
pub const u8g2_font_fur11_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur11_tn",
});
pub const u8g2_font_fur14_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur14_tf",
});
pub const u8g2_font_fur14_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur14_tr",
});
pub const u8g2_font_fur14_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur14_tn",
});
pub const u8g2_font_fur17_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur17_tf",
});
pub const u8g2_font_fur17_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur17_tr",
});
pub const u8g2_font_fur17_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur17_tn",
});
pub const u8g2_font_fur20_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur20_tf",
});
pub const u8g2_font_fur20_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur20_tr",
});
pub const u8g2_font_fur20_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur20_tn",
});
pub const u8g2_font_fur25_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur25_tf",
});
pub const u8g2_font_fur25_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur25_tr",
});
pub const u8g2_font_fur25_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur25_tn",
});
pub const u8g2_font_fur30_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur30_tf",
});
pub const u8g2_font_fur30_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur30_tr",
});
pub const u8g2_font_fur30_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur30_tn",
});
pub const u8g2_font_fur35_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur35_tf",
});
pub const u8g2_font_fur35_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur35_tr",
});
pub const u8g2_font_fur35_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur35_tn",
});
pub const u8g2_font_fur42_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur42_tf",
});
pub const u8g2_font_fur42_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur42_tr",
});
pub const u8g2_font_fur42_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur42_tn",
});
pub const u8g2_font_fur49_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur49_tn",
});
pub const u8g2_font_fur11_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur11_t_symbol",
});
pub const u8g2_font_fur14_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur14_t_symbol",
});
pub const u8g2_font_fur17_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur17_t_symbol",
});
pub const u8g2_font_fur20_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur20_t_symbol",
});
pub const u8g2_font_fur25_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur25_t_symbol",
});
pub const u8g2_font_fur30_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur30_t_symbol",
});
pub const u8g2_font_fur35_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur35_t_symbol",
});
pub const u8g2_font_fur42_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur42_t_symbol",
});
pub const u8g2_font_fur49_t_symbol: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_fur49_t_symbol",
});
pub const u8g2_font_osb18_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osb18_tf",
});
pub const u8g2_font_osb18_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osb18_tr",
});
pub const u8g2_font_osb18_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osb18_tn",
});
pub const u8g2_font_osb21_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osb21_tf",
});
pub const u8g2_font_osb21_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osb21_tr",
});
pub const u8g2_font_osb21_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osb21_tn",
});
pub const u8g2_font_osb26_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osb26_tf",
});
pub const u8g2_font_osb26_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osb26_tr",
});
pub const u8g2_font_osb26_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osb26_tn",
});
pub const u8g2_font_osb29_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osb29_tf",
});
pub const u8g2_font_osb29_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osb29_tr",
});
pub const u8g2_font_osb29_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osb29_tn",
});
pub const u8g2_font_osb35_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osb35_tf",
});
pub const u8g2_font_osb35_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osb35_tr",
});
pub const u8g2_font_osb35_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osb35_tn",
});
pub const u8g2_font_osb41_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osb41_tf",
});
pub const u8g2_font_osb41_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osb41_tr",
});
pub const u8g2_font_osb41_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osb41_tn",
});
pub const u8g2_font_osr18_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osr18_tf",
});
pub const u8g2_font_osr18_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osr18_tr",
});
pub const u8g2_font_osr18_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osr18_tn",
});
pub const u8g2_font_osr21_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osr21_tf",
});
pub const u8g2_font_osr21_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osr21_tr",
});
pub const u8g2_font_osr21_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osr21_tn",
});
pub const u8g2_font_osr26_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osr26_tf",
});
pub const u8g2_font_osr26_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osr26_tr",
});
pub const u8g2_font_osr26_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osr26_tn",
});
pub const u8g2_font_osr29_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osr29_tf",
});
pub const u8g2_font_osr29_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osr29_tr",
});
pub const u8g2_font_osr29_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osr29_tn",
});
pub const u8g2_font_osr35_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osr35_tf",
});
pub const u8g2_font_osr35_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osr35_tr",
});
pub const u8g2_font_osr35_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osr35_tn",
});
pub const u8g2_font_osr41_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osr41_tf",
});
pub const u8g2_font_osr41_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osr41_tr",
});
pub const u8g2_font_osr41_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_osr41_tn",
});
pub const u8g2_font_inr16_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr16_mf",
});
pub const u8g2_font_inr16_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr16_mr",
});
pub const u8g2_font_inr16_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr16_mn",
});
pub const u8g2_font_inr19_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr19_mf",
});
pub const u8g2_font_inr19_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr19_mr",
});
pub const u8g2_font_inr19_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr19_mn",
});
pub const u8g2_font_inr21_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr21_mf",
});
pub const u8g2_font_inr21_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr21_mr",
});
pub const u8g2_font_inr21_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr21_mn",
});
pub const u8g2_font_inr24_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr24_mf",
});
pub const u8g2_font_inr24_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr24_mr",
});
pub const u8g2_font_inr24_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr24_mn",
});
pub const u8g2_font_inr24_t_cyrillic: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr24_t_cyrillic",
});
pub const u8g2_font_inr27_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr27_mf",
});
pub const u8g2_font_inr27_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr27_mr",
});
pub const u8g2_font_inr27_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr27_mn",
});
pub const u8g2_font_inr27_t_cyrillic: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr27_t_cyrillic",
});
pub const u8g2_font_inr30_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr30_mf",
});
pub const u8g2_font_inr30_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr30_mr",
});
pub const u8g2_font_inr30_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr30_mn",
});
pub const u8g2_font_inr30_t_cyrillic: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr30_t_cyrillic",
});
pub const u8g2_font_inr33_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr33_mf",
});
pub const u8g2_font_inr33_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr33_mr",
});
pub const u8g2_font_inr33_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr33_mn",
});
pub const u8g2_font_inr33_t_cyrillic: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr33_t_cyrillic",
});
pub const u8g2_font_inr38_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr38_mf",
});
pub const u8g2_font_inr38_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr38_mr",
});
pub const u8g2_font_inr38_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr38_mn",
});
pub const u8g2_font_inr38_t_cyrillic: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr38_t_cyrillic",
});
pub const u8g2_font_inr42_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr42_mf",
});
pub const u8g2_font_inr42_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr42_mr",
});
pub const u8g2_font_inr42_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr42_mn",
});
pub const u8g2_font_inr42_t_cyrillic: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr42_t_cyrillic",
});
pub const u8g2_font_inr46_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr46_mf",
});
pub const u8g2_font_inr46_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr46_mr",
});
pub const u8g2_font_inr46_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr46_mn",
});
pub const u8g2_font_inr46_t_cyrillic: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr46_t_cyrillic",
});
pub const u8g2_font_inr49_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr49_mf",
});
pub const u8g2_font_inr49_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr49_mr",
});
pub const u8g2_font_inr49_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr49_mn",
});
pub const u8g2_font_inr49_t_cyrillic: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr49_t_cyrillic",
});
pub const u8g2_font_inr53_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr53_mf",
});
pub const u8g2_font_inr53_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr53_mr",
});
pub const u8g2_font_inr53_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr53_mn",
});
pub const u8g2_font_inr53_t_cyrillic: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr53_t_cyrillic",
});
pub const u8g2_font_inr57_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr57_mn",
});
pub const u8g2_font_inr62_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inr62_mn",
});
pub const u8g2_font_inb16_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb16_mf",
});
pub const u8g2_font_inb16_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb16_mr",
});
pub const u8g2_font_inb16_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb16_mn",
});
pub const u8g2_font_inb19_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb19_mf",
});
pub const u8g2_font_inb19_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb19_mr",
});
pub const u8g2_font_inb19_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb19_mn",
});
pub const u8g2_font_inb21_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb21_mf",
});
pub const u8g2_font_inb21_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb21_mr",
});
pub const u8g2_font_inb21_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb21_mn",
});
pub const u8g2_font_inb24_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb24_mf",
});
pub const u8g2_font_inb24_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb24_mr",
});
pub const u8g2_font_inb24_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb24_mn",
});
pub const u8g2_font_inb27_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb27_mf",
});
pub const u8g2_font_inb27_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb27_mr",
});
pub const u8g2_font_inb27_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb27_mn",
});
pub const u8g2_font_inb30_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb30_mf",
});
pub const u8g2_font_inb30_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb30_mr",
});
pub const u8g2_font_inb30_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb30_mn",
});
pub const u8g2_font_inb33_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb33_mf",
});
pub const u8g2_font_inb33_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb33_mr",
});
pub const u8g2_font_inb33_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb33_mn",
});
pub const u8g2_font_inb38_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb38_mf",
});
pub const u8g2_font_inb38_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb38_mr",
});
pub const u8g2_font_inb38_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb38_mn",
});
pub const u8g2_font_inb42_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb42_mf",
});
pub const u8g2_font_inb42_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb42_mr",
});
pub const u8g2_font_inb42_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb42_mn",
});
pub const u8g2_font_inb46_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb46_mf",
});
pub const u8g2_font_inb46_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb46_mr",
});
pub const u8g2_font_inb46_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb46_mn",
});
pub const u8g2_font_inb49_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb49_mf",
});
pub const u8g2_font_inb49_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb49_mr",
});
pub const u8g2_font_inb49_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb49_mn",
});
pub const u8g2_font_inb53_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb53_mf",
});
pub const u8g2_font_inb53_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb53_mr",
});
pub const u8g2_font_inb53_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb53_mn",
});
pub const u8g2_font_inb57_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb57_mn",
});
pub const u8g2_font_inb63_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_inb63_mn",
});
pub const u8g2_font_logisoso16_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso16_tf",
});
pub const u8g2_font_logisoso16_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso16_tr",
});
pub const u8g2_font_logisoso16_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso16_tn",
});
pub const u8g2_font_logisoso18_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso18_tf",
});
pub const u8g2_font_logisoso18_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso18_tr",
});
pub const u8g2_font_logisoso18_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso18_tn",
});
pub const u8g2_font_logisoso20_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso20_tf",
});
pub const u8g2_font_logisoso20_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso20_tr",
});
pub const u8g2_font_logisoso20_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso20_tn",
});
pub const u8g2_font_logisoso22_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso22_tf",
});
pub const u8g2_font_logisoso22_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso22_tr",
});
pub const u8g2_font_logisoso22_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso22_tn",
});
pub const u8g2_font_logisoso24_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso24_tf",
});
pub const u8g2_font_logisoso24_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso24_tr",
});
pub const u8g2_font_logisoso24_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso24_tn",
});
pub const u8g2_font_logisoso26_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso26_tf",
});
pub const u8g2_font_logisoso26_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso26_tr",
});
pub const u8g2_font_logisoso26_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso26_tn",
});
pub const u8g2_font_logisoso28_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso28_tf",
});
pub const u8g2_font_logisoso28_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso28_tr",
});
pub const u8g2_font_logisoso28_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso28_tn",
});
pub const u8g2_font_logisoso30_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso30_tf",
});
pub const u8g2_font_logisoso30_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso30_tr",
});
pub const u8g2_font_logisoso30_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso30_tn",
});
pub const u8g2_font_logisoso32_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso32_tf",
});
pub const u8g2_font_logisoso32_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso32_tr",
});
pub const u8g2_font_logisoso32_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso32_tn",
});
pub const u8g2_font_logisoso34_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso34_tf",
});
pub const u8g2_font_logisoso34_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso34_tr",
});
pub const u8g2_font_logisoso34_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso34_tn",
});
pub const u8g2_font_logisoso38_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso38_tf",
});
pub const u8g2_font_logisoso38_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso38_tr",
});
pub const u8g2_font_logisoso38_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso38_tn",
});
pub const u8g2_font_logisoso42_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso42_tf",
});
pub const u8g2_font_logisoso42_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso42_tr",
});
pub const u8g2_font_logisoso42_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso42_tn",
});
pub const u8g2_font_logisoso46_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso46_tf",
});
pub const u8g2_font_logisoso46_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso46_tr",
});
pub const u8g2_font_logisoso46_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso46_tn",
});
pub const u8g2_font_logisoso50_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso50_tf",
});
pub const u8g2_font_logisoso50_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso50_tr",
});
pub const u8g2_font_logisoso50_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso50_tn",
});
pub const u8g2_font_logisoso54_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso54_tf",
});
pub const u8g2_font_logisoso54_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso54_tr",
});
pub const u8g2_font_logisoso54_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso54_tn",
});
pub const u8g2_font_logisoso58_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso58_tf",
});
pub const u8g2_font_logisoso58_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso58_tr",
});
pub const u8g2_font_logisoso58_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso58_tn",
});
pub const u8g2_font_logisoso62_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso62_tn",
});
pub const u8g2_font_logisoso78_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso78_tn",
});
pub const u8g2_font_logisoso92_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_logisoso92_tn",
});
pub const u8g2_font_gulim11_t_korean1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_gulim11_t_korean1",
});
pub const u8g2_font_gulim11_t_korean2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_gulim11_t_korean2",
});
pub const u8g2_font_gulim12_t_korean1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_gulim12_t_korean1",
});
pub const u8g2_font_gulim12_t_korean2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_gulim12_t_korean2",
});
pub const u8g2_font_gulim14_t_korean1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_gulim14_t_korean1",
});
pub const u8g2_font_gulim14_t_korean2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_gulim14_t_korean2",
});
pub const u8g2_font_gulim16_t_korean1: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_gulim16_t_korean1",
});
pub const u8g2_font_gulim16_t_korean2: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_gulim16_t_korean2",
});
pub const u8g2_font_pressstart2p_8f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pressstart2p_8f",
});
pub const u8g2_font_pressstart2p_8r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pressstart2p_8r",
});
pub const u8g2_font_pressstart2p_8n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pressstart2p_8n",
});
pub const u8g2_font_pressstart2p_8u: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pressstart2p_8u",
});
pub const u8g2_font_pcsenior_8f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pcsenior_8f",
});
pub const u8g2_font_pcsenior_8r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pcsenior_8r",
});
pub const u8g2_font_pcsenior_8n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pcsenior_8n",
});
pub const u8g2_font_pcsenior_8u: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pcsenior_8u",
});
pub const u8g2_font_pxplusibmcgathin_8f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplusibmcgathin_8f",
});
pub const u8g2_font_pxplusibmcgathin_8r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplusibmcgathin_8r",
});
pub const u8g2_font_pxplusibmcgathin_8n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplusibmcgathin_8n",
});
pub const u8g2_font_pxplusibmcgathin_8u: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplusibmcgathin_8u",
});
pub const u8g2_font_pxplusibmcga_8f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplusibmcga_8f",
});
pub const u8g2_font_pxplusibmcga_8r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplusibmcga_8r",
});
pub const u8g2_font_pxplusibmcga_8n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplusibmcga_8n",
});
pub const u8g2_font_pxplusibmcga_8u: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplusibmcga_8u",
});
pub const u8g2_font_pxplustandynewtv_8f: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplustandynewtv_8f",
});
pub const u8g2_font_pxplustandynewtv_8r: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplustandynewtv_8r",
});
pub const u8g2_font_pxplustandynewtv_8n: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplustandynewtv_8n",
});
pub const u8g2_font_pxplustandynewtv_8u: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplustandynewtv_8u",
});
pub const u8g2_font_pxplustandynewtv_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplustandynewtv_t_all",
});
pub const u8g2_font_pxplustandynewtv_8_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplustandynewtv_8_all",
});
pub const u8g2_font_pxplusibmvga9_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplusibmvga9_tf",
});
pub const u8g2_font_pxplusibmvga9_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplusibmvga9_tr",
});
pub const u8g2_font_pxplusibmvga9_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplusibmvga9_tn",
});
pub const u8g2_font_pxplusibmvga9_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplusibmvga9_mf",
});
pub const u8g2_font_pxplusibmvga9_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplusibmvga9_mr",
});
pub const u8g2_font_pxplusibmvga9_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplusibmvga9_mn",
});
pub const u8g2_font_pxplusibmvga9_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplusibmvga9_t_all",
});
pub const u8g2_font_pxplusibmvga9_m_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplusibmvga9_m_all",
});
pub const u8g2_font_pxplusibmvga8_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplusibmvga8_tf",
});
pub const u8g2_font_pxplusibmvga8_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplusibmvga8_tr",
});
pub const u8g2_font_pxplusibmvga8_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplusibmvga8_tn",
});
pub const u8g2_font_pxplusibmvga8_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplusibmvga8_mf",
});
pub const u8g2_font_pxplusibmvga8_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplusibmvga8_mr",
});
pub const u8g2_font_pxplusibmvga8_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplusibmvga8_mn",
});
pub const u8g2_font_pxplusibmvga8_t_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplusibmvga8_t_all",
});
pub const u8g2_font_pxplusibmvga8_m_all: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_pxplusibmvga8_m_all",
});
pub const u8g2_font_px437wyse700a_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_px437wyse700a_tf",
});
pub const u8g2_font_px437wyse700a_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_px437wyse700a_tr",
});
pub const u8g2_font_px437wyse700a_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_px437wyse700a_tn",
});
pub const u8g2_font_px437wyse700a_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_px437wyse700a_mf",
});
pub const u8g2_font_px437wyse700a_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_px437wyse700a_mr",
});
pub const u8g2_font_px437wyse700a_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_px437wyse700a_mn",
});
pub const u8g2_font_px437wyse700b_tf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_px437wyse700b_tf",
});
pub const u8g2_font_px437wyse700b_tr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_px437wyse700b_tr",
});
pub const u8g2_font_px437wyse700b_tn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_px437wyse700b_tn",
});
pub const u8g2_font_px437wyse700b_mf: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_px437wyse700b_mf",
});
pub const u8g2_font_px437wyse700b_mr: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_px437wyse700b_mr",
});
pub const u8g2_font_px437wyse700b_mn: [*c]const u8 = @extern([*c]const u8, .{
    .name = "u8g2_font_px437wyse700b_mn",
});
pub extern fn u8x8_byte_microzig_i2c(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8x8_gpio_and_delay_microzig(u8x8: [*c]u8x8_t, msg: u8, arg_int: u8, arg_ptr: ?*anyopaque) u8;
pub extern fn u8g2_microzig_draw_hello() void;
pub extern fn u8g2_microzig_draw_text(x: u8, baseline_y: u8, text: [*c]const u8) void;
pub extern fn u8g2_microzig_draw_dashboard(temperature: u8, humidity: u8, status: u8) void;
pub const __llvm__ = @as(c_int, 1);
pub const __clang__ = @as(c_int, 1);
pub const __clang_major__ = @as(c_int, 20);
pub const __clang_minor__ = @as(c_int, 1);
pub const __clang_patchlevel__ = @as(c_int, 2);
pub const __clang_version__ = "20.1.2 (https://github.com/ziglang/zig-bootstrap 7ef74e656cf8ddbd6bf891a8475892aa1afa6891)";
pub const __GNUC__ = @as(c_int, 4);
pub const __GNUC_MINOR__ = @as(c_int, 2);
pub const __GNUC_PATCHLEVEL__ = @as(c_int, 1);
pub const __GXX_ABI_VERSION = @as(c_int, 1002);
pub const __ATOMIC_RELAXED = @as(c_int, 0);
pub const __ATOMIC_CONSUME = @as(c_int, 1);
pub const __ATOMIC_ACQUIRE = @as(c_int, 2);
pub const __ATOMIC_RELEASE = @as(c_int, 3);
pub const __ATOMIC_ACQ_REL = @as(c_int, 4);
pub const __ATOMIC_SEQ_CST = @as(c_int, 5);
pub const __MEMORY_SCOPE_SYSTEM = @as(c_int, 0);
pub const __MEMORY_SCOPE_DEVICE = @as(c_int, 1);
pub const __MEMORY_SCOPE_WRKGRP = @as(c_int, 2);
pub const __MEMORY_SCOPE_WVFRNT = @as(c_int, 3);
pub const __MEMORY_SCOPE_SINGLE = @as(c_int, 4);
pub const __OPENCL_MEMORY_SCOPE_WORK_ITEM = @as(c_int, 0);
pub const __OPENCL_MEMORY_SCOPE_WORK_GROUP = @as(c_int, 1);
pub const __OPENCL_MEMORY_SCOPE_DEVICE = @as(c_int, 2);
pub const __OPENCL_MEMORY_SCOPE_ALL_SVM_DEVICES = @as(c_int, 3);
pub const __OPENCL_MEMORY_SCOPE_SUB_GROUP = @as(c_int, 4);
pub const __FPCLASS_SNAN = @as(c_int, 0x0001);
pub const __FPCLASS_QNAN = @as(c_int, 0x0002);
pub const __FPCLASS_NEGINF = @as(c_int, 0x0004);
pub const __FPCLASS_NEGNORMAL = @as(c_int, 0x0008);
pub const __FPCLASS_NEGSUBNORMAL = @as(c_int, 0x0010);
pub const __FPCLASS_NEGZERO = @as(c_int, 0x0020);
pub const __FPCLASS_POSZERO = @as(c_int, 0x0040);
pub const __FPCLASS_POSSUBNORMAL = @as(c_int, 0x0080);
pub const __FPCLASS_POSNORMAL = @as(c_int, 0x0100);
pub const __FPCLASS_POSINF = @as(c_int, 0x0200);
pub const __PRAGMA_REDEFINE_EXTNAME = @as(c_int, 1);
pub const __VERSION__ = "Clang 20.1.2 (https://github.com/ziglang/zig-bootstrap 7ef74e656cf8ddbd6bf891a8475892aa1afa6891)";
pub const __OBJC_BOOL_IS_BOOL = @as(c_int, 0);
pub const __CONSTANT_CFSTRINGS__ = @as(c_int, 1);
pub const __clang_literal_encoding__ = "UTF-8";
pub const __clang_wide_literal_encoding__ = "UTF-32";
pub const __OPTIMIZE__ = @as(c_int, 1);
pub const __OPTIMIZE_SIZE__ = @as(c_int, 1);
pub const __ORDER_LITTLE_ENDIAN__ = @as(c_int, 1234);
pub const __ORDER_BIG_ENDIAN__ = @as(c_int, 4321);
pub const __ORDER_PDP_ENDIAN__ = @as(c_int, 3412);
pub const __BYTE_ORDER__ = __ORDER_LITTLE_ENDIAN__;
pub const __LITTLE_ENDIAN__ = @as(c_int, 1);
pub const _ILP32 = @as(c_int, 1);
pub const __ILP32__ = @as(c_int, 1);
pub const __CHAR_BIT__ = @as(c_int, 8);
pub const __BOOL_WIDTH__ = @as(c_int, 1);
pub const __SHRT_WIDTH__ = @as(c_int, 16);
pub const __INT_WIDTH__ = @as(c_int, 32);
pub const __LONG_WIDTH__ = @as(c_int, 32);
pub const __LLONG_WIDTH__ = @as(c_int, 64);
pub const __BITINT_MAXWIDTH__ = @as(c_int, 128);
pub const __SCHAR_MAX__ = @as(c_int, 127);
pub const __SHRT_MAX__ = @as(c_int, 32767);
pub const __INT_MAX__ = @import("std").zig.c_translation.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __LONG_MAX__ = @as(c_long, 2147483647);
pub const __LONG_LONG_MAX__ = @as(c_longlong, 9223372036854775807);
pub const __WCHAR_MAX__ = @import("std").zig.c_translation.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const __WCHAR_WIDTH__ = @as(c_int, 32);
pub const __WINT_MAX__ = @import("std").zig.c_translation.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __WINT_WIDTH__ = @as(c_int, 32);
pub const __INTMAX_MAX__ = @as(c_longlong, 9223372036854775807);
pub const __INTMAX_WIDTH__ = @as(c_int, 64);
pub const __SIZE_MAX__ = @import("std").zig.c_translation.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const __SIZE_WIDTH__ = @as(c_int, 32);
pub const __UINTMAX_MAX__ = @as(c_ulonglong, 18446744073709551615);
pub const __UINTMAX_WIDTH__ = @as(c_int, 64);
pub const __PTRDIFF_MAX__ = @import("std").zig.c_translation.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __PTRDIFF_WIDTH__ = @as(c_int, 32);
pub const __INTPTR_MAX__ = @import("std").zig.c_translation.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __INTPTR_WIDTH__ = @as(c_int, 32);
pub const __UINTPTR_MAX__ = @import("std").zig.c_translation.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const __UINTPTR_WIDTH__ = @as(c_int, 32);
pub const __SIZEOF_DOUBLE__ = @as(c_int, 8);
pub const __SIZEOF_FLOAT__ = @as(c_int, 4);
pub const __SIZEOF_INT__ = @as(c_int, 4);
pub const __SIZEOF_LONG__ = @as(c_int, 4);
pub const __SIZEOF_LONG_DOUBLE__ = @as(c_int, 8);
pub const __SIZEOF_LONG_LONG__ = @as(c_int, 8);
pub const __SIZEOF_POINTER__ = @as(c_int, 4);
pub const __SIZEOF_SHORT__ = @as(c_int, 2);
pub const __SIZEOF_PTRDIFF_T__ = @as(c_int, 4);
pub const __SIZEOF_SIZE_T__ = @as(c_int, 4);
pub const __SIZEOF_WCHAR_T__ = @as(c_int, 4);
pub const __SIZEOF_WINT_T__ = @as(c_int, 4);
pub const __INTMAX_TYPE__ = c_longlong;
pub const __INTMAX_FMTd__ = "lld";
pub const __INTMAX_FMTi__ = "lli";
pub const __INTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `LL`");
// (no file):96:9
pub const __INTMAX_C = @import("std").zig.c_translation.Macros.LL_SUFFIX;
pub const __UINTMAX_TYPE__ = c_ulonglong;
pub const __UINTMAX_FMTo__ = "llo";
pub const __UINTMAX_FMTu__ = "llu";
pub const __UINTMAX_FMTx__ = "llx";
pub const __UINTMAX_FMTX__ = "llX";
pub const __UINTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `ULL`");
// (no file):103:9
pub const __UINTMAX_C = @import("std").zig.c_translation.Macros.ULL_SUFFIX;
pub const __PTRDIFF_TYPE__ = c_int;
pub const __PTRDIFF_FMTd__ = "d";
pub const __PTRDIFF_FMTi__ = "i";
pub const __INTPTR_TYPE__ = c_int;
pub const __INTPTR_FMTd__ = "d";
pub const __INTPTR_FMTi__ = "i";
pub const __SIZE_TYPE__ = c_uint;
pub const __SIZE_FMTo__ = "o";
pub const __SIZE_FMTu__ = "u";
pub const __SIZE_FMTx__ = "x";
pub const __SIZE_FMTX__ = "X";
pub const __WCHAR_TYPE__ = c_uint;
pub const __WINT_TYPE__ = c_int;
pub const __SIG_ATOMIC_MAX__ = @import("std").zig.c_translation.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __SIG_ATOMIC_WIDTH__ = @as(c_int, 32);
pub const __CHAR16_TYPE__ = c_ushort;
pub const __CHAR32_TYPE__ = c_uint;
pub const __UINTPTR_TYPE__ = c_uint;
pub const __UINTPTR_FMTo__ = "o";
pub const __UINTPTR_FMTu__ = "u";
pub const __UINTPTR_FMTx__ = "x";
pub const __UINTPTR_FMTX__ = "X";
pub const __FLT16_DENORM_MIN__ = @as(f16, 5.9604644775390625e-8);
pub const __FLT16_NORM_MAX__ = @as(f16, 6.5504e+4);
pub const __FLT16_HAS_DENORM__ = @as(c_int, 1);
pub const __FLT16_DIG__ = @as(c_int, 3);
pub const __FLT16_DECIMAL_DIG__ = @as(c_int, 5);
pub const __FLT16_EPSILON__ = @as(f16, 9.765625e-4);
pub const __FLT16_HAS_INFINITY__ = @as(c_int, 1);
pub const __FLT16_HAS_QUIET_NAN__ = @as(c_int, 1);
pub const __FLT16_MANT_DIG__ = @as(c_int, 11);
pub const __FLT16_MAX_10_EXP__ = @as(c_int, 4);
pub const __FLT16_MAX_EXP__ = @as(c_int, 16);
pub const __FLT16_MAX__ = @as(f16, 6.5504e+4);
pub const __FLT16_MIN_10_EXP__ = -@as(c_int, 4);
pub const __FLT16_MIN_EXP__ = -@as(c_int, 13);
pub const __FLT16_MIN__ = @as(f16, 6.103515625e-5);
pub const __FLT_DENORM_MIN__ = @as(f32, 1.40129846e-45);
pub const __FLT_NORM_MAX__ = @as(f32, 3.40282347e+38);
pub const __FLT_HAS_DENORM__ = @as(c_int, 1);
pub const __FLT_DIG__ = @as(c_int, 6);
pub const __FLT_DECIMAL_DIG__ = @as(c_int, 9);
pub const __FLT_EPSILON__ = @as(f32, 1.19209290e-7);
pub const __FLT_HAS_INFINITY__ = @as(c_int, 1);
pub const __FLT_HAS_QUIET_NAN__ = @as(c_int, 1);
pub const __FLT_MANT_DIG__ = @as(c_int, 24);
pub const __FLT_MAX_10_EXP__ = @as(c_int, 38);
pub const __FLT_MAX_EXP__ = @as(c_int, 128);
pub const __FLT_MAX__ = @as(f32, 3.40282347e+38);
pub const __FLT_MIN_10_EXP__ = -@as(c_int, 37);
pub const __FLT_MIN_EXP__ = -@as(c_int, 125);
pub const __FLT_MIN__ = @as(f32, 1.17549435e-38);
pub const __DBL_DENORM_MIN__ = @as(f64, 4.9406564584124654e-324);
pub const __DBL_NORM_MAX__ = @as(f64, 1.7976931348623157e+308);
pub const __DBL_HAS_DENORM__ = @as(c_int, 1);
pub const __DBL_DIG__ = @as(c_int, 15);
pub const __DBL_DECIMAL_DIG__ = @as(c_int, 17);
pub const __DBL_EPSILON__ = @as(f64, 2.2204460492503131e-16);
pub const __DBL_HAS_INFINITY__ = @as(c_int, 1);
pub const __DBL_HAS_QUIET_NAN__ = @as(c_int, 1);
pub const __DBL_MANT_DIG__ = @as(c_int, 53);
pub const __DBL_MAX_10_EXP__ = @as(c_int, 308);
pub const __DBL_MAX_EXP__ = @as(c_int, 1024);
pub const __DBL_MAX__ = @as(f64, 1.7976931348623157e+308);
pub const __DBL_MIN_10_EXP__ = -@as(c_int, 307);
pub const __DBL_MIN_EXP__ = -@as(c_int, 1021);
pub const __DBL_MIN__ = @as(f64, 2.2250738585072014e-308);
pub const __LDBL_DENORM_MIN__ = @as(c_longdouble, 4.9406564584124654e-324);
pub const __LDBL_NORM_MAX__ = @as(c_longdouble, 1.7976931348623157e+308);
pub const __LDBL_HAS_DENORM__ = @as(c_int, 1);
pub const __LDBL_DIG__ = @as(c_int, 15);
pub const __LDBL_DECIMAL_DIG__ = @as(c_int, 17);
pub const __LDBL_EPSILON__ = @as(c_longdouble, 2.2204460492503131e-16);
pub const __LDBL_HAS_INFINITY__ = @as(c_int, 1);
pub const __LDBL_HAS_QUIET_NAN__ = @as(c_int, 1);
pub const __LDBL_MANT_DIG__ = @as(c_int, 53);
pub const __LDBL_MAX_10_EXP__ = @as(c_int, 308);
pub const __LDBL_MAX_EXP__ = @as(c_int, 1024);
pub const __LDBL_MAX__ = @as(c_longdouble, 1.7976931348623157e+308);
pub const __LDBL_MIN_10_EXP__ = -@as(c_int, 307);
pub const __LDBL_MIN_EXP__ = -@as(c_int, 1021);
pub const __LDBL_MIN__ = @as(c_longdouble, 2.2250738585072014e-308);
pub const __POINTER_WIDTH__ = @as(c_int, 32);
pub const __BIGGEST_ALIGNMENT__ = @as(c_int, 8);
pub const __CHAR_UNSIGNED__ = @as(c_int, 1);
pub const __WCHAR_UNSIGNED__ = @as(c_int, 1);
pub const __INT8_TYPE__ = i8;
pub const __INT8_FMTd__ = "hhd";
pub const __INT8_FMTi__ = "hhi";
pub const __INT8_C_SUFFIX__ = "";
pub inline fn __INT8_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT16_TYPE__ = c_short;
pub const __INT16_FMTd__ = "hd";
pub const __INT16_FMTi__ = "hi";
pub const __INT16_C_SUFFIX__ = "";
pub inline fn __INT16_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT32_TYPE__ = c_int;
pub const __INT32_FMTd__ = "d";
pub const __INT32_FMTi__ = "i";
pub const __INT32_C_SUFFIX__ = "";
pub inline fn __INT32_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT64_TYPE__ = c_longlong;
pub const __INT64_FMTd__ = "lld";
pub const __INT64_FMTi__ = "lli";
pub const __INT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `LL`");
// (no file):209:9
pub const __INT64_C = @import("std").zig.c_translation.Macros.LL_SUFFIX;
pub const __UINT8_TYPE__ = u8;
pub const __UINT8_FMTo__ = "hho";
pub const __UINT8_FMTu__ = "hhu";
pub const __UINT8_FMTx__ = "hhx";
pub const __UINT8_FMTX__ = "hhX";
pub const __UINT8_C_SUFFIX__ = "";
pub inline fn __UINT8_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __UINT8_MAX__ = @as(c_int, 255);
pub const __INT8_MAX__ = @as(c_int, 127);
pub const __UINT16_TYPE__ = c_ushort;
pub const __UINT16_FMTo__ = "ho";
pub const __UINT16_FMTu__ = "hu";
pub const __UINT16_FMTx__ = "hx";
pub const __UINT16_FMTX__ = "hX";
pub const __UINT16_C_SUFFIX__ = "";
pub inline fn __UINT16_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __UINT16_MAX__ = @import("std").zig.c_translation.promoteIntLiteral(c_int, 65535, .decimal);
pub const __INT16_MAX__ = @as(c_int, 32767);
pub const __UINT32_TYPE__ = c_uint;
pub const __UINT32_FMTo__ = "o";
pub const __UINT32_FMTu__ = "u";
pub const __UINT32_FMTx__ = "x";
pub const __UINT32_FMTX__ = "X";
pub const __UINT32_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `U`");
// (no file):234:9
pub const __UINT32_C = @import("std").zig.c_translation.Macros.U_SUFFIX;
pub const __UINT32_MAX__ = @import("std").zig.c_translation.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const __INT32_MAX__ = @import("std").zig.c_translation.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __UINT64_TYPE__ = c_ulonglong;
pub const __UINT64_FMTo__ = "llo";
pub const __UINT64_FMTu__ = "llu";
pub const __UINT64_FMTx__ = "llx";
pub const __UINT64_FMTX__ = "llX";
pub const __UINT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `ULL`");
// (no file):243:9
pub const __UINT64_C = @import("std").zig.c_translation.Macros.ULL_SUFFIX;
pub const __UINT64_MAX__ = @as(c_ulonglong, 18446744073709551615);
pub const __INT64_MAX__ = @as(c_longlong, 9223372036854775807);
pub const __INT_LEAST8_TYPE__ = i8;
pub const __INT_LEAST8_MAX__ = @as(c_int, 127);
pub const __INT_LEAST8_WIDTH__ = @as(c_int, 8);
pub const __INT_LEAST8_FMTd__ = "hhd";
pub const __INT_LEAST8_FMTi__ = "hhi";
pub const __UINT_LEAST8_TYPE__ = u8;
pub const __UINT_LEAST8_MAX__ = @as(c_int, 255);
pub const __UINT_LEAST8_FMTo__ = "hho";
pub const __UINT_LEAST8_FMTu__ = "hhu";
pub const __UINT_LEAST8_FMTx__ = "hhx";
pub const __UINT_LEAST8_FMTX__ = "hhX";
pub const __INT_LEAST16_TYPE__ = c_short;
pub const __INT_LEAST16_MAX__ = @as(c_int, 32767);
pub const __INT_LEAST16_WIDTH__ = @as(c_int, 16);
pub const __INT_LEAST16_FMTd__ = "hd";
pub const __INT_LEAST16_FMTi__ = "hi";
pub const __UINT_LEAST16_TYPE__ = c_ushort;
pub const __UINT_LEAST16_MAX__ = @import("std").zig.c_translation.promoteIntLiteral(c_int, 65535, .decimal);
pub const __UINT_LEAST16_FMTo__ = "ho";
pub const __UINT_LEAST16_FMTu__ = "hu";
pub const __UINT_LEAST16_FMTx__ = "hx";
pub const __UINT_LEAST16_FMTX__ = "hX";
pub const __INT_LEAST32_TYPE__ = c_int;
pub const __INT_LEAST32_MAX__ = @import("std").zig.c_translation.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __INT_LEAST32_WIDTH__ = @as(c_int, 32);
pub const __INT_LEAST32_FMTd__ = "d";
pub const __INT_LEAST32_FMTi__ = "i";
pub const __UINT_LEAST32_TYPE__ = c_uint;
pub const __UINT_LEAST32_MAX__ = @import("std").zig.c_translation.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const __UINT_LEAST32_FMTo__ = "o";
pub const __UINT_LEAST32_FMTu__ = "u";
pub const __UINT_LEAST32_FMTx__ = "x";
pub const __UINT_LEAST32_FMTX__ = "X";
pub const __INT_LEAST64_TYPE__ = c_longlong;
pub const __INT_LEAST64_MAX__ = @as(c_longlong, 9223372036854775807);
pub const __INT_LEAST64_WIDTH__ = @as(c_int, 64);
pub const __INT_LEAST64_FMTd__ = "lld";
pub const __INT_LEAST64_FMTi__ = "lli";
pub const __UINT_LEAST64_TYPE__ = c_ulonglong;
pub const __UINT_LEAST64_MAX__ = @as(c_ulonglong, 18446744073709551615);
pub const __UINT_LEAST64_FMTo__ = "llo";
pub const __UINT_LEAST64_FMTu__ = "llu";
pub const __UINT_LEAST64_FMTx__ = "llx";
pub const __UINT_LEAST64_FMTX__ = "llX";
pub const __INT_FAST8_TYPE__ = i8;
pub const __INT_FAST8_MAX__ = @as(c_int, 127);
pub const __INT_FAST8_WIDTH__ = @as(c_int, 8);
pub const __INT_FAST8_FMTd__ = "hhd";
pub const __INT_FAST8_FMTi__ = "hhi";
pub const __UINT_FAST8_TYPE__ = u8;
pub const __UINT_FAST8_MAX__ = @as(c_int, 255);
pub const __UINT_FAST8_FMTo__ = "hho";
pub const __UINT_FAST8_FMTu__ = "hhu";
pub const __UINT_FAST8_FMTx__ = "hhx";
pub const __UINT_FAST8_FMTX__ = "hhX";
pub const __INT_FAST16_TYPE__ = c_short;
pub const __INT_FAST16_MAX__ = @as(c_int, 32767);
pub const __INT_FAST16_WIDTH__ = @as(c_int, 16);
pub const __INT_FAST16_FMTd__ = "hd";
pub const __INT_FAST16_FMTi__ = "hi";
pub const __UINT_FAST16_TYPE__ = c_ushort;
pub const __UINT_FAST16_MAX__ = @import("std").zig.c_translation.promoteIntLiteral(c_int, 65535, .decimal);
pub const __UINT_FAST16_FMTo__ = "ho";
pub const __UINT_FAST16_FMTu__ = "hu";
pub const __UINT_FAST16_FMTx__ = "hx";
pub const __UINT_FAST16_FMTX__ = "hX";
pub const __INT_FAST32_TYPE__ = c_int;
pub const __INT_FAST32_MAX__ = @import("std").zig.c_translation.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __INT_FAST32_WIDTH__ = @as(c_int, 32);
pub const __INT_FAST32_FMTd__ = "d";
pub const __INT_FAST32_FMTi__ = "i";
pub const __UINT_FAST32_TYPE__ = c_uint;
pub const __UINT_FAST32_MAX__ = @import("std").zig.c_translation.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const __UINT_FAST32_FMTo__ = "o";
pub const __UINT_FAST32_FMTu__ = "u";
pub const __UINT_FAST32_FMTx__ = "x";
pub const __UINT_FAST32_FMTX__ = "X";
pub const __INT_FAST64_TYPE__ = c_longlong;
pub const __INT_FAST64_MAX__ = @as(c_longlong, 9223372036854775807);
pub const __INT_FAST64_WIDTH__ = @as(c_int, 64);
pub const __INT_FAST64_FMTd__ = "lld";
pub const __INT_FAST64_FMTi__ = "lli";
pub const __UINT_FAST64_TYPE__ = c_ulonglong;
pub const __UINT_FAST64_MAX__ = @as(c_ulonglong, 18446744073709551615);
pub const __UINT_FAST64_FMTo__ = "llo";
pub const __UINT_FAST64_FMTu__ = "llu";
pub const __UINT_FAST64_FMTx__ = "llx";
pub const __UINT_FAST64_FMTX__ = "llX";
pub const __USER_LABEL_PREFIX__ = "";
pub const __FINITE_MATH_ONLY__ = @as(c_int, 0);
pub const __GNUC_STDC_INLINE__ = @as(c_int, 1);
pub const __GCC_ATOMIC_TEST_AND_SET_TRUEVAL = @as(c_int, 1);
pub const __GCC_DESTRUCTIVE_SIZE = @as(c_int, 64);
pub const __GCC_CONSTRUCTIVE_SIZE = @as(c_int, 64);
pub const __CLANG_ATOMIC_BOOL_LOCK_FREE = @as(c_int, 2);
pub const __CLANG_ATOMIC_CHAR_LOCK_FREE = @as(c_int, 2);
pub const __CLANG_ATOMIC_CHAR16_T_LOCK_FREE = @as(c_int, 2);
pub const __CLANG_ATOMIC_CHAR32_T_LOCK_FREE = @as(c_int, 2);
pub const __CLANG_ATOMIC_WCHAR_T_LOCK_FREE = @as(c_int, 2);
pub const __CLANG_ATOMIC_SHORT_LOCK_FREE = @as(c_int, 2);
pub const __CLANG_ATOMIC_INT_LOCK_FREE = @as(c_int, 2);
pub const __CLANG_ATOMIC_LONG_LOCK_FREE = @as(c_int, 2);
pub const __CLANG_ATOMIC_LLONG_LOCK_FREE = @as(c_int, 1);
pub const __CLANG_ATOMIC_POINTER_LOCK_FREE = @as(c_int, 2);
pub const __GCC_ATOMIC_BOOL_LOCK_FREE = @as(c_int, 2);
pub const __GCC_ATOMIC_CHAR_LOCK_FREE = @as(c_int, 2);
pub const __GCC_ATOMIC_CHAR16_T_LOCK_FREE = @as(c_int, 2);
pub const __GCC_ATOMIC_CHAR32_T_LOCK_FREE = @as(c_int, 2);
pub const __GCC_ATOMIC_WCHAR_T_LOCK_FREE = @as(c_int, 2);
pub const __GCC_ATOMIC_SHORT_LOCK_FREE = @as(c_int, 2);
pub const __GCC_ATOMIC_INT_LOCK_FREE = @as(c_int, 2);
pub const __GCC_ATOMIC_LONG_LOCK_FREE = @as(c_int, 2);
pub const __GCC_ATOMIC_LLONG_LOCK_FREE = @as(c_int, 1);
pub const __GCC_ATOMIC_POINTER_LOCK_FREE = @as(c_int, 2);
pub const __FLT_RADIX__ = @as(c_int, 2);
pub const __DECIMAL_DIG__ = __LDBL_DECIMAL_DIG__;
pub const __ELF__ = @as(c_int, 1);
pub const __ARMEL__ = @as(c_int, 1);
pub const __arm = @as(c_int, 1);
pub const __arm__ = @as(c_int, 1);
pub const __REGISTER_PREFIX__ = "";
pub const __ARM_ARCH_7M__ = @as(c_int, 1);
pub const __ARM_ARCH = @as(c_int, 7);
pub const __ARM_ARCH_ISA_THUMB = @as(c_int, 2);
pub const __ARM_32BIT_STATE = @as(c_int, 1);
pub const __ARM_ARCH_PROFILE = 'M';
pub const __ARM_FEATURE_UNALIGNED = @as(c_int, 1);
pub const __ARM_FEATURE_LDREX = @as(c_int, 0x7);
pub const __ARM_FEATURE_CLZ = @as(c_int, 1);
pub const __ARM_ACLE = @as(c_int, 200);
pub const __ARM_FP16_FORMAT_IEEE = @as(c_int, 1);
pub const __ARM_FP16_ARGS = @as(c_int, 1);
pub const __THUMB_INTERWORK__ = @as(c_int, 1);
pub const __ARM_EABI__ = @as(c_int, 1);
pub const __ARM_PCS = @as(c_int, 1);
pub const __SOFTFP__ = @as(c_int, 1);
pub const __ARM_FEATURE_COPROC = @as(c_int, 0xf);
pub const __THUMBEL__ = @as(c_int, 1);
pub const __thumb__ = @as(c_int, 1);
pub const __thumb2__ = @as(c_int, 1);
pub const __ARM_FEATURE_IDIV = @as(c_int, 1);
pub const __ARM_ARCH_EXT_IDIV__ = @as(c_int, 1);
pub const __APCS_32__ = @as(c_int, 1);
pub const __VFP_FP__ = @as(c_int, 1);
pub const __ARM_SIZEOF_WCHAR_T = @as(c_int, 4);
pub const __ARM_SIZEOF_MINIMAL_ENUM = @as(c_int, 4);
pub const __GCC_HAVE_SYNC_COMPARE_AND_SWAP_1 = @as(c_int, 1);
pub const __GCC_HAVE_SYNC_COMPARE_AND_SWAP_2 = @as(c_int, 1);
pub const __GCC_HAVE_SYNC_COMPARE_AND_SWAP_4 = @as(c_int, 1);
pub const __GCC_HAVE_SYNC_COMPARE_AND_SWAP_8 = @as(c_int, 1);
pub const __ARM_FEATURE_SAT = @as(c_int, 1);
pub const __ARM_FEATURE_QBIT = @as(c_int, 1);
pub const __STDC__ = @as(c_int, 1);
pub const __STDC_HOSTED__ = @as(c_int, 0);
pub const __STDC_VERSION__ = @as(c_long, 201710);
pub const __STDC_UTF_16__ = @as(c_int, 1);
pub const __STDC_UTF_32__ = @as(c_int, 1);
pub const __STDC_EMBED_NOT_FOUND__ = @as(c_int, 0);
pub const __STDC_EMBED_FOUND__ = @as(c_int, 1);
pub const __STDC_EMBED_EMPTY__ = @as(c_int, 2);
pub const NDEBUG = @as(c_int, 1);
pub const __GCC_HAVE_DWARF2_CFI_ASM = @as(c_int, 1);
pub const U8G2_MICROZIG_H = "";
pub const MICROZIG_C_STDINT_H = "";
pub const U8G2_H = "";
pub const U8X8_H = "";
pub const U8X8_WITH_SET_CONTRAST = "";
pub const __need___va_list = "";
pub const __need_va_list = "";
pub const __need_va_arg = "";
pub const __need___va_copy = "";
pub const __need_va_copy = "";
pub const __STDARG_H = "";
pub const __GNUC_VA_LIST = "";
pub const _VA_LIST = "";
pub const va_start = @compileError("unable to translate macro: undefined identifier `__builtin_va_start`");
// C:\Users\wenji\AppData\Local\Microsoft\WinGet\Packages\zig.zig_Microsoft.Winget.Source_8wekyb3d8bbwe\zig-x86_64-windows-0.15.2\lib\include/__stdarg_va_arg.h:17:9
pub const va_end = @compileError("unable to translate macro: undefined identifier `__builtin_va_end`");
// C:\Users\wenji\AppData\Local\Microsoft\WinGet\Packages\zig.zig_Microsoft.Winget.Source_8wekyb3d8bbwe\zig-x86_64-windows-0.15.2\lib\include/__stdarg_va_arg.h:19:9
pub const va_arg = @compileError("unable to translate C expr: unexpected token 'an identifier'");
// C:\Users\wenji\AppData\Local\Microsoft\WinGet\Packages\zig.zig_Microsoft.Winget.Source_8wekyb3d8bbwe\zig-x86_64-windows-0.15.2\lib\include/__stdarg_va_arg.h:20:9
pub const __va_copy = @compileError("unable to translate macro: undefined identifier `__builtin_va_copy`");
// C:\Users\wenji\AppData\Local\Microsoft\WinGet\Packages\zig.zig_Microsoft.Winget.Source_8wekyb3d8bbwe\zig-x86_64-windows-0.15.2\lib\include/__stdarg___va_copy.h:11:9
pub const va_copy = @compileError("unable to translate macro: undefined identifier `__builtin_va_copy`");
// C:\Users\wenji\AppData\Local\Microsoft\WinGet\Packages\zig.zig_Microsoft.Winget.Source_8wekyb3d8bbwe\zig-x86_64-windows-0.15.2\lib\include/__stdarg_va_copy.h:11:9
pub const MICROZIG_C_STDDEF_H = "";
pub const NULL = @import("std").zig.c_translation.cast(?*anyopaque, @as(c_int, 0));
pub const __CLANG_LIMITS_H = "";
pub const _GCC_LIMITS_H_ = "";
pub const SCHAR_MAX = __SCHAR_MAX__;
pub const SHRT_MAX = __SHRT_MAX__;
pub const INT_MAX = __INT_MAX__;
pub const LONG_MAX = __LONG_MAX__;
pub const SCHAR_MIN = -__SCHAR_MAX__ - @as(c_int, 1);
pub const SHRT_MIN = -__SHRT_MAX__ - @as(c_int, 1);
pub const INT_MIN = -__INT_MAX__ - @as(c_int, 1);
pub const LONG_MIN = -__LONG_MAX__ - @as(c_long, 1);
pub const UCHAR_MAX = (__SCHAR_MAX__ * @as(c_int, 2)) + @as(c_int, 1);
pub const USHRT_MAX = (__SHRT_MAX__ * @as(c_int, 2)) + @as(c_int, 1);
pub const UINT_MAX = (__INT_MAX__ * @as(c_uint, 2)) + @as(c_uint, 1);
pub const ULONG_MAX = (__LONG_MAX__ * @as(c_ulong, 2)) + @as(c_ulong, 1);
pub const MB_LEN_MAX = @as(c_int, 1);
pub const CHAR_BIT = __CHAR_BIT__;
pub const CHAR_MIN = @as(c_int, 0);
pub const CHAR_MAX = UCHAR_MAX;
pub const LLONG_MAX = __LONG_LONG_MAX__;
pub const LLONG_MIN = -__LONG_LONG_MAX__ - @as(c_longlong, 1);
pub const ULLONG_MAX = (__LONG_LONG_MAX__ * @as(c_ulonglong, 2)) + @as(c_ulonglong, 1);
pub const LONG_LONG_MAX = __LONG_LONG_MAX__;
pub const LONG_LONG_MIN = -__LONG_LONG_MAX__ - @as(c_longlong, 1);
pub const ULONG_LONG_MAX = (__LONG_LONG_MAX__ * @as(c_ulonglong, 2)) + @as(c_ulonglong, 1);
pub const U8X8_NOINLINE = @compileError("unable to translate macro: undefined identifier `noinline`");
// D:\Hardware\ZigScreen-microzig\..\..\ioc2microzig\u8g2-master\csrc/u8x8.h:145:11
pub const U8X8_SECTION = @compileError("unable to translate macro: undefined identifier `section`");
// D:\Hardware\ZigScreen-microzig\..\..\ioc2microzig\u8g2-master\csrc/u8x8.h:146:11
pub const U8X8_UNUSED = @compileError("unable to translate macro: undefined identifier `unused`");
// D:\Hardware\ZigScreen-microzig\..\..\ioc2microzig\u8g2-master\csrc/u8x8.h:147:11
pub const U8X8_FONT_SECTION = @compileError("unable to translate C expr: unexpected token ''");
// D:\Hardware\ZigScreen-microzig\..\..\ioc2microzig\u8g2-master\csrc/u8x8.h:170:11
pub const u8x8_pgm_read = @compileError("unable to translate C expr: unexpected token 'const'");
// D:\Hardware\ZigScreen-microzig\..\..\ioc2microzig\u8g2-master\csrc/u8x8.h:180:14
pub const U8X8_PROGMEM = "";
pub const U8X8_PIN_D0 = @as(c_int, 0);
pub const U8X8_PIN_SPI_CLOCK = @as(c_int, 0);
pub const U8X8_PIN_D1 = @as(c_int, 1);
pub const U8X8_PIN_SPI_DATA = @as(c_int, 1);
pub const U8X8_PIN_D2 = @as(c_int, 2);
pub const U8X8_PIN_D3 = @as(c_int, 3);
pub const U8X8_PIN_D4 = @as(c_int, 4);
pub const U8X8_PIN_D5 = @as(c_int, 5);
pub const U8X8_PIN_D6 = @as(c_int, 6);
pub const U8X8_PIN_D7 = @as(c_int, 7);
pub const U8X8_PIN_E = @as(c_int, 8);
pub const U8X8_PIN_CS = @as(c_int, 9);
pub const U8X8_PIN_DC = @as(c_int, 10);
pub const U8X8_PIN_RESET = @as(c_int, 11);
pub const U8X8_PIN_I2C_CLOCK = @as(c_int, 12);
pub const U8X8_PIN_I2C_DATA = @as(c_int, 13);
pub const U8X8_PIN_CS1 = @as(c_int, 14);
pub const U8X8_PIN_CS2 = @as(c_int, 15);
pub const U8X8_PIN_OUTPUT_CNT = @as(c_int, 16);
pub const U8X8_PIN_MENU_SELECT = @as(c_int, 16);
pub const U8X8_PIN_MENU_NEXT = @as(c_int, 17);
pub const U8X8_PIN_MENU_PREV = @as(c_int, 18);
pub const U8X8_PIN_MENU_HOME = @as(c_int, 19);
pub const U8X8_PIN_MENU_UP = @as(c_int, 20);
pub const U8X8_PIN_MENU_DOWN = @as(c_int, 21);
pub const U8X8_PIN_INPUT_CNT = @as(c_int, 6);
pub inline fn u8x8_GetCols(u8x8: anytype) @TypeOf(u8x8.*.display_info.*.tile_width) {
    _ = &u8x8;
    return u8x8.*.display_info.*.tile_width;
}
pub inline fn u8x8_GetRows(u8x8: anytype) @TypeOf(u8x8.*.display_info.*.tile_height) {
    _ = &u8x8;
    return u8x8.*.display_info.*.tile_height;
}
pub inline fn u8x8_GetI2CAddress(u8x8: anytype) @TypeOf(u8x8.*.i2c_address) {
    _ = &u8x8;
    return u8x8.*.i2c_address;
}
pub const u8x8_SetI2CAddress = @compileError("unable to translate C expr: expected ')' instead got '='");
// D:\Hardware\ZigScreen-microzig\..\..\ioc2microzig\u8g2-master\csrc/u8x8.h:383:9
pub const u8x8_SetGPIOResult = @compileError("unable to translate C expr: expected ')' instead got '='");
// D:\Hardware\ZigScreen-microzig\..\..\ioc2microzig\u8g2-master\csrc/u8x8.h:385:9
pub inline fn u8x8_GetSPIClockPhase(u8x8: anytype) @TypeOf(u8x8.*.display_info.*.spi_mode & @as(c_int, 0x01)) {
    _ = &u8x8;
    return u8x8.*.display_info.*.spi_mode & @as(c_int, 0x01);
}
pub inline fn u8x8_GetSPIClockPolarity(u8x8: anytype) @TypeOf((u8x8.*.display_info.*.spi_mode & @as(c_int, 0x02)) >> @as(c_int, 1)) {
    _ = &u8x8;
    return (u8x8.*.display_info.*.spi_mode & @as(c_int, 0x02)) >> @as(c_int, 1);
}
pub inline fn u8x8_GetSPIClockDefaultLevel(u8x8: anytype) @TypeOf((u8x8.*.display_info.*.spi_mode & @as(c_int, 0x02)) >> @as(c_int, 1)) {
    _ = &u8x8;
    return (u8x8.*.display_info.*.spi_mode & @as(c_int, 0x02)) >> @as(c_int, 1);
}
pub inline fn u8x8_GetFontCharWidth(u8x8: anytype) @TypeOf(u8x8_pgm_read(u8x8.*.font + @as(c_int, 2))) {
    _ = &u8x8;
    return u8x8_pgm_read(u8x8.*.font + @as(c_int, 2));
}
pub inline fn u8x8_GetFontCharHeight(u8x8: anytype) @TypeOf(u8x8_pgm_read(u8x8.*.font + @as(c_int, 3))) {
    _ = &u8x8;
    return u8x8_pgm_read(u8x8.*.font + @as(c_int, 3));
}
pub const U8X8_MSG_DISPLAY_SETUP_MEMORY = @as(c_int, 9);
pub const U8X8_MSG_DISPLAY_INIT = @as(c_int, 10);
pub const U8X8_MSG_DISPLAY_SET_POWER_SAVE = @as(c_int, 11);
pub const U8X8_MSG_DISPLAY_SET_FLIP_MODE = @as(c_int, 13);
pub const U8X8_MSG_DISPLAY_SET_CONTRAST = @as(c_int, 14);
pub const U8X8_MSG_DISPLAY_DRAW_TILE = @as(c_int, 15);
pub const U8X8_MSG_DISPLAY_REFRESH = @as(c_int, 16);
pub const U8X8_MSG_CAD_INIT = @as(c_int, 20);
pub const U8X8_MSG_CAD_SEND_CMD = @as(c_int, 21);
pub const U8X8_MSG_CAD_SEND_ARG = @as(c_int, 22);
pub const U8X8_MSG_CAD_SEND_DATA = @as(c_int, 23);
pub const U8X8_MSG_CAD_START_TRANSFER = @as(c_int, 24);
pub const U8X8_MSG_CAD_END_TRANSFER = @as(c_int, 25);
pub inline fn u8x8_cad_Init(u8x8: anytype) @TypeOf(u8x8.*.cad_cb(u8x8, U8X8_MSG_CAD_INIT, @as(c_int, 0), NULL)) {
    _ = &u8x8;
    return u8x8.*.cad_cb(u8x8, U8X8_MSG_CAD_INIT, @as(c_int, 0), NULL);
}
pub inline fn U8X8_C(c0: anytype) @TypeOf(c0) {
    _ = &c0;
    return blk: {
        _ = &U8X8_MSG_CAD_SEND_CMD;
        break :blk c0;
    };
}
pub inline fn U8X8_A(a0: anytype) @TypeOf(a0) {
    _ = &a0;
    return blk: {
        _ = &U8X8_MSG_CAD_SEND_ARG;
        break :blk a0;
    };
}
pub inline fn U8X8_CA(c0: anytype, a0: anytype) @TypeOf(a0) {
    _ = &c0;
    _ = &a0;
    return blk: {
        _ = &U8X8_MSG_CAD_SEND_CMD;
        _ = &c0;
        _ = &U8X8_MSG_CAD_SEND_ARG;
        break :blk a0;
    };
}
pub inline fn U8X8_CAA(c0: anytype, a0: anytype, a1: anytype) @TypeOf(a1) {
    _ = &c0;
    _ = &a0;
    _ = &a1;
    return blk: {
        _ = &U8X8_MSG_CAD_SEND_CMD;
        _ = &c0;
        _ = &U8X8_MSG_CAD_SEND_ARG;
        _ = &a0;
        _ = &U8X8_MSG_CAD_SEND_ARG;
        break :blk a1;
    };
}
pub inline fn U8X8_CCAA(c0: anytype, c1: anytype, a0: anytype, a1: anytype) @TypeOf(a1) {
    _ = &c0;
    _ = &c1;
    _ = &a0;
    _ = &a1;
    return blk: {
        _ = &U8X8_MSG_CAD_SEND_CMD;
        _ = &c0;
        _ = &U8X8_MSG_CAD_SEND_CMD;
        _ = &c1;
        _ = &U8X8_MSG_CAD_SEND_ARG;
        _ = &a0;
        _ = &U8X8_MSG_CAD_SEND_ARG;
        break :blk a1;
    };
}
pub inline fn U8X8_CAAA(c0: anytype, a0: anytype, a1: anytype, a2: anytype) @TypeOf(a2) {
    _ = &c0;
    _ = &a0;
    _ = &a1;
    _ = &a2;
    return blk: {
        _ = &U8X8_MSG_CAD_SEND_CMD;
        _ = &c0;
        _ = &U8X8_MSG_CAD_SEND_ARG;
        _ = &a0;
        _ = &U8X8_MSG_CAD_SEND_ARG;
        _ = &a1;
        _ = &U8X8_MSG_CAD_SEND_ARG;
        break :blk a2;
    };
}
pub inline fn U8X8_CAAAA(c0: anytype, a0: anytype, a1: anytype, a2: anytype, a3: anytype) @TypeOf(a3) {
    _ = &c0;
    _ = &a0;
    _ = &a1;
    _ = &a2;
    _ = &a3;
    return blk: {
        _ = &U8X8_MSG_CAD_SEND_CMD;
        _ = &c0;
        _ = &U8X8_MSG_CAD_SEND_ARG;
        _ = &a0;
        _ = &U8X8_MSG_CAD_SEND_ARG;
        _ = &a1;
        _ = &U8X8_MSG_CAD_SEND_ARG;
        _ = &a2;
        _ = &U8X8_MSG_CAD_SEND_ARG;
        break :blk a3;
    };
}
pub inline fn U8X8_AAC(a0: anytype, a1: anytype, c0: anytype) @TypeOf(c0) {
    _ = &a0;
    _ = &a1;
    _ = &c0;
    return blk: {
        _ = &U8X8_MSG_CAD_SEND_ARG;
        _ = &a0;
        _ = &U8X8_MSG_CAD_SEND_ARG;
        _ = &a1;
        _ = &U8X8_MSG_CAD_SEND_CMD;
        break :blk c0;
    };
}
pub inline fn U8X8_D1(d0: anytype) @TypeOf(d0) {
    _ = &d0;
    return blk: {
        _ = &U8X8_MSG_CAD_SEND_DATA;
        break :blk d0;
    };
}
pub inline fn U8X8_A4(a0: anytype, a1: anytype, a2: anytype, a3: anytype) @TypeOf(U8X8_A(a3)) {
    _ = &a0;
    _ = &a1;
    _ = &a2;
    _ = &a3;
    return blk: {
        _ = U8X8_A(a0);
        _ = U8X8_A(a1);
        _ = U8X8_A(a2);
        break :blk U8X8_A(a3);
    };
}
pub inline fn U8X8_A6(a0: anytype, a1: anytype, a2: anytype, a3: anytype, a4: anytype, a5: anytype) @TypeOf(U8X8_A(a5)) {
    _ = &a0;
    _ = &a1;
    _ = &a2;
    _ = &a3;
    _ = &a4;
    _ = &a5;
    return blk: {
        _ = U8X8_A(a0);
        _ = U8X8_A(a1);
        _ = U8X8_A(a2);
        _ = U8X8_A(a3);
        _ = U8X8_A(a4);
        break :blk U8X8_A(a5);
    };
}
pub inline fn U8X8_A8(a0: anytype, a1: anytype, a2: anytype, a3: anytype, a4: anytype, a5: anytype, a6: anytype, a7: anytype) @TypeOf(U8X8_A4(a4, a5, a6, a7)) {
    _ = &a0;
    _ = &a1;
    _ = &a2;
    _ = &a3;
    _ = &a4;
    _ = &a5;
    _ = &a6;
    _ = &a7;
    return blk: {
        _ = U8X8_A4(a0, a1, a2, a3);
        break :blk U8X8_A4(a4, a5, a6, a7);
    };
}
pub inline fn U8X8_START_TRANSFER() @TypeOf(U8X8_MSG_CAD_START_TRANSFER) {
    return U8X8_MSG_CAD_START_TRANSFER;
}
pub inline fn U8X8_END_TRANSFER() @TypeOf(U8X8_MSG_CAD_END_TRANSFER) {
    return U8X8_MSG_CAD_END_TRANSFER;
}
pub inline fn U8X8_DLY(m: anytype) @TypeOf(m) {
    _ = &m;
    return blk: {
        _ = @as(c_int, 0xfe);
        break :blk m;
    };
}
pub inline fn U8X8_END() @TypeOf(@as(c_int, 0xff)) {
    return @as(c_int, 0xff);
}
pub const U8X8_MSG_BYTE_INIT = U8X8_MSG_CAD_INIT;
pub const U8X8_MSG_BYTE_SET_DC = @as(c_int, 32);
pub const U8X8_MSG_BYTE_SEND = U8X8_MSG_CAD_SEND_DATA;
pub const U8X8_MSG_BYTE_START_TRANSFER = U8X8_MSG_CAD_START_TRANSFER;
pub const U8X8_MSG_BYTE_END_TRANSFER = U8X8_MSG_CAD_END_TRANSFER;
pub const U8X8_MSG_GPIO_AND_DELAY_INIT = @as(c_int, 40);
pub const U8X8_MSG_DELAY_MILLI = @as(c_int, 41);
pub const U8X8_MSG_DELAY_10MICRO = @as(c_int, 42);
pub const U8X8_MSG_DELAY_100NANO = @as(c_int, 43);
pub const U8X8_MSG_DELAY_NANO = @as(c_int, 44);
pub const U8X8_MSG_DELAY_I2C = @as(c_int, 45);
pub inline fn U8X8_MSG_GPIO(x: anytype) @TypeOf(@as(c_int, 64) + x) {
    _ = &x;
    return @as(c_int, 64) + x;
}
pub const U8X8_MSG_GPIO_D0 = U8X8_MSG_GPIO(U8X8_PIN_D0);
pub const U8X8_MSG_GPIO_SPI_CLOCK = U8X8_MSG_GPIO(U8X8_PIN_SPI_CLOCK);
pub const U8X8_MSG_GPIO_D1 = U8X8_MSG_GPIO(U8X8_PIN_D1);
pub const U8X8_MSG_GPIO_SPI_DATA = U8X8_MSG_GPIO(U8X8_PIN_SPI_DATA);
pub const U8X8_MSG_GPIO_D2 = U8X8_MSG_GPIO(U8X8_PIN_D2);
pub const U8X8_MSG_GPIO_D3 = U8X8_MSG_GPIO(U8X8_PIN_D3);
pub const U8X8_MSG_GPIO_D4 = U8X8_MSG_GPIO(U8X8_PIN_D4);
pub const U8X8_MSG_GPIO_D5 = U8X8_MSG_GPIO(U8X8_PIN_D5);
pub const U8X8_MSG_GPIO_D6 = U8X8_MSG_GPIO(U8X8_PIN_D6);
pub const U8X8_MSG_GPIO_D7 = U8X8_MSG_GPIO(U8X8_PIN_D7);
pub const U8X8_MSG_GPIO_E = U8X8_MSG_GPIO(U8X8_PIN_E);
pub const U8X8_MSG_GPIO_CS = U8X8_MSG_GPIO(U8X8_PIN_CS);
pub const U8X8_MSG_GPIO_DC = U8X8_MSG_GPIO(U8X8_PIN_DC);
pub const U8X8_MSG_GPIO_RESET = U8X8_MSG_GPIO(U8X8_PIN_RESET);
pub const U8X8_MSG_GPIO_I2C_CLOCK = U8X8_MSG_GPIO(U8X8_PIN_I2C_CLOCK);
pub const U8X8_MSG_GPIO_I2C_DATA = U8X8_MSG_GPIO(U8X8_PIN_I2C_DATA);
pub const U8X8_MSG_GPIO_CS1 = U8X8_MSG_GPIO(U8X8_PIN_CS1);
pub const U8X8_MSG_GPIO_CS2 = U8X8_MSG_GPIO(U8X8_PIN_CS2);
pub const U8X8_MSG_GPIO_MENU_SELECT = U8X8_MSG_GPIO(U8X8_PIN_MENU_SELECT);
pub const U8X8_MSG_GPIO_MENU_NEXT = U8X8_MSG_GPIO(U8X8_PIN_MENU_NEXT);
pub const U8X8_MSG_GPIO_MENU_PREV = U8X8_MSG_GPIO(U8X8_PIN_MENU_PREV);
pub const U8X8_MSG_GPIO_MENU_HOME = U8X8_MSG_GPIO(U8X8_PIN_MENU_HOME);
pub const U8X8_MSG_GPIO_MENU_UP = U8X8_MSG_GPIO(U8X8_PIN_MENU_UP);
pub const U8X8_MSG_GPIO_MENU_DOWN = U8X8_MSG_GPIO(U8X8_PIN_MENU_DOWN);
pub inline fn u8x8_gpio_Init(u8x8: anytype) @TypeOf(u8x8.*.gpio_and_delay_cb(u8x8, U8X8_MSG_GPIO_AND_DELAY_INIT, @as(c_int, 0), NULL)) {
    _ = &u8x8;
    return u8x8.*.gpio_and_delay_cb(u8x8, U8X8_MSG_GPIO_AND_DELAY_INIT, @as(c_int, 0), NULL);
}
pub inline fn u8x8_gpio_SetDC(u8x8: anytype, v: anytype) @TypeOf(u8x8_gpio_call(u8x8, U8X8_MSG_GPIO_DC, v)) {
    _ = &u8x8;
    _ = &v;
    return u8x8_gpio_call(u8x8, U8X8_MSG_GPIO_DC, v);
}
pub inline fn u8x8_gpio_SetCS(u8x8: anytype, v: anytype) @TypeOf(u8x8_gpio_call(u8x8, U8X8_MSG_GPIO_CS, v)) {
    _ = &u8x8;
    _ = &v;
    return u8x8_gpio_call(u8x8, U8X8_MSG_GPIO_CS, v);
}
pub inline fn u8x8_gpio_SetReset(u8x8: anytype, v: anytype) @TypeOf(u8x8_gpio_call(u8x8, U8X8_MSG_GPIO_RESET, v)) {
    _ = &u8x8;
    _ = &v;
    return u8x8_gpio_call(u8x8, U8X8_MSG_GPIO_RESET, v);
}
pub inline fn u8x8_gpio_SetSPIClock(u8x8: anytype, v: anytype) @TypeOf(u8x8_gpio_call(u8x8, U8X8_MSG_GPIO_SPI_CLOCK, v)) {
    _ = &u8x8;
    _ = &v;
    return u8x8_gpio_call(u8x8, U8X8_MSG_GPIO_SPI_CLOCK, v);
}
pub inline fn u8x8_gpio_SetSPIData(u8x8: anytype, v: anytype) @TypeOf(u8x8_gpio_call(u8x8, U8X8_MSG_GPIO_SPI_DATA, v)) {
    _ = &u8x8;
    _ = &v;
    return u8x8_gpio_call(u8x8, U8X8_MSG_GPIO_SPI_DATA, v);
}
pub inline fn u8x8_gpio_SetI2CClock(u8x8: anytype, v: anytype) @TypeOf(u8x8_gpio_call(u8x8, U8X8_MSG_GPIO_I2C_CLOCK, v)) {
    _ = &u8x8;
    _ = &v;
    return u8x8_gpio_call(u8x8, U8X8_MSG_GPIO_I2C_CLOCK, v);
}
pub inline fn u8x8_gpio_SetI2CData(u8x8: anytype, v: anytype) @TypeOf(u8x8_gpio_call(u8x8, U8X8_MSG_GPIO_I2C_DATA, v)) {
    _ = &u8x8;
    _ = &v;
    return u8x8_gpio_call(u8x8, U8X8_MSG_GPIO_I2C_DATA, v);
}
pub inline fn u8x8_gpio_Delay(u8x8: anytype, msg: anytype, dly: anytype) @TypeOf(u8x8_gpio_call(u8x8, msg, dly)) {
    _ = &u8x8;
    _ = &msg;
    _ = &dly;
    return u8x8_gpio_call(u8x8, msg, dly);
}
pub const u8x8_SetInverseFont = @compileError("unable to translate C expr: unexpected token '='");
// D:\Hardware\ZigScreen-microzig\..\..\ioc2microzig\u8g2-master\csrc/u8x8.h:1100:9
pub const U8G2_16BIT = "";
pub const U8G2_WITH_HVLINE_SPEED_OPTIMIZATION = "";
pub const U8G2_WITH_INTERSECTION = "";
pub const U8G2_WITH_CLIP_WINDOW_SUPPORT = "";
pub const U8G2_WITH_FONT_ROTATION = "";
pub const U8G2_WITH_UNICODE = "";
pub const U8G2_BALANCED_STR_WIDTH_CALCULATION = "";
pub const U8G2_NOINLINE = @compileError("unable to translate macro: undefined identifier `noinline`");
// D:\Hardware\ZigScreen-microzig\..\..\ioc2microzig\u8g2-master\csrc/u8g2.h:183:11
pub inline fn U8G2_FONT_SECTION(name: anytype) @TypeOf(U8X8_FONT_SECTION(name)) {
    _ = &name;
    return U8X8_FONT_SECTION(name);
}
pub const U8G2_USE_LARGE_FONTS = "";
pub inline fn u8g2_GetU8x8(u8g2: anytype) [*c]u8x8_t {
    _ = &u8g2;
    return @import("std").zig.c_translation.cast([*c]u8x8_t, u8g2);
}
pub const u8g2_SetAutoPageClear = @compileError("unable to translate C expr: expected ')' instead got '='");
// D:\Hardware\ZigScreen-microzig\..\..\ioc2microzig\u8g2-master\csrc/u8g2.h:397:9
pub inline fn u8g2_SetupDisplay(u8g2: anytype, display_cb: anytype, cad_cb: anytype, byte_cb: anytype, gpio_and_delay_cb: anytype) @TypeOf(u8x8_Setup(u8g2_GetU8x8(u8g2), display_cb, cad_cb, byte_cb, gpio_and_delay_cb)) {
    _ = &u8g2;
    _ = &display_cb;
    _ = &cad_cb;
    _ = &byte_cb;
    _ = &gpio_and_delay_cb;
    return u8x8_Setup(u8g2_GetU8x8(u8g2), display_cb, cad_cb, byte_cb, gpio_and_delay_cb);
}
pub inline fn u8g2_InitInterface(u8g2: anytype) @TypeOf(u8x8_InitInterface(u8g2_GetU8x8(u8g2))) {
    _ = &u8g2;
    return u8x8_InitInterface(u8g2_GetU8x8(u8g2));
}
pub inline fn u8g2_InitDisplay(u8g2: anytype) @TypeOf(u8x8_InitDisplay(u8g2_GetU8x8(u8g2))) {
    _ = &u8g2;
    return u8x8_InitDisplay(u8g2_GetU8x8(u8g2));
}
pub inline fn u8g2_SetPowerSave(u8g2: anytype, is_enable: anytype) @TypeOf(u8x8_SetPowerSave(u8g2_GetU8x8(u8g2), is_enable)) {
    _ = &u8g2;
    _ = &is_enable;
    return u8x8_SetPowerSave(u8g2_GetU8x8(u8g2), is_enable);
}
pub inline fn u8g2_SetFlipMode(u8g2: anytype, mode: anytype) @TypeOf(u8x8_SetFlipMode(u8g2_GetU8x8(u8g2), mode)) {
    _ = &u8g2;
    _ = &mode;
    return u8x8_SetFlipMode(u8g2_GetU8x8(u8g2), mode);
}
pub inline fn u8g2_SetContrast(u8g2: anytype, value: anytype) @TypeOf(u8x8_SetContrast(u8g2_GetU8x8(u8g2), value)) {
    _ = &u8g2;
    _ = &value;
    return u8x8_SetContrast(u8g2_GetU8x8(u8g2), value);
}
pub inline fn u8g2_GetDisplayHeight(u8g2: anytype) @TypeOf(u8g2.*.height) {
    _ = &u8g2;
    return u8g2.*.height;
}
pub inline fn u8g2_GetDisplayWidth(u8g2: anytype) @TypeOf(u8g2.*.width) {
    _ = &u8g2;
    return u8g2.*.width;
}
pub inline fn u8g2_GetDrawColor(u8g2: anytype) @TypeOf(u8g2.*.draw_color) {
    _ = &u8g2;
    return u8g2.*.draw_color;
}
pub inline fn u8g2_GetI2CAddress(u8g2: anytype) @TypeOf(u8x8_GetI2CAddress(u8g2_GetU8x8(u8g2))) {
    _ = &u8g2;
    return u8x8_GetI2CAddress(u8g2_GetU8x8(u8g2));
}
pub const u8g2_SetI2CAddress = @compileError("unable to translate C expr: expected ')' instead got '='");
// D:\Hardware\ZigScreen-microzig\..\..\ioc2microzig\u8g2-master\csrc/u8g2.h:418:9
pub const U8G2_R0 = &u8g2_cb_r0;
pub const U8G2_R1 = &u8g2_cb_r1;
pub const U8G2_R2 = &u8g2_cb_r2;
pub const U8G2_R3 = &u8g2_cb_r3;
pub const U8G2_MIRROR = &u8g2_cb_mirror;
pub const U8G2_MIRROR_VERTICAL = &u8g2_cb_mirror_vertical;
pub inline fn u8g2_GetBufferSize(u8g2: anytype) @TypeOf((u8g2.*.u8x8.display_info.*.tile_width * @as(c_int, 8)) * u8g2.*.tile_buf_height) {
    _ = &u8g2;
    return (u8g2.*.u8x8.display_info.*.tile_width * @as(c_int, 8)) * u8g2.*.tile_buf_height;
}
pub inline fn u8g2_GetBufferPtr(u8g2: anytype) @TypeOf(u8g2.*.tile_buf_ptr) {
    _ = &u8g2;
    return u8g2.*.tile_buf_ptr;
}
pub inline fn u8g2_GetBufferTileHeight(u8g2: anytype) @TypeOf(u8g2.*.tile_buf_height) {
    _ = &u8g2;
    return u8g2.*.tile_buf_height;
}
pub inline fn u8g2_GetBufferTileWidth(u8g2: anytype) @TypeOf(u8g2_GetU8x8(u8g2).*.display_info.*.tile_width) {
    _ = &u8g2;
    return u8g2_GetU8x8(u8g2).*.display_info.*.tile_width;
}
pub inline fn u8g2_GetPageCurrTileRow(u8g2: anytype) @TypeOf(u8g2.*.tile_curr_row) {
    _ = &u8g2;
    return u8g2.*.tile_curr_row;
}
pub inline fn u8g2_GetBufferCurrTileRow(u8g2: anytype) @TypeOf(u8g2.*.tile_curr_row) {
    _ = &u8g2;
    return u8g2.*.tile_curr_row;
}
pub const U8G2_DRAW_UPPER_RIGHT = @as(c_int, 0x01);
pub const U8G2_DRAW_UPPER_LEFT = @as(c_int, 0x02);
pub const U8G2_DRAW_LOWER_LEFT = @as(c_int, 0x04);
pub const U8G2_DRAW_LOWER_RIGHT = @as(c_int, 0x08);
pub const U8G2_DRAW_ALL = ((U8G2_DRAW_UPPER_RIGHT | U8G2_DRAW_UPPER_LEFT) | U8G2_DRAW_LOWER_RIGHT) | U8G2_DRAW_LOWER_LEFT;
pub const U8G2_BTN_BW_POS = @as(c_int, 0);
pub const U8G2_BTN_BW_MASK = @as(c_int, 7);
pub const U8G2_BTN_BW0 = @as(c_int, 0x00);
pub const U8G2_BTN_BW1 = @as(c_int, 0x01);
pub const U8G2_BTN_BW2 = @as(c_int, 0x02);
pub const U8G2_BTN_BW3 = @as(c_int, 0x03);
pub const U8G2_BTN_SHADOW_POS = @as(c_int, 3);
pub const U8G2_BTN_SHADOW_MASK = @as(c_int, 0x18);
pub const U8G2_BTN_SHADOW0 = @as(c_int, 0x08);
pub const U8G2_BTN_SHADOW1 = @as(c_int, 0x10);
pub const U8G2_BTN_SHADOW2 = @as(c_int, 0x18);
pub const U8G2_BTN_INV = @as(c_int, 0x20);
pub const U8G2_BTN_HCENTER = @as(c_int, 0x40);
pub const U8G2_BTN_XFRAME = @as(c_int, 0x80);
pub const U8G2_FONT_HEIGHT_MODE_TEXT = @as(c_int, 0);
pub const U8G2_FONT_HEIGHT_MODE_XTEXT = @as(c_int, 1);
pub const U8G2_FONT_HEIGHT_MODE_ALL = @as(c_int, 2);
pub inline fn u8g2_GetMaxCharHeight(u8g2: anytype) @TypeOf(u8g2.*.font_info.max_char_height) {
    _ = &u8g2;
    return u8g2.*.font_info.max_char_height;
}
pub inline fn u8g2_GetMaxCharWidth(u8g2: anytype) @TypeOf(u8g2.*.font_info.max_char_width) {
    _ = &u8g2;
    return u8g2.*.font_info.max_char_width;
}
pub inline fn u8g2_GetAscent(u8g2: anytype) @TypeOf(u8g2.*.font_ref_ascent) {
    _ = &u8g2;
    return u8g2.*.font_ref_ascent;
}
pub inline fn u8g2_GetDescent(u8g2: anytype) @TypeOf(u8g2.*.font_ref_descent) {
    _ = &u8g2;
    return u8g2.*.font_ref_descent;
}
pub inline fn u8g2_GetFontAscent(u8g2: anytype) @TypeOf(u8g2.*.font_ref_ascent) {
    _ = &u8g2;
    return u8g2.*.font_ref_ascent;
}
pub inline fn u8g2_GetFontDescent(u8g2: anytype) @TypeOf(u8g2.*.font_ref_descent) {
    _ = &u8g2;
    return u8g2.*.font_ref_descent;
}
pub const u8g2_u8toa = u8x8_u8toa;
pub const u8g2_u16toa = u8x8_u16toa;
pub const u8g_font_10x20 = u8g2_font_10x20_tf;
pub const u8g_font_10x20r = u8g2_font_10x20_tr;
pub const u8g_font_4x6 = u8g2_font_4x6_tf;
pub const u8g_font_4x6r = u8g2_font_4x6_tr;
pub const u8g_font_5x7 = u8g2_font_5x7_tf;
pub const u8g_font_5x7r = u8g2_font_5x7_tr;
pub const u8g_font_5x8 = u8g2_font_5x8_tf;
pub const u8g_font_5x8r = u8g2_font_5x8_tr;
pub const u8g_font_6x10 = u8g2_font_6x10_tf;
pub const u8g_font_6x10r = u8g2_font_6x10_tr;
pub const u8g_font_6x12 = u8g2_font_6x12_tf;
pub const u8g_font_6x12r = u8g2_font_6x12_tr;
pub const u8g_font_6x13B = u8g2_font_6x13B_tf;
pub const u8g_font_6x13Br = u8g2_font_6x13B_tr;
pub const u8g_font_6x13 = u8g2_font_6x13_tf;
pub const u8g_font_6x13r = u8g2_font_6x13_tr;
pub const u8g_font_6x13O = u8g2_font_6x13O_tf;
pub const u8g_font_6x13Or = u8g2_font_6x13O_tr;
pub const u8g_font_7x13B = u8g2_font_7x13B_tf;
pub const u8g_font_7x13Br = u8g2_font_7x13B_tr;
pub const u8g_font_7x13 = u8g2_font_7x13_tf;
pub const u8g_font_7x13r = u8g2_font_7x13_tr;
pub const u8g_font_7x13O = u8g2_font_7x13O_tf;
pub const u8g_font_7x13Or = u8g2_font_7x13O_tr;
pub const u8g_font_7x14B = u8g2_font_7x14B_tf;
pub const u8g_font_7x14Br = u8g2_font_7x14B_tr;
pub const u8g_font_7x14 = u8g2_font_7x14_tf;
pub const u8g_font_7x14r = u8g2_font_7x14_tr;
pub const u8g_font_8x13B = u8g2_font_8x13B_tf;
pub const u8g_font_8x13Br = u8g2_font_8x13B_tr;
pub const u8g_font_8x13 = u8g2_font_8x13_tf;
pub const u8g_font_8x13r = u8g2_font_8x13_tr;
pub const u8g_font_8x13O = u8g2_font_8x13O_tf;
pub const u8g_font_8x13Or = u8g2_font_8x13O_tr;
pub const u8g_font_9x15B = u8g2_font_9x15B_tf;
pub const u8g_font_9x15Br = u8g2_font_9x15B_tr;
pub const u8g_font_9x15 = u8g2_font_9x15_tf;
pub const u8g_font_9x15r = u8g2_font_9x15_tr;
pub const u8g_font_9x18B = u8g2_font_9x18B_tf;
pub const u8g_font_9x18 = u8g2_font_9x18_tf;
pub const u8g_font_9x18Br = u8g2_font_9x18B_tr;
pub const u8g_font_9x18r = u8g2_font_9x18_tr;
pub const u8g_font_cu12 = u8g2_font_cu12_tf;
pub const u8g_font_micro = @compileError("unable to translate macro: undefined identifier `u8g2_font_micro_tf`");
// D:\Hardware\ZigScreen-microzig\..\..\ioc2microzig\u8g2-master\csrc/u8g2.h:4147:9
pub const u8g_font_unifont = u8g2_font_unifont_t_latin;
pub const u8g_font_unifontr = u8g2_font_unifont_t_latin;
pub const u8g_font_courB08 = u8g2_font_courB08_tf;
pub const u8g_font_courB08r = u8g2_font_courB08_tr;
pub const u8g_font_courB10 = u8g2_font_courB10_tf;
pub const u8g_font_courB10r = u8g2_font_courB10_tr;
pub const u8g_font_courB12 = u8g2_font_courB12_tf;
pub const u8g_font_courB12r = u8g2_font_courB12_tr;
pub const u8g_font_courB14 = u8g2_font_courB14_tf;
pub const u8g_font_courB14r = u8g2_font_courB14_tr;
pub const u8g_font_courB18 = u8g2_font_courB18_tf;
pub const u8g_font_courB18r = u8g2_font_courB18_tr;
pub const u8g_font_courB24 = u8g2_font_courB24_tf;
pub const u8g_font_courB24r = u8g2_font_courB24_tr;
pub const u8g_font_courB24n = u8g2_font_courB24_tn;
pub const u8g_font_courR08 = u8g2_font_courR08_tf;
pub const u8g_font_courR08r = u8g2_font_courR08_tr;
pub const u8g_font_courR10 = u8g2_font_courR10_tf;
pub const u8g_font_courR10r = u8g2_font_courR10_tr;
pub const u8g_font_courR12 = u8g2_font_courR12_tf;
pub const u8g_font_courR12r = u8g2_font_courR12_tr;
pub const u8g_font_courR14 = u8g2_font_courR14_tf;
pub const u8g_font_courR14r = u8g2_font_courR14_tr;
pub const u8g_font_courR18 = u8g2_font_courR18_tf;
pub const u8g_font_courR18r = u8g2_font_courR18_tr;
pub const u8g_font_courR24 = u8g2_font_courR24_tf;
pub const u8g_font_courR24r = u8g2_font_courR24_tr;
pub const u8g_font_courR24n = u8g2_font_courR24_tn;
pub const u8g_font_helvB08 = u8g2_font_helvB08_tf;
pub const u8g_font_helvB08r = u8g2_font_helvB08_tr;
pub const u8g_font_helvB08n = u8g2_font_helvB08_tn;
pub const u8g_font_helvB10 = u8g2_font_helvB10_tf;
pub const u8g_font_helvB10r = u8g2_font_helvB10_tr;
pub const u8g_font_helvB10n = u8g2_font_helvB10_tn;
pub const u8g_font_helvB12 = u8g2_font_helvB12_tf;
pub const u8g_font_helvB12r = u8g2_font_helvB12_tr;
pub const u8g_font_helvB12n = u8g2_font_helvB12_tn;
pub const u8g_font_helvB14 = u8g2_font_helvB14_tf;
pub const u8g_font_helvB14r = u8g2_font_helvB14_tr;
pub const u8g_font_helvB14n = u8g2_font_helvB14_tn;
pub const u8g_font_helvB18 = u8g2_font_helvB18_tf;
pub const u8g_font_helvB18r = u8g2_font_helvB18_tr;
pub const u8g_font_helvB18n = u8g2_font_helvB18_tn;
pub const u8g_font_helvB24 = u8g2_font_helvB24_tf;
pub const u8g_font_helvB24r = u8g2_font_helvB24_tr;
pub const u8g_font_helvB24n = u8g2_font_helvB24_tn;
pub const u8g_font_helvR08 = u8g2_font_helvR08_tf;
pub const u8g_font_helvR08r = u8g2_font_helvR08_tr;
pub const u8g_font_helvR08n = u8g2_font_helvR08_tn;
pub const u8g_font_helvR10 = u8g2_font_helvR10_tf;
pub const u8g_font_helvR10r = u8g2_font_helvR10_tr;
pub const u8g_font_helvR10n = u8g2_font_helvR10_tn;
pub const u8g_font_helvR12 = u8g2_font_helvR12_tf;
pub const u8g_font_helvR12r = u8g2_font_helvR12_tr;
pub const u8g_font_helvR12n = u8g2_font_helvR12_tn;
pub const u8g_font_helvR14 = u8g2_font_helvR14_tf;
pub const u8g_font_helvR14r = u8g2_font_helvR14_tr;
pub const u8g_font_helvR14n = u8g2_font_helvR14_tn;
pub const u8g_font_helvR18 = u8g2_font_helvR18_tf;
pub const u8g_font_helvR18r = u8g2_font_helvR18_tr;
pub const u8g_font_helvR18n = u8g2_font_helvR18_tn;
pub const u8g_font_helvR24 = u8g2_font_helvR24_tf;
pub const u8g_font_helvR24r = u8g2_font_helvR24_tr;
pub const u8g_font_helvR24n = u8g2_font_helvR24_tn;
pub const u8g_font_ncenB08 = u8g2_font_ncenB08_tf;
pub const u8g_font_ncenB08r = u8g2_font_ncenB08_tr;
pub const u8g_font_ncenB10 = u8g2_font_ncenB10_tf;
pub const u8g_font_ncenB10r = u8g2_font_ncenB10_tr;
pub const u8g_font_ncenB12 = u8g2_font_ncenB12_tf;
pub const u8g_font_ncenB12r = u8g2_font_ncenB12_tr;
pub const u8g_font_ncenB14 = u8g2_font_ncenB14_tf;
pub const u8g_font_ncenB14r = u8g2_font_ncenB14_tr;
pub const u8g_font_ncenB18 = u8g2_font_ncenB18_tf;
pub const u8g_font_ncenB18r = u8g2_font_ncenB18_tr;
pub const u8g_font_ncenB24 = u8g2_font_ncenB24_tf;
pub const u8g_font_ncenB24r = u8g2_font_ncenB24_tr;
pub const u8g_font_ncenB24n = u8g2_font_ncenB24_tn;
pub const u8g_font_ncenR08 = u8g2_font_ncenR08_tf;
pub const u8g_font_ncenR08r = u8g2_font_ncenR08_tr;
pub const u8g_font_ncenR10 = u8g2_font_ncenR10_tf;
pub const u8g_font_ncenR10r = u8g2_font_ncenR10_tr;
pub const u8g_font_ncenR12 = u8g2_font_ncenR12_tf;
pub const u8g_font_ncenR12r = u8g2_font_ncenR12_tr;
pub const u8g_font_ncenR14 = u8g2_font_ncenR14_tf;
pub const u8g_font_ncenR14r = u8g2_font_ncenR14_tr;
pub const u8g_font_ncenR18 = u8g2_font_ncenR18_tf;
pub const u8g_font_ncenR18r = u8g2_font_ncenR18_tr;
pub const u8g_font_ncenR24 = u8g2_font_ncenR24_tf;
pub const u8g_font_ncenR24r = u8g2_font_ncenR24_tr;
pub const u8g_font_ncenR24n = u8g2_font_ncenR24_tn;
pub const u8g_font_timB08 = u8g2_font_timB08_tf;
pub const u8g_font_timB08r = u8g2_font_timB08_tr;
pub const u8g_font_timB10 = u8g2_font_timB10_tf;
pub const u8g_font_timB10r = u8g2_font_timB10_tr;
pub const u8g_font_timB12 = u8g2_font_timB12_tf;
pub const u8g_font_timB12r = u8g2_font_timB12_tr;
pub const u8g_font_timB14 = u8g2_font_timB14_tf;
pub const u8g_font_timB14r = u8g2_font_timB14_tr;
pub const u8g_font_timB18 = u8g2_font_timB18_tf;
pub const u8g_font_timB18r = u8g2_font_timB18_tr;
pub const u8g_font_timB24 = u8g2_font_timB24_tf;
pub const u8g_font_timB24r = u8g2_font_timB24_tr;
pub const u8g_font_timB24n = u8g2_font_timB24_tn;
pub const u8g_font_timR08 = u8g2_font_timR08_tf;
pub const u8g_font_timR08r = u8g2_font_timR08_tr;
pub const u8g_font_timR10 = u8g2_font_timR10_tf;
pub const u8g_font_timR10r = u8g2_font_timR10_tr;
pub const u8g_font_timR12 = u8g2_font_timR12_tf;
pub const u8g_font_timR12r = u8g2_font_timR12_tr;
pub const u8g_font_timR14 = u8g2_font_timR14_tf;
pub const u8g_font_timR14r = u8g2_font_timR14_tr;
pub const u8g_font_timR18 = u8g2_font_timR18_tf;
pub const u8g_font_timR18r = u8g2_font_timR18_tr;
pub const u8g_font_timR24 = u8g2_font_timR24_tf;
pub const u8g_font_timR24r = u8g2_font_timR24_tr;
pub const u8g_font_timR24n = u8g2_font_timR24_tn;
pub const u8g_font_p01type = u8g2_font_p01type_tf;
pub const u8g_font_p01typer = u8g2_font_p01type_tr;
pub const u8g_font_lucasfont_alternate = u8g2_font_lucasfont_alternate_tf;
pub const u8g_font_lucasfont_alternater = u8g2_font_lucasfont_alternate_tr;
pub const u8g_font_chikita = u8g2_font_chikita_tf;
pub const u8g_font_chikitar = u8g2_font_chikita_tr;
pub const u8g_font_pixelle_micro = @compileError("unable to translate macro: undefined identifier `u8g2_font_pixelle_micro_tf`");
// D:\Hardware\ZigScreen-microzig\..\..\ioc2microzig\u8g2-master\csrc/u8g2.h:4270:9
pub const u8g_font_pixelle_micror = u8g2_font_pixelle_micro_tr;
pub const u8g_font_trixel_square = u8g2_font_trixel_square_tf;
pub const u8g_font_trixel_squarer = u8g2_font_trixel_square_tr;
pub const u8g_font_robot_de_niro = u8g2_font_robot_de_niro_tf;
pub const u8g_font_robot_de_niror = u8g2_font_robot_de_niro_tr;
pub const u8g_font_baby = u8g2_font_baby_tf;
pub const u8g_font_babyr = u8g2_font_baby_tr;
pub const u8g_font_blipfest_07 = u8g2_font_blipfest_07_tr;
pub const u8g_font_blipfest_07r = u8g2_font_blipfest_07_tr;
pub const u8g_font_blipfest_07n = u8g2_font_blipfest_07_tn;
pub const u8g_font_profont10 = u8g2_font_profont10_tf;
pub const u8g_font_profont10r = u8g2_font_profont10_tr;
pub const u8g_font_profont11 = u8g2_font_profont11_tf;
pub const u8g_font_profont11r = u8g2_font_profont11_tr;
pub const u8g_font_profont12 = u8g2_font_profont12_tf;
pub const u8g_font_profont12r = u8g2_font_profont12_tr;
pub const u8g_font_profont15 = u8g2_font_profont15_tf;
pub const u8g_font_profont15r = u8g2_font_profont15_tr;
pub const u8g_font_profont17 = u8g2_font_profont17_tf;
pub const u8g_font_profont17r = u8g2_font_profont17_tr;
pub const u8g_font_profont22 = u8g2_font_profont22_tf;
pub const u8g_font_profont22r = u8g2_font_profont22_tr;
pub const u8g_font_profont29 = u8g2_font_profont29_tf;
pub const u8g_font_profont29r = u8g2_font_profont29_tr;
pub const u8x8_display_info_struct = struct_u8x8_display_info_struct;
pub const u8x8_struct = struct_u8x8_struct;
pub const u8x8_tile_struct = struct_u8x8_tile_struct;
pub const u8log_struct = struct_u8log_struct;
pub const _u8sl_struct = struct__u8sl_struct;
pub const u8g2_cb_struct = struct_u8g2_cb_struct;
pub const _u8g2_font_decode_t = struct__u8g2_font_decode_t;
pub const _u8g2_font_info_t = struct__u8g2_font_info_t;
pub const u8g2_struct = struct_u8g2_struct;
pub const _u8g2_kerning_t = struct__u8g2_kerning_t;
