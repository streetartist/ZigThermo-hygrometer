const std = @import("std");
const microzig = @import("microzig");
// USER CODE BEGIN build.imports
// USER CODE END build.imports

const MicroBuild = microzig.MicroBuild(.{
    .stm32 = true,
});

pub fn build(b: *std.Build) void {
    const optimize = b.standardOptimizeOption(.{});
    // USER CODE BEGIN build.options
    // USER CODE END build.options
    const mz_dep = b.dependency("microzig", .{});
    const mb = MicroBuild.init(b, mz_dep) orelse return;
    const stm32 = mb.ports.stm32;

    const fw = mb.add_firmware(.{
        .name = "zig_screen",
        .target = stm32.chips.STM32F103C8,
        .optimize = optimize,
        .root_source_file = b.path("src/main.zig"),
    });

    // USER CODE BEGIN build.firmware
    addU8g2(b, fw);
    // USER CODE END build.firmware

    mb.install_firmware(fw, .{});
    mb.install_firmware(fw, .{ .format = .elf });
}

// USER CODE BEGIN build.decls
fn addU8g2(b: *std.Build, fw: anytype) void {
    fw.add_include_path(b.path("src"));
    fw.add_include_path(b.path("src/c_include"));
    fw.add_include_path(b.path("src/u8g2/csrc"));
    fw.app_mod.addIncludePath(b.path("src"));
    fw.app_mod.addIncludePath(b.path("src/c_include"));
    fw.app_mod.addIncludePath(b.path("src/u8g2/csrc"));

    const c_flags = &.{ "-std=c99", "-Os", "-ffunction-sections", "-fdata-sections" };
    const sources = &.{
        "src/u8g2_microzig.c",
        "src/u8g2_shims.c",
        "src/u8g2_font_6x10_tr.c",
        "src/zh_font_min.c",
        "src/u8g2/csrc/u8g2_bitmap.c",
        "src/u8g2/csrc/u8g2_box.c",
        "src/u8g2/csrc/u8g2_buffer.c",
        "src/u8g2/csrc/u8g2_cleardisplay.c",
        "src/u8g2/csrc/u8g2_d_memory.c",
        "src/u8g2/csrc/u8g2_font.c",
        "src/u8g2/csrc/u8g2_hvline.c",
        "src/u8g2/csrc/u8g2_intersection.c",
        "src/u8g2/csrc/u8g2_ll_hvline.c",
        "src/u8g2/csrc/u8g2_setup.c",
        "src/u8g2/csrc/u8x8_8x8.c",
        "src/u8g2/csrc/u8x8_byte.c",
        "src/u8g2/csrc/u8x8_cad.c",
        "src/u8g2/csrc/u8x8_display.c",
        "src/u8g2/csrc/u8x8_d_ssd1306_128x64_noname.c",
        "src/u8g2/csrc/u8x8_gpio.c",
        "src/u8g2/csrc/u8x8_message.c",
        "src/u8g2/csrc/u8x8_setup.c",
        "src/u8g2/csrc/u8x8_string.c",
        "src/u8g2/csrc/u8x8_u8toa.c",
    };
    inline for (sources) |source| {
        fw.add_c_source_file(.{ .file = b.path(source), .flags = c_flags });
    }
}
// USER CODE END build.decls

