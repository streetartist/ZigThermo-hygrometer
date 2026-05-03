# ZigThermo-hygrometer

ZigThermo-hygrometer is a MicroZig firmware project for an STM32F103C8T6 board. It reads temperature and humidity from a DHT11 sensor and displays a compact dashboard on a 128x64 I2C OLED driven through a minimal u8g2 port.

It is powered by my magic project  [ioc2microzig](https://github.com/streetartist/ioc2microzig) to convert the .ioc file into microzig project.

[简体中文](README.zh-CN.md)

## Hardware

- MCU: STM32F103C8T6 / STM32F103C(8-B)Tx
- Display: SSD1306-compatible 128x64 I2C OLED, address `0x3C`
- Sensor: DHT11 on `PA0`
- I2C1:
  - `PB6`: SCL
  - `PB7`: SDA
- Debug: SWD on `PA13` / `PA14`
- Clock: external HSE on `PD0` / `PD1`

The source CubeMX file is `ZigScreen.ioc`.

## Build

Use `ReleaseSmall`; Debug does not fit comfortably once u8g2 is linked.

```powershell
zig build --build-file D:\Hardware\ZigScreen-microzig\build.zig -Doptimize=ReleaseSmall
```

Generate a raw binary for flashing:

```powershell
zig objcopy -O binary D:\Hardware\ZigScreen-microzig\zig-out\firmware\zig_screen.elf D:\Hardware\ZigScreen-microzig\zig-out\firmware\zig_screen.bin
```

Typical output size is about 15 KB for `zig_screen.bin`.

## Flash

With st-flash:

```powershell
st-flash write D:\Hardware\ZigScreen-microzig\zig-out\firmware\zig_screen.bin 0x08000000
```

You can also flash the ELF or BIN with STM32CubeProgrammer, OpenOCD, or probe-rs.

## Source Layout

Application code is split by responsibility:

| File | Purpose |
| --- | --- |
| `src/app.zig` | Main application loop. Initializes time, sensor, display, then refreshes the dashboard. |
| `src/config.zig` | Project constants: OLED address, refresh interval, DHT11 timing. |
| `src/dht11.zig` | DHT11 bit-banged protocol, checksum, and reading type. |
| `src/display.zig` | Dashboard layout and display state rendering. |
| `src/graphics.zig` | Small Zig drawing API over the C u8g2 wrapper. |
| `src/u8g2_platform.zig` | u8g2 platform callbacks exported to C: I2C transfer and delays. |
| `src/u8g2_microzig.c/.h` | Minimal u8g2 wrapper: init, clear/send, frame/box/text/number primitives. |
| `src/zh_font_min.c/.h` | Tiny Chinese bitmap font table for the glyphs used by the dashboard. |
| `src/u8g2_font_6x10_tr.c` | Minimal ASCII font used for numbers and English text. |
| `src/u8g2/csrc/` | Local copy of the u8g2 C sources used by this project. |
| `src/board_init.zig` | Generated board initialization from CubeMX data. |

Generated metadata files such as `src/cubemx.zig`, `src/board.zig`, `src/peripherals.zig`, and `cubemx.ioc.json` should be treated as generated output.

## Call Flow

```text
app.zig
  -> dht11.read()
  -> display.drawDashboard(...)
    -> graphics.zig
      -> u8g2_microzig.c
        -> u8g2 C library
          -> u8g2_platform.zig exported callbacks
            -> MicroZig I2C1 / time APIs
```

`u8g2_platform.zig` is intentionally imported by `graphics.zig` so its exported C callbacks are linked into the firmware. The functions are called by u8g2 from C, not directly by application Zig code.

## Regeneration Notes

This project was generated from CubeMX with `ioc2microzig`, then extended by hand.

Regeneration-safe areas are the `USER CODE BEGIN/END` regions in:

- `build.zig`
- `src/app.zig`
- `src/board_init.zig`
- `src/peripherals.zig`

Custom modules such as `display.zig`, `graphics.zig`, `dht11.zig`, `u8g2_platform.zig`, `config.zig`, and the u8g2 C files are user-owned files. If you regenerate from CubeMX, review `git diff` before building or flashing.

## Display Font Strategy

The project does not link the full u8g2 font database. Instead:

- ASCII text uses `u8g2_font_6x10_tr.c`.
- Chinese text uses a tiny explicit bitmap table in `zh_font_min.c`.

Currently included Chinese glyphs:

- `温`
- `湿`
- `度`

To add more Chinese characters, append a 16x16 bitmap and a UTF-8 mapping entry in `zh_font_min.c`.

## Troubleshooting

- OLED stays blank: check I2C address, SCL/SDA wiring, pull-ups, and CubeMX I2C1 config.
- DHT11 always shows waiting: check PA0 wiring, pull-up resistor, and sensor power.
- Debug build overflows Flash/SRAM: build with `-Doptimize=ReleaseSmall`.
- Link errors for `u8x8_byte_microzig_i2c`: ensure `graphics.zig` imports `u8g2_platform.zig` and `build.zig` includes the u8g2 C sources.
