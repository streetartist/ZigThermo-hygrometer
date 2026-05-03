# ZigThermo-hygrometer

ZigThermo-hygrometer 是一个面向 STM32F103C8T6 的 MicroZig 固件项目。它从 DHT11 读取温湿度，并通过一个最小 u8g2 移植层，把数据以仪表盘形式显示到 128x64 I2C OLED 上。

它由我的神奇项目 [ioc2microzig](https://github.com/streetartist/ioc2microzig) 驱动，用于将 .ioc 文件转换为 microzig 项目。

[English](README.md)

## 硬件

- MCU：STM32F103C8T6 / STM32F103C(8-B)Tx
- 屏幕：SSD1306 兼容 128x64 I2C OLED，地址 `0x3C`
- 传感器：DHT11，数据脚 `PA0`
- I2C1：
  - `PB6`：SCL
  - `PB7`：SDA
- 调试：SWD，`PA13` / `PA14`
- 时钟：外部 HSE，`PD0` / `PD1`

CubeMX 源文件是 `ZigScreen.ioc`。

## 编译

请使用 `ReleaseSmall`。链接 u8g2 后，Debug 模式体积通常不适合 STM32F103C8T6。

```powershell
zig build --build-file D:\Hardware\ZigScreen-microzig\build.zig -Doptimize=ReleaseSmall
```

生成可烧录的裸 bin：

```powershell
zig objcopy -O binary D:\Hardware\ZigScreen-microzig\zig-out\firmware\zig_screen.elf D:\Hardware\ZigScreen-microzig\zig-out\firmware\zig_screen.bin
```

当前 `zig_screen.bin` 通常约 15 KB。

## 烧录

使用 st-flash：

```powershell
st-flash write D:\Hardware\ZigScreen-microzig\zig-out\firmware\zig_screen.bin 0x08000000
```

也可以使用 STM32CubeProgrammer、OpenOCD 或 probe-rs 烧录 ELF/BIN。

## 源码结构

应用代码按职责拆分：

| 文件 | 作用 |
| --- | --- |
| `src/app.zig` | 主循环。初始化时间源、传感器、屏幕，然后周期刷新仪表盘。 |
| `src/config.zig` | 项目常量：OLED 地址、刷新间隔、DHT11 时序。 |
| `src/dht11.zig` | DHT11 单总线时序、校验和读取结果类型。 |
| `src/display.zig` | 仪表盘布局和显示状态渲染。 |
| `src/graphics.zig` | Zig 绘图 API，封装 C u8g2 wrapper。 |
| `src/u8g2_platform.zig` | 导出给 C/u8g2 的平台回调：I2C 传输和延时。 |
| `src/u8g2_microzig.c/.h` | 最小 u8g2 wrapper：初始化、清屏/发送、边框、方块、文本和数字。 |
| `src/zh_font_min.c/.h` | 仪表盘使用的最小中文点阵字库。 |
| `src/u8g2_font_6x10_tr.c` | 英文、数字和符号使用的最小 ASCII 字体。 |
| `src/u8g2/csrc/` | 当前项目使用的 u8g2 C 源码本地副本。 |
| `src/board_init.zig` | 根据 CubeMX 数据生成的板级初始化。 |

`src/cubemx.zig`、`src/board.zig`、`src/peripherals.zig`、`cubemx.ioc.json` 等文件属于生成器输出，应按生成文件对待。

## 调用链

```text
app.zig
  -> dht11.read()
  -> display.drawDashboard(...)
    -> graphics.zig
      -> u8g2_microzig.c
        -> u8g2 C 库
          -> u8g2_platform.zig 导出的回调
            -> MicroZig I2C1 / time API
```

`u8g2_platform.zig` 会被 `graphics.zig` 有意导入，目的是让里面的 C 回调符号进入最终固件。它的函数不是普通 Zig 业务代码直接调用，而是 u8g2 C 库反向调用。

## 重新生成说明

本项目先由 CubeMX 和 `ioc2microzig` 生成，再手工扩展。

以下文件中的 `USER CODE BEGIN/END` 区域会在重新生成时保留：

- `build.zig`
- `src/app.zig`
- `src/board_init.zig`
- `src/peripherals.zig`

`display.zig`、`graphics.zig`、`dht11.zig`、`u8g2_platform.zig`、`config.zig` 以及 u8g2 相关 C 文件是用户维护文件。每次从 CubeMX 重新生成后，应先检查 `git diff`，再编译和烧录。

## 字体策略

项目没有链接完整的 u8g2 字库，而是采用最小字体策略：

- 英文、数字、符号使用 `u8g2_font_6x10_tr.c`。
- 中文使用 `zh_font_min.c` 中显式维护的小点阵表。

当前包含的中文：

- `温`
- `湿`
- `度`

如果要增加中文字符，在 `zh_font_min.c` 中添加 16x16 点阵和 UTF-8 映射即可。

## 常见问题

- OLED 不亮：检查 I2C 地址、SCL/SDA 接线、上拉电阻和 CubeMX I2C1 配置。
- DHT11 一直等待：检查 PA0 接线、上拉电阻和传感器供电。
- Debug 构建超 Flash/SRAM：使用 `-Doptimize=ReleaseSmall`。
- 链接找不到 `u8x8_byte_microzig_i2c`：确认 `graphics.zig` 导入了 `u8g2_platform.zig`，并且 `build.zig` 已加入 u8g2 C 源文件。
