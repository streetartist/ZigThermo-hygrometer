pub const packages = struct {
    pub const @"..\\..\\ioc2microzig\\microzig" = struct {
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "build-internals", "..\\..\\ioc2microzig\\microzig/build-internals" },
            .{ "core", "..\\..\\ioc2microzig\\microzig/core" },
            .{ "drivers", "..\\..\\ioc2microzig\\microzig/drivers" },
            .{ "tools/esp-image", "..\\..\\ioc2microzig\\microzig/tools/esp-image" },
            .{ "tools/printer", "..\\..\\ioc2microzig\\microzig/tools/printer" },
            .{ "tools/regz", "..\\..\\ioc2microzig\\microzig/tools/regz" },
            .{ "tools/uf2", "..\\..\\ioc2microzig\\microzig/tools/uf2" },
            .{ "tools/dfu", "..\\..\\ioc2microzig\\microzig/tools/dfu" },
            .{ "modules/foundation-libc", "..\\..\\ioc2microzig\\microzig/modules/foundation-libc" },
            .{ "modules/freertos", "..\\..\\ioc2microzig\\microzig/modules/freertos" },
            .{ "modules/lwip", "..\\..\\ioc2microzig\\microzig/modules/lwip" },
            .{ "modules/network", "..\\..\\ioc2microzig\\microzig/modules/network" },
            .{ "modules/riscv32-common", "..\\..\\ioc2microzig\\microzig/modules/riscv32-common" },
            .{ "modules/rtt", "..\\..\\ioc2microzig\\microzig/modules/rtt" },
            .{ "sim/aviron", "..\\..\\ioc2microzig\\microzig/sim/aviron" },
            .{ "port/espressif/esp", "..\\..\\ioc2microzig\\microzig/port/espressif/esp" },
            .{ "port/gigadevice/gd32", "..\\..\\ioc2microzig\\microzig/port/gigadevice/gd32" },
            .{ "port/microchip/atmega", "..\\..\\ioc2microzig\\microzig/port/microchip/atmega" },
            .{ "port/microchip/samd51", "..\\..\\ioc2microzig\\microzig/port/microchip/samd51" },
            .{ "port/nordic/nrf5x", "..\\..\\ioc2microzig\\microzig/port/nordic/nrf5x" },
            .{ "port/nxp/lpc", "..\\..\\ioc2microzig\\microzig/port/nxp/lpc" },
            .{ "port/nxp/mcx", "..\\..\\ioc2microzig\\microzig/port/nxp/mcx" },
            .{ "port/raspberrypi/rp2xxx", "..\\..\\ioc2microzig\\microzig/port/raspberrypi/rp2xxx" },
            .{ "port/stmicro/stm32", "..\\..\\ioc2microzig\\microzig/port/stmicro/stm32" },
            .{ "port/texasinstruments/msp430", "..\\..\\ioc2microzig\\microzig/port/texasinstruments/msp430" },
            .{ "port/texasinstruments/tm4c", "..\\..\\ioc2microzig\\microzig/port/texasinstruments/tm4c" },
            .{ "port/wch/ch32v", "..\\..\\ioc2microzig\\microzig/port/wch/ch32v" },
            .{ "boxzer", "boxzer-0.1.0--ed-MPrnAAAQAwXnfMJuSkgAsw4FseHEHKcn7OMKXGZS" },
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/build-internals" = struct {
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/build-internals";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/build-internals");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "regz", "..\\..\\ioc2microzig\\microzig/tools/regz" },
            .{ "uf2", "..\\..\\ioc2microzig\\microzig/tools/uf2" },
            .{ "esp-image", "..\\..\\ioc2microzig\\microzig/tools/esp-image" },
            .{ "dfu", "..\\..\\ioc2microzig\\microzig/tools/dfu" },
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/core" = struct {
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/core";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/core");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "bounded-array", "..\\..\\ioc2microzig\\microzig/modules/bounded-array" },
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/drivers" = struct {
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/drivers";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/drivers");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "link", "..\\..\\ioc2microzig\\microzig/modules/network/link" },
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/modules/bounded-array" = struct {
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/modules/bounded-array";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/modules/bounded-array");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/modules/foundation-libc" = struct {
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/modules/foundation-libc";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/modules/foundation-libc");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/modules/freertos" = struct {
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/modules/freertos";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/modules/freertos");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "freertos_kernel", "N-V-__8AAMb4CQGTaQBhmyNrZe5AydR8ZY3met6pGoXDe1MC" },
            .{ "freertos_kernel_community", "N-V-__8AAPdlHQB-Q5duFJp5D3hmNoJsOsWXr84CsPai1Pk9" },
            .{ "picosdk", "N-V-__8AAJZDcwFLNdIEF1wutjiH14f8fSET5jNORZIZKCaM" },
            .{ "foundationlibc", "..\\..\\ioc2microzig\\microzig/modules/foundation-libc" },
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/modules/lwip" = struct {
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/modules/lwip";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/modules/lwip");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "lwip", "N-V-__8AAGSTdQCcOKeNITCRoYez502saFXZqz4ucBJ4xTa9" },
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/modules/network" = struct {
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/modules/network";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/modules/network");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "foundationlibc", "..\\..\\ioc2microzig\\microzig/modules/foundation-libc" },
            .{ "lwip", "..\\..\\ioc2microzig\\microzig/modules/lwip" },
            .{ "link", "..\\..\\ioc2microzig\\microzig/modules/network/link" },
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/modules/network/link" = struct {
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/modules/network/link";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/modules/network/link");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/modules/riscv32-common" = struct {
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/modules/riscv32-common";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/modules/riscv32-common");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/modules/rtt" = struct {
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/modules/rtt";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/modules/rtt");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/port/espressif/esp" = struct {
        pub const available = true;
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/port/espressif/esp";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/port/espressif/esp");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "microzig/build-internals", "..\\..\\ioc2microzig\\microzig/build-internals" },
            .{ "microzig/modules/riscv32-common", "..\\..\\ioc2microzig\\microzig/modules/riscv32-common" },
            .{ "microzig/tools/esp-image", "..\\..\\ioc2microzig\\microzig/tools/esp-image" },
            .{ "esp-wifi-sys", "N-V-__8AANWs5wTMnVsq2oG-zKWSf91LJ6q8Vv6EUD6xNbKJ" },
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/port/gigadevice/gd32" = struct {
        pub const available = true;
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/port/gigadevice/gd32";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/port/gigadevice/gd32");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "microzig/build-internals", "..\\..\\ioc2microzig\\microzig/build-internals" },
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/port/microchip/atmega" = struct {
        pub const available = true;
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/port/microchip/atmega";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/port/microchip/atmega");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "microzig/build-internals", "..\\..\\ioc2microzig\\microzig/build-internals" },
            .{ "atpack", "N-V-__8AALMZ6AaqwABfnUqEWoZX1Ocb7LqjGVZNKB1fJNon" },
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/port/microchip/samd51" = struct {
        pub const available = true;
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/port/microchip/samd51";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/port/microchip/samd51");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "microzig/build-internals", "..\\..\\ioc2microzig\\microzig/build-internals" },
            .{ "atpack", "N-V-__8AANARcANIBlLE4tsLRqcfeI8Z4IZL4f5Jiq8DDotY" },
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/port/nordic/nrf5x" = struct {
        pub const available = true;
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/port/nordic/nrf5x";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/port/nordic/nrf5x");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "microzig/build-internals", "..\\..\\ioc2microzig\\microzig/build-internals" },
            .{ "nrfx", "N-V-__8AABC-kgxbmC3Prd8fgisfbLs1giU34ofX1vz9bwaA" },
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/port/nxp/lpc" = struct {
        pub const available = true;
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/port/nxp/lpc";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/port/nxp/lpc");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "microzig/build-internals", "..\\..\\ioc2microzig\\microzig/build-internals" },
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/port/nxp/mcx" = struct {
        pub const available = true;
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/port/nxp/mcx";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/port/nxp/mcx");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "microzig/build-internals", "..\\..\\ioc2microzig\\microzig/build-internals" },
            .{ "mcux-soc-svd", "N-V-__8AADdFeofKFhsuzMbDdzLAKB4-syMJsHSEOTYGFrlH" },
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/port/raspberrypi/rp2xxx" = struct {
        pub const available = true;
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/port/raspberrypi/rp2xxx";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/port/raspberrypi/rp2xxx");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "microzig/build-internals", "..\\..\\ioc2microzig\\microzig/build-internals" },
            .{ "microzig/modules/riscv32-common", "..\\..\\ioc2microzig\\microzig/modules/riscv32-common" },
            .{ "pico-sdk", "N-V-__8AAPtGbwGQkp_3ej_icp5z6qgvjmwoE1AvAcZlh57Z" },
            .{ "bounded-array", "..\\..\\ioc2microzig\\microzig/modules/bounded-array" },
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/port/stmicro/stm32" = struct {
        pub const available = true;
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/port/stmicro/stm32";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/port/stmicro/stm32");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "microzig/build-internals", "..\\..\\ioc2microzig\\microzig/build-internals" },
            .{ "microzig/tools/regz", "..\\..\\ioc2microzig\\microzig/tools/regz" },
            .{ "stm32-data-generated", "N-V-__8AAFi8WBlOh-NikHFVBjzQE0F1KixgKjVWYnlijPNm" },
            .{ "ClockHelper", "ClockHelper-2.0.0-RcMaOUMGIwEUEHQJ0C2Q-KbWdKXN2GqzQcs9MpVSTgm3" },
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/port/texasinstruments/msp430" = struct {
        pub const available = true;
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/port/texasinstruments/msp430";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/port/texasinstruments/msp430");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "microzig/build-internals", "..\\..\\ioc2microzig\\microzig/build-internals" },
            .{ "microzig/tools/regz", "..\\..\\ioc2microzig\\microzig/tools/regz" },
            .{ "ti_data", "N-V-__8AAEUAg0HJNVCziuaLjHq479tsKsXb4GbNf5ye38oi" },
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/port/texasinstruments/tm4c" = struct {
        pub const available = true;
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/port/texasinstruments/tm4c";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/port/texasinstruments/tm4c");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "microzig/build-internals", "..\\..\\ioc2microzig\\microzig/build-internals" },
            .{ "microzig/tools/regz", "..\\..\\ioc2microzig\\microzig/tools/regz" },
            .{ "ti_data", "N-V-__8AAEUAg0HJNVCziuaLjHq479tsKsXb4GbNf5ye38oi" },
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/port/wch/ch32v" = struct {
        pub const available = true;
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/port/wch/ch32v";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/port/wch/ch32v");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "microzig/build-internals", "..\\..\\ioc2microzig\\microzig/build-internals" },
            .{ "microzig/modules/riscv32-common", "..\\..\\ioc2microzig\\microzig/modules/riscv32-common" },
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/sim/aviron" = struct {
        pub const available = true;
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/sim/aviron";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/sim/aviron");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "args", "args-0.0.0-CiLiqojRAACGzDRO7A9dw7kWSchNk29caJZkXuMCb0Cn" },
            .{ "bounded-array", "..\\..\\ioc2microzig\\microzig/modules/bounded-array" },
            .{ "ihex", "ihex-0.1.0-1POu25EyAADaasaxKmaex5A6D_4cohzZkOW4qpn_mav0" },
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/tools/dfu" = struct {
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/tools/dfu";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/tools/dfu");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/tools/esp-image" = struct {
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/tools/esp-image";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/tools/esp-image");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "clap", "clap-0.11.0-oBajB-HnAQDPCKYzwF7rO3qDFwRcD39Q0DALlTSz5H7e" },
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/tools/printer" = struct {
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/tools/printer";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/tools/printer");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "serial", "serial-0.0.1-PoeRzF60AAAN8Iu0yXTIX-t3DVzsnmN7vWHKM2HA2Zbq" },
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/tools/regz" = struct {
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/tools/regz";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/tools/regz");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "libxml2", "libxml2-0.0.0-Kr0Y1Ac4ngAiRuFTS2qMO9j-KZsD0PKFKKXoZjynTHLq" },
            .{ "sqlite3", "sqlite3-3.51.0-DMxLWssOAABZ8cAvU_LfBIbp0kZjm824PU8sSLXpEDdr" },
            .{ "zqlite", "zqlite-0.0.0-RWLaY_y_mADh2LdbDrG_2HT2dBAcsAR8Jig_7-dOJd0B" },
        };
    };
    pub const @"..\\..\\ioc2microzig\\microzig/tools/uf2" = struct {
        pub const build_root = "D:\\Hardware\\ZigScreen-microzig\\..\\..\\ioc2microzig\\microzig/tools/uf2";
        pub const build_zig = @import("..\\..\\ioc2microzig\\microzig/tools/uf2");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "microsoft_uf2", "N-V-__8AAGmZAQBumHB5R5vLkZX7yrBnVqCNHNHqlVBpfBZ8" },
        };
    };
    pub const @"ClockHelper-2.0.0-RcMaOUMGIwEUEHQJ0C2Q-KbWdKXN2GqzQcs9MpVSTgm3" = struct {
        pub const build_root = "C:\\Users\\wenji\\AppData\\Local\\zig\\p\\ClockHelper-2.0.0-RcMaOUMGIwEUEHQJ0C2Q-KbWdKXN2GqzQcs9MpVSTgm3";
        pub const build_zig = @import("ClockHelper-2.0.0-RcMaOUMGIwEUEHQJ0C2Q-KbWdKXN2GqzQcs9MpVSTgm3");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
        };
    };
    pub const @"N-V-__8AABC-kgxbmC3Prd8fgisfbLs1giU34ofX1vz9bwaA" = struct {
        pub const build_root = "C:\\Users\\wenji\\AppData\\Local\\zig\\p\\N-V-__8AABC-kgxbmC3Prd8fgisfbLs1giU34ofX1vz9bwaA";
        pub const deps: []const struct { []const u8, []const u8 } = &.{};
    };
    pub const @"N-V-__8AADdFeofKFhsuzMbDdzLAKB4-syMJsHSEOTYGFrlH" = struct {
        pub const build_root = "C:\\Users\\wenji\\AppData\\Local\\zig\\p\\N-V-__8AADdFeofKFhsuzMbDdzLAKB4-syMJsHSEOTYGFrlH";
        pub const deps: []const struct { []const u8, []const u8 } = &.{};
    };
    pub const @"N-V-__8AAEUAg0HJNVCziuaLjHq479tsKsXb4GbNf5ye38oi" = struct {
        pub const build_root = "C:\\Users\\wenji\\AppData\\Local\\zig\\p\\N-V-__8AAEUAg0HJNVCziuaLjHq479tsKsXb4GbNf5ye38oi";
        pub const deps: []const struct { []const u8, []const u8 } = &.{};
    };
    pub const @"N-V-__8AAFi8WBlOh-NikHFVBjzQE0F1KixgKjVWYnlijPNm" = struct {
        pub const build_root = "C:\\Users\\wenji\\AppData\\Local\\zig\\p\\N-V-__8AAFi8WBlOh-NikHFVBjzQE0F1KixgKjVWYnlijPNm";
        pub const deps: []const struct { []const u8, []const u8 } = &.{};
    };
    pub const @"N-V-__8AAGSTdQCcOKeNITCRoYez502saFXZqz4ucBJ4xTa9" = struct {
        pub const build_root = "C:\\Users\\wenji\\AppData\\Local\\zig\\p\\N-V-__8AAGSTdQCcOKeNITCRoYez502saFXZqz4ucBJ4xTa9";
        pub const deps: []const struct { []const u8, []const u8 } = &.{};
    };
    pub const @"N-V-__8AAGmZAQBumHB5R5vLkZX7yrBnVqCNHNHqlVBpfBZ8" = struct {
        pub const available = false;
    };
    pub const @"N-V-__8AAJZDcwFLNdIEF1wutjiH14f8fSET5jNORZIZKCaM" = struct {
        pub const build_root = "C:\\Users\\wenji\\AppData\\Local\\zig\\p\\N-V-__8AAJZDcwFLNdIEF1wutjiH14f8fSET5jNORZIZKCaM";
        pub const deps: []const struct { []const u8, []const u8 } = &.{};
    };
    pub const @"N-V-__8AALMZ6AaqwABfnUqEWoZX1Ocb7LqjGVZNKB1fJNon" = struct {
        pub const build_root = "C:\\Users\\wenji\\AppData\\Local\\zig\\p\\N-V-__8AALMZ6AaqwABfnUqEWoZX1Ocb7LqjGVZNKB1fJNon";
        pub const deps: []const struct { []const u8, []const u8 } = &.{};
    };
    pub const @"N-V-__8AALNYqgDpBBECZ3Jn_VpVGjX4xX7uTSZg00tYjmy3" = struct {
        pub const build_root = "C:\\Users\\wenji\\AppData\\Local\\zig\\p\\N-V-__8AALNYqgDpBBECZ3Jn_VpVGjX4xX7uTSZg00tYjmy3";
        pub const deps: []const struct { []const u8, []const u8 } = &.{};
    };
    pub const @"N-V-__8AAMb4CQGTaQBhmyNrZe5AydR8ZY3met6pGoXDe1MC" = struct {
        pub const build_root = "C:\\Users\\wenji\\AppData\\Local\\zig\\p\\N-V-__8AAMb4CQGTaQBhmyNrZe5AydR8ZY3met6pGoXDe1MC";
        pub const deps: []const struct { []const u8, []const u8 } = &.{};
    };
    pub const @"N-V-__8AANARcANIBlLE4tsLRqcfeI8Z4IZL4f5Jiq8DDotY" = struct {
        pub const build_root = "C:\\Users\\wenji\\AppData\\Local\\zig\\p\\N-V-__8AANARcANIBlLE4tsLRqcfeI8Z4IZL4f5Jiq8DDotY";
        pub const deps: []const struct { []const u8, []const u8 } = &.{};
    };
    pub const @"N-V-__8AANWs5wTMnVsq2oG-zKWSf91LJ6q8Vv6EUD6xNbKJ" = struct {
        pub const build_root = "C:\\Users\\wenji\\AppData\\Local\\zig\\p\\N-V-__8AANWs5wTMnVsq2oG-zKWSf91LJ6q8Vv6EUD6xNbKJ";
        pub const deps: []const struct { []const u8, []const u8 } = &.{};
    };
    pub const @"N-V-__8AAPdlHQB-Q5duFJp5D3hmNoJsOsWXr84CsPai1Pk9" = struct {
        pub const build_root = "C:\\Users\\wenji\\AppData\\Local\\zig\\p\\N-V-__8AAPdlHQB-Q5duFJp5D3hmNoJsOsWXr84CsPai1Pk9";
        pub const deps: []const struct { []const u8, []const u8 } = &.{};
    };
    pub const @"N-V-__8AAPtGbwGQkp_3ej_icp5z6qgvjmwoE1AvAcZlh57Z" = struct {
        pub const build_root = "C:\\Users\\wenji\\AppData\\Local\\zig\\p\\N-V-__8AAPtGbwGQkp_3ej_icp5z6qgvjmwoE1AvAcZlh57Z";
        pub const deps: []const struct { []const u8, []const u8 } = &.{};
    };
    pub const @"args-0.0.0-CiLiqojRAACGzDRO7A9dw7kWSchNk29caJZkXuMCb0Cn" = struct {
        pub const build_root = "C:\\Users\\wenji\\AppData\\Local\\zig\\p\\args-0.0.0-CiLiqojRAACGzDRO7A9dw7kWSchNk29caJZkXuMCb0Cn";
        pub const build_zig = @import("args-0.0.0-CiLiqojRAACGzDRO7A9dw7kWSchNk29caJZkXuMCb0Cn");
        pub const deps: []const struct { []const u8, []const u8 } = &.{};
    };
    pub const @"boxzer-0.1.0--ed-MPrnAAAQAwXnfMJuSkgAsw4FseHEHKcn7OMKXGZS" = struct {
        pub const build_root = "C:\\Users\\wenji\\AppData\\Local\\zig\\p\\boxzer-0.1.0--ed-MPrnAAAQAwXnfMJuSkgAsw4FseHEHKcn7OMKXGZS";
        pub const build_zig = @import("boxzer-0.1.0--ed-MPrnAAAQAwXnfMJuSkgAsw4FseHEHKcn7OMKXGZS");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "eggzon", "eggzon-0.1.1-POI_7YFmAAAqPZv5fGps6kcdNv9Aot7vsO2kTssuDQB5" },
            .{ "compress", "compress-0.0.1-X7ykI9taDgDBg67m5S2rXFmwHAryuq8OPHjdXtDVF59I" },
        };
    };
    pub const @"clap-0.11.0-oBajB-HnAQDPCKYzwF7rO3qDFwRcD39Q0DALlTSz5H7e" = struct {
        pub const build_root = "C:\\Users\\wenji\\AppData\\Local\\zig\\p\\clap-0.11.0-oBajB-HnAQDPCKYzwF7rO3qDFwRcD39Q0DALlTSz5H7e";
        pub const build_zig = @import("clap-0.11.0-oBajB-HnAQDPCKYzwF7rO3qDFwRcD39Q0DALlTSz5H7e");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
        };
    };
    pub const @"compress-0.0.1-X7ykI9taDgDBg67m5S2rXFmwHAryuq8OPHjdXtDVF59I" = struct {
        pub const build_root = "C:\\Users\\wenji\\AppData\\Local\\zig\\p\\compress-0.0.1-X7ykI9taDgDBg67m5S2rXFmwHAryuq8OPHjdXtDVF59I";
        pub const build_zig = @import("compress-0.0.1-X7ykI9taDgDBg67m5S2rXFmwHAryuq8OPHjdXtDVF59I");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
        };
    };
    pub const @"eggzon-0.1.1-POI_7YFmAAAqPZv5fGps6kcdNv9Aot7vsO2kTssuDQB5" = struct {
        pub const build_root = "C:\\Users\\wenji\\AppData\\Local\\zig\\p\\eggzon-0.1.1-POI_7YFmAAAqPZv5fGps6kcdNv9Aot7vsO2kTssuDQB5";
        pub const build_zig = @import("eggzon-0.1.1-POI_7YFmAAAqPZv5fGps6kcdNv9Aot7vsO2kTssuDQB5");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "parser_toolkit", "parser_toolkit-0.1.0-baYGPQVCEwD6kyfhjQftftBFitpQAb7RXLOPkWl_4X37" },
        };
    };
    pub const @"ihex-0.1.0-1POu25EyAADaasaxKmaex5A6D_4cohzZkOW4qpn_mav0" = struct {
        pub const build_root = "C:\\Users\\wenji\\AppData\\Local\\zig\\p\\ihex-0.1.0-1POu25EyAADaasaxKmaex5A6D_4cohzZkOW4qpn_mav0";
        pub const build_zig = @import("ihex-0.1.0-1POu25EyAADaasaxKmaex5A6D_4cohzZkOW4qpn_mav0");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
        };
    };
    pub const @"libxml2-0.0.0-Kr0Y1Ac4ngAiRuFTS2qMO9j-KZsD0PKFKKXoZjynTHLq" = struct {
        pub const build_root = "C:\\Users\\wenji\\AppData\\Local\\zig\\p\\libxml2-0.0.0-Kr0Y1Ac4ngAiRuFTS2qMO9j-KZsD0PKFKKXoZjynTHLq";
        pub const build_zig = @import("libxml2-0.0.0-Kr0Y1Ac4ngAiRuFTS2qMO9j-KZsD0PKFKKXoZjynTHLq");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
        };
    };
    pub const @"parser_toolkit-0.1.0-baYGPQVCEwD6kyfhjQftftBFitpQAb7RXLOPkWl_4X37" = struct {
        pub const build_root = "C:\\Users\\wenji\\AppData\\Local\\zig\\p\\parser_toolkit-0.1.0-baYGPQVCEwD6kyfhjQftftBFitpQAb7RXLOPkWl_4X37";
        pub const build_zig = @import("parser_toolkit-0.1.0-baYGPQVCEwD6kyfhjQftftBFitpQAb7RXLOPkWl_4X37");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
        };
    };
    pub const @"serial-0.0.1-PoeRzF60AAAN8Iu0yXTIX-t3DVzsnmN7vWHKM2HA2Zbq" = struct {
        pub const build_root = "C:\\Users\\wenji\\AppData\\Local\\zig\\p\\serial-0.0.1-PoeRzF60AAAN8Iu0yXTIX-t3DVzsnmN7vWHKM2HA2Zbq";
        pub const build_zig = @import("serial-0.0.1-PoeRzF60AAAN8Iu0yXTIX-t3DVzsnmN7vWHKM2HA2Zbq");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
        };
    };
    pub const @"sqlite3-3.51.0-DMxLWssOAABZ8cAvU_LfBIbp0kZjm824PU8sSLXpEDdr" = struct {
        pub const build_root = "C:\\Users\\wenji\\AppData\\Local\\zig\\p\\sqlite3-3.51.0-DMxLWssOAABZ8cAvU_LfBIbp0kZjm824PU8sSLXpEDdr";
        pub const build_zig = @import("sqlite3-3.51.0-DMxLWssOAABZ8cAvU_LfBIbp0kZjm824PU8sSLXpEDdr");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "sqlite3", "N-V-__8AALNYqgDpBBECZ3Jn_VpVGjX4xX7uTSZg00tYjmy3" },
        };
    };
    pub const @"zqlite-0.0.0-RWLaY_y_mADh2LdbDrG_2HT2dBAcsAR8Jig_7-dOJd0B" = struct {
        pub const build_root = "C:\\Users\\wenji\\AppData\\Local\\zig\\p\\zqlite-0.0.0-RWLaY_y_mADh2LdbDrG_2HT2dBAcsAR8Jig_7-dOJd0B";
        pub const build_zig = @import("zqlite-0.0.0-RWLaY_y_mADh2LdbDrG_2HT2dBAcsAR8Jig_7-dOJd0B");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
        };
    };
};

pub const root_deps: []const struct { []const u8, []const u8 } = &.{
    .{ "microzig", "..\\..\\ioc2microzig\\microzig" },
};
