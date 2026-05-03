const board = @import("board.zig");
const board_init = @import("board_init.zig");
// USER CODE BEGIN app.imports
const microzig = @import("microzig");
const config = @import("config.zig");
const display = @import("display.zig");
const dht11 = @import("dht11.zig");
// USER CODE END app.imports

// USER CODE BEGIN app.decls
const stm32 = microzig.hal;
// USER CODE END app.decls

pub fn run() !void {
    _ = board.pins; // Generated pin aliases live here.
    _ = board_init.pins; // Runtime pin handles initialized by board_init.init().
    _ = board_init.pwm; // Generated PWM helpers, when CubeMX config contains PWM.
    // USER CODE BEGIN app.run.setup
    stm32.time.init_timer(.TIM3);
    dht11.init();
    display.init();
    display.drawDashboard(.waiting);
    // USER CODE END app.run.setup

    while (true) {
        // USER CODE BEGIN app.run.loop
        const reading = dht11.read() catch {
            display.drawDashboard(.waiting);
            stm32.time.sleep_ms(config.display.refresh_ms);
            continue;
        };

        display.drawDashboard(.{ .ready = .{
            .temperature = reading.temperature,
            .humidity = reading.humidity,
        } });
        stm32.time.sleep_ms(config.display.refresh_ms);
        // USER CODE END app.run.loop
    }
}

// USER CODE BEGIN app.helpers
// USER CODE END app.helpers

// USER CODE BEGIN app.callbacks
// USER CODE END app.callbacks

