pub const display = struct {
    pub const refresh_ms: u32 = 2000;
    pub const title_x: u8 = 43;
    pub const title_y: u8 = 9;
};

pub const oled = struct {
    pub const address: u7 = 0x3C;
    pub const timeout_ms: u32 = 100;
};

pub const dht11 = struct {
    pub const start_low_ms: u32 = 20;
    pub const start_release_us: u32 = 30;
    pub const edge_timeout_us: u64 = 100;
    pub const data_low_timeout_us: u64 = 120;
    pub const one_threshold_us: u64 = 45;
};
