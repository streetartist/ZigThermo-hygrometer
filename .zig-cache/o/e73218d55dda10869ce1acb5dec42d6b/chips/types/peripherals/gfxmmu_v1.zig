const microzig = @import("microzig");
const mmio = microzig.mmio;

const types = @import("../../types.zig");

pub const BM192 = enum(u1) {
    /// 256 blocks per line.
    @"256BlocksPerLine" = 0x0,
    /// 192 blocks per line.
    @"192BlocksPerLine" = 0x1,
};

/// GFXMMU.
pub const GFXMMU = extern struct {
    /// GFXMMU configuration register.
    /// offset: 0x00
    CR: mmio.Mmio(packed struct(u32) {
        /// (1/4 of BOIE) Buffer overflow interrupt enable. This bit enables the buffer 0 overflow interrupt.
        @"BOIE[0]": u1,
        /// (2/4 of BOIE) Buffer overflow interrupt enable. This bit enables the buffer 0 overflow interrupt.
        @"BOIE[1]": u1,
        /// (3/4 of BOIE) Buffer overflow interrupt enable. This bit enables the buffer 0 overflow interrupt.
        @"BOIE[2]": u1,
        /// (4/4 of BOIE) Buffer overflow interrupt enable. This bit enables the buffer 0 overflow interrupt.
        @"BOIE[3]": u1,
        /// AHB master error interrupt enable. This bit enables the AHB master error interrupt.
        AMEIE: u1,
        reserved6: u1 = 0,
        /// (1/1 of BM) 192 Block mode. This bit defines the number of blocks per line.
        @"BM[0]": BM192,
        padding: u25 = 0,
    }),
    /// GFXMMU status register.
    /// offset: 0x04
    SR: mmio.Mmio(packed struct(u32) {
        /// (1/4 of BOF) Buffer overflow flag. This bit is set when an overflow occurs during the offset calculation of the buffer 0. It is cleared by writing 1 to CB0OF.
        @"BOF[0]": u1,
        /// (2/4 of BOF) Buffer overflow flag. This bit is set when an overflow occurs during the offset calculation of the buffer 0. It is cleared by writing 1 to CB0OF.
        @"BOF[1]": u1,
        /// (3/4 of BOF) Buffer overflow flag. This bit is set when an overflow occurs during the offset calculation of the buffer 0. It is cleared by writing 1 to CB0OF.
        @"BOF[2]": u1,
        /// (4/4 of BOF) Buffer overflow flag. This bit is set when an overflow occurs during the offset calculation of the buffer 0. It is cleared by writing 1 to CB0OF.
        @"BOF[3]": u1,
        /// AHB master error flag. This bit is set when an AHB error happens during a transaction. It is cleared by writing 1 to CAMEF.
        AMEF: u1,
        padding: u27 = 0,
    }),
    /// GFXMMU flag clear register.
    /// offset: 0x08
    FCR: mmio.Mmio(packed struct(u32) {
        /// (1/4 of CBOF) Clear buffer overflow flag. Writing 1 clears the buffer 0 overflow flag in the GFXMMU_SR register.
        @"CBOF[0]": u1,
        /// (2/4 of CBOF) Clear buffer overflow flag. Writing 1 clears the buffer 0 overflow flag in the GFXMMU_SR register.
        @"CBOF[1]": u1,
        /// (3/4 of CBOF) Clear buffer overflow flag. Writing 1 clears the buffer 0 overflow flag in the GFXMMU_SR register.
        @"CBOF[2]": u1,
        /// (4/4 of CBOF) Clear buffer overflow flag. Writing 1 clears the buffer 0 overflow flag in the GFXMMU_SR register.
        @"CBOF[3]": u1,
        /// Clear AHB master error flag. Writing 1 clears the AHB master error flag in the GFXMMU_SR register.
        CAMEF: u1,
        padding: u27 = 0,
    }),
    /// offset: 0x0c
    reserved12: [4]u8,
    /// GFXMMU default value register.
    /// offset: 0x10
    DVR: mmio.Mmio(packed struct(u32) {
        /// Default value. This field indicates the default 32-bit value which is returned when a master accesses a virtual memory location not physically mapped.
        DV: u32,
    }),
    /// offset: 0x14
    reserved20: [12]u8,
    /// GFXMMU buffer 0 configuration register.
    /// offset: 0x20
    BCR: [4]mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Physical buffer offset. Offset of the physical buffer.
        PBO: u19,
        /// Physical buffer base address. Base address MSB of the physical buffer.
        PBBA: u9,
    }),
    /// offset: 0x30
    reserved48: [4048]u8,
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1000
    @"LUTL[0]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1004
    @"LUTH[0]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1008
    @"LUTL[1]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x100c
    @"LUTH[1]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1010
    @"LUTL[2]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1014
    @"LUTH[2]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1018
    @"LUTL[3]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x101c
    @"LUTH[3]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1020
    @"LUTL[4]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1024
    @"LUTH[4]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1028
    @"LUTL[5]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x102c
    @"LUTH[5]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1030
    @"LUTL[6]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1034
    @"LUTH[6]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1038
    @"LUTL[7]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x103c
    @"LUTH[7]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1040
    @"LUTL[8]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1044
    @"LUTH[8]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1048
    @"LUTL[9]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x104c
    @"LUTH[9]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1050
    @"LUTL[10]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1054
    @"LUTH[10]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1058
    @"LUTL[11]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x105c
    @"LUTH[11]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1060
    @"LUTL[12]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1064
    @"LUTH[12]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1068
    @"LUTL[13]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x106c
    @"LUTH[13]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1070
    @"LUTL[14]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1074
    @"LUTH[14]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1078
    @"LUTL[15]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x107c
    @"LUTH[15]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1080
    @"LUTL[16]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1084
    @"LUTH[16]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1088
    @"LUTL[17]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x108c
    @"LUTH[17]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1090
    @"LUTL[18]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1094
    @"LUTH[18]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1098
    @"LUTL[19]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x109c
    @"LUTH[19]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x10a0
    @"LUTL[20]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x10a4
    @"LUTH[20]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x10a8
    @"LUTL[21]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x10ac
    @"LUTH[21]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x10b0
    @"LUTL[22]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x10b4
    @"LUTH[22]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x10b8
    @"LUTL[23]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x10bc
    @"LUTH[23]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x10c0
    @"LUTL[24]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x10c4
    @"LUTH[24]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x10c8
    @"LUTL[25]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x10cc
    @"LUTH[25]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x10d0
    @"LUTL[26]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x10d4
    @"LUTH[26]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x10d8
    @"LUTL[27]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x10dc
    @"LUTH[27]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x10e0
    @"LUTL[28]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x10e4
    @"LUTH[28]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x10e8
    @"LUTL[29]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x10ec
    @"LUTH[29]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x10f0
    @"LUTL[30]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x10f4
    @"LUTH[30]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x10f8
    @"LUTL[31]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x10fc
    @"LUTH[31]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1100
    @"LUTL[32]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1104
    @"LUTH[32]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1108
    @"LUTL[33]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x110c
    @"LUTH[33]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1110
    @"LUTL[34]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1114
    @"LUTH[34]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1118
    @"LUTL[35]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x111c
    @"LUTH[35]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1120
    @"LUTL[36]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1124
    @"LUTH[36]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1128
    @"LUTL[37]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x112c
    @"LUTH[37]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1130
    @"LUTL[38]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1134
    @"LUTH[38]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1138
    @"LUTL[39]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x113c
    @"LUTH[39]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1140
    @"LUTL[40]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1144
    @"LUTH[40]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1148
    @"LUTL[41]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x114c
    @"LUTH[41]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1150
    @"LUTL[42]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1154
    @"LUTH[42]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1158
    @"LUTL[43]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x115c
    @"LUTH[43]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1160
    @"LUTL[44]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1164
    @"LUTH[44]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1168
    @"LUTL[45]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x116c
    @"LUTH[45]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1170
    @"LUTL[46]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1174
    @"LUTH[46]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1178
    @"LUTL[47]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x117c
    @"LUTH[47]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1180
    @"LUTL[48]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1184
    @"LUTH[48]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1188
    @"LUTL[49]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x118c
    @"LUTH[49]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1190
    @"LUTL[50]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1194
    @"LUTH[50]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1198
    @"LUTL[51]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x119c
    @"LUTH[51]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x11a0
    @"LUTL[52]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x11a4
    @"LUTH[52]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x11a8
    @"LUTL[53]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x11ac
    @"LUTH[53]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x11b0
    @"LUTL[54]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x11b4
    @"LUTH[54]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x11b8
    @"LUTL[55]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x11bc
    @"LUTH[55]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x11c0
    @"LUTL[56]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x11c4
    @"LUTH[56]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x11c8
    @"LUTL[57]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x11cc
    @"LUTH[57]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x11d0
    @"LUTL[58]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x11d4
    @"LUTH[58]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x11d8
    @"LUTL[59]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x11dc
    @"LUTH[59]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x11e0
    @"LUTL[60]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x11e4
    @"LUTH[60]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x11e8
    @"LUTL[61]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x11ec
    @"LUTH[61]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x11f0
    @"LUTL[62]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x11f4
    @"LUTH[62]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x11f8
    @"LUTL[63]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x11fc
    @"LUTH[63]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1200
    @"LUTL[64]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1204
    @"LUTH[64]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1208
    @"LUTL[65]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x120c
    @"LUTH[65]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1210
    @"LUTL[66]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1214
    @"LUTH[66]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1218
    @"LUTL[67]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x121c
    @"LUTH[67]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1220
    @"LUTL[68]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1224
    @"LUTH[68]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1228
    @"LUTL[69]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x122c
    @"LUTH[69]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1230
    @"LUTL[70]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1234
    @"LUTH[70]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1238
    @"LUTL[71]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x123c
    @"LUTH[71]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1240
    @"LUTL[72]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1244
    @"LUTH[72]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1248
    @"LUTL[73]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x124c
    @"LUTH[73]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1250
    @"LUTL[74]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1254
    @"LUTH[74]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1258
    @"LUTL[75]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x125c
    @"LUTH[75]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1260
    @"LUTL[76]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1264
    @"LUTH[76]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1268
    @"LUTL[77]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x126c
    @"LUTH[77]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1270
    @"LUTL[78]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1274
    @"LUTH[78]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1278
    @"LUTL[79]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x127c
    @"LUTH[79]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1280
    @"LUTL[80]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1284
    @"LUTH[80]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1288
    @"LUTL[81]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x128c
    @"LUTH[81]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1290
    @"LUTL[82]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1294
    @"LUTH[82]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1298
    @"LUTL[83]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x129c
    @"LUTH[83]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x12a0
    @"LUTL[84]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x12a4
    @"LUTH[84]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x12a8
    @"LUTL[85]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x12ac
    @"LUTH[85]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x12b0
    @"LUTL[86]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x12b4
    @"LUTH[86]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x12b8
    @"LUTL[87]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x12bc
    @"LUTH[87]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x12c0
    @"LUTL[88]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x12c4
    @"LUTH[88]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x12c8
    @"LUTL[89]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x12cc
    @"LUTH[89]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x12d0
    @"LUTL[90]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x12d4
    @"LUTH[90]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x12d8
    @"LUTL[91]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x12dc
    @"LUTH[91]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x12e0
    @"LUTL[92]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x12e4
    @"LUTH[92]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x12e8
    @"LUTL[93]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x12ec
    @"LUTH[93]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x12f0
    @"LUTL[94]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x12f4
    @"LUTH[94]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x12f8
    @"LUTL[95]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x12fc
    @"LUTH[95]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1300
    @"LUTL[96]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1304
    @"LUTH[96]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1308
    @"LUTL[97]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x130c
    @"LUTH[97]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1310
    @"LUTL[98]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1314
    @"LUTH[98]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1318
    @"LUTL[99]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x131c
    @"LUTH[99]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1320
    @"LUTL[100]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1324
    @"LUTH[100]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1328
    @"LUTL[101]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x132c
    @"LUTH[101]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1330
    @"LUTL[102]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1334
    @"LUTH[102]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1338
    @"LUTL[103]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x133c
    @"LUTH[103]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1340
    @"LUTL[104]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1344
    @"LUTH[104]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1348
    @"LUTL[105]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x134c
    @"LUTH[105]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1350
    @"LUTL[106]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1354
    @"LUTH[106]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1358
    @"LUTL[107]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x135c
    @"LUTH[107]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1360
    @"LUTL[108]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1364
    @"LUTH[108]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1368
    @"LUTL[109]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x136c
    @"LUTH[109]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1370
    @"LUTL[110]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1374
    @"LUTH[110]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1378
    @"LUTL[111]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x137c
    @"LUTH[111]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1380
    @"LUTL[112]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1384
    @"LUTH[112]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1388
    @"LUTL[113]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x138c
    @"LUTH[113]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1390
    @"LUTL[114]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1394
    @"LUTH[114]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1398
    @"LUTL[115]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x139c
    @"LUTH[115]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x13a0
    @"LUTL[116]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x13a4
    @"LUTH[116]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x13a8
    @"LUTL[117]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x13ac
    @"LUTH[117]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x13b0
    @"LUTL[118]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x13b4
    @"LUTH[118]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x13b8
    @"LUTL[119]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x13bc
    @"LUTH[119]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x13c0
    @"LUTL[120]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x13c4
    @"LUTH[120]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x13c8
    @"LUTL[121]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x13cc
    @"LUTH[121]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x13d0
    @"LUTL[122]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x13d4
    @"LUTH[122]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x13d8
    @"LUTL[123]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x13dc
    @"LUTH[123]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x13e0
    @"LUTL[124]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x13e4
    @"LUTH[124]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x13e8
    @"LUTL[125]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x13ec
    @"LUTH[125]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x13f0
    @"LUTL[126]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x13f4
    @"LUTH[126]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x13f8
    @"LUTL[127]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x13fc
    @"LUTH[127]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1400
    @"LUTL[128]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1404
    @"LUTH[128]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1408
    @"LUTL[129]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x140c
    @"LUTH[129]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1410
    @"LUTL[130]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1414
    @"LUTH[130]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1418
    @"LUTL[131]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x141c
    @"LUTH[131]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1420
    @"LUTL[132]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1424
    @"LUTH[132]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1428
    @"LUTL[133]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x142c
    @"LUTH[133]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1430
    @"LUTL[134]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1434
    @"LUTH[134]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1438
    @"LUTL[135]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x143c
    @"LUTH[135]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1440
    @"LUTL[136]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1444
    @"LUTH[136]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1448
    @"LUTL[137]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x144c
    @"LUTH[137]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1450
    @"LUTL[138]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1454
    @"LUTH[138]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1458
    @"LUTL[139]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x145c
    @"LUTH[139]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1460
    @"LUTL[140]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1464
    @"LUTH[140]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1468
    @"LUTL[141]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x146c
    @"LUTH[141]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1470
    @"LUTL[142]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1474
    @"LUTH[142]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1478
    @"LUTL[143]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x147c
    @"LUTH[143]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1480
    @"LUTL[144]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1484
    @"LUTH[144]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1488
    @"LUTL[145]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x148c
    @"LUTH[145]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1490
    @"LUTL[146]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1494
    @"LUTH[146]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1498
    @"LUTL[147]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x149c
    @"LUTH[147]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x14a0
    @"LUTL[148]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x14a4
    @"LUTH[148]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x14a8
    @"LUTL[149]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x14ac
    @"LUTH[149]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x14b0
    @"LUTL[150]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x14b4
    @"LUTH[150]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x14b8
    @"LUTL[151]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x14bc
    @"LUTH[151]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x14c0
    @"LUTL[152]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x14c4
    @"LUTH[152]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x14c8
    @"LUTL[153]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x14cc
    @"LUTH[153]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x14d0
    @"LUTL[154]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x14d4
    @"LUTH[154]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x14d8
    @"LUTL[155]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x14dc
    @"LUTH[155]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x14e0
    @"LUTL[156]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x14e4
    @"LUTH[156]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x14e8
    @"LUTL[157]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x14ec
    @"LUTH[157]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x14f0
    @"LUTL[158]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x14f4
    @"LUTH[158]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x14f8
    @"LUTL[159]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x14fc
    @"LUTH[159]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1500
    @"LUTL[160]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1504
    @"LUTH[160]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1508
    @"LUTL[161]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x150c
    @"LUTH[161]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1510
    @"LUTL[162]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1514
    @"LUTH[162]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1518
    @"LUTL[163]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x151c
    @"LUTH[163]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1520
    @"LUTL[164]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1524
    @"LUTH[164]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1528
    @"LUTL[165]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x152c
    @"LUTH[165]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1530
    @"LUTL[166]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1534
    @"LUTH[166]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1538
    @"LUTL[167]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x153c
    @"LUTH[167]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1540
    @"LUTL[168]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1544
    @"LUTH[168]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1548
    @"LUTL[169]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x154c
    @"LUTH[169]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1550
    @"LUTL[170]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1554
    @"LUTH[170]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1558
    @"LUTL[171]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x155c
    @"LUTH[171]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1560
    @"LUTL[172]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1564
    @"LUTH[172]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1568
    @"LUTL[173]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x156c
    @"LUTH[173]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1570
    @"LUTL[174]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1574
    @"LUTH[174]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1578
    @"LUTL[175]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x157c
    @"LUTH[175]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1580
    @"LUTL[176]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1584
    @"LUTH[176]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1588
    @"LUTL[177]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x158c
    @"LUTH[177]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1590
    @"LUTL[178]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1594
    @"LUTH[178]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1598
    @"LUTL[179]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x159c
    @"LUTH[179]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x15a0
    @"LUTL[180]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x15a4
    @"LUTH[180]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x15a8
    @"LUTL[181]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x15ac
    @"LUTH[181]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x15b0
    @"LUTL[182]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x15b4
    @"LUTH[182]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x15b8
    @"LUTL[183]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x15bc
    @"LUTH[183]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x15c0
    @"LUTL[184]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x15c4
    @"LUTH[184]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x15c8
    @"LUTL[185]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x15cc
    @"LUTH[185]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x15d0
    @"LUTL[186]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x15d4
    @"LUTH[186]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x15d8
    @"LUTL[187]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x15dc
    @"LUTH[187]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x15e0
    @"LUTL[188]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x15e4
    @"LUTH[188]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x15e8
    @"LUTL[189]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x15ec
    @"LUTH[189]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x15f0
    @"LUTL[190]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x15f4
    @"LUTH[190]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x15f8
    @"LUTL[191]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x15fc
    @"LUTH[191]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1600
    @"LUTL[192]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1604
    @"LUTH[192]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1608
    @"LUTL[193]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x160c
    @"LUTH[193]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1610
    @"LUTL[194]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1614
    @"LUTH[194]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1618
    @"LUTL[195]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x161c
    @"LUTH[195]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1620
    @"LUTL[196]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1624
    @"LUTH[196]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1628
    @"LUTL[197]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x162c
    @"LUTH[197]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1630
    @"LUTL[198]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1634
    @"LUTH[198]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1638
    @"LUTL[199]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x163c
    @"LUTH[199]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1640
    @"LUTL[200]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1644
    @"LUTH[200]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1648
    @"LUTL[201]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x164c
    @"LUTH[201]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1650
    @"LUTL[202]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1654
    @"LUTH[202]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1658
    @"LUTL[203]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x165c
    @"LUTH[203]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1660
    @"LUTL[204]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1664
    @"LUTH[204]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1668
    @"LUTL[205]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x166c
    @"LUTH[205]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1670
    @"LUTL[206]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1674
    @"LUTH[206]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1678
    @"LUTL[207]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x167c
    @"LUTH[207]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1680
    @"LUTL[208]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1684
    @"LUTH[208]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1688
    @"LUTL[209]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x168c
    @"LUTH[209]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1690
    @"LUTL[210]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1694
    @"LUTH[210]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1698
    @"LUTL[211]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x169c
    @"LUTH[211]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x16a0
    @"LUTL[212]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x16a4
    @"LUTH[212]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x16a8
    @"LUTL[213]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x16ac
    @"LUTH[213]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x16b0
    @"LUTL[214]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x16b4
    @"LUTH[214]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x16b8
    @"LUTL[215]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x16bc
    @"LUTH[215]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x16c0
    @"LUTL[216]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x16c4
    @"LUTH[216]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x16c8
    @"LUTL[217]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x16cc
    @"LUTH[217]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x16d0
    @"LUTL[218]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x16d4
    @"LUTH[218]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x16d8
    @"LUTL[219]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x16dc
    @"LUTH[219]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x16e0
    @"LUTL[220]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x16e4
    @"LUTH[220]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x16e8
    @"LUTL[221]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x16ec
    @"LUTH[221]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x16f0
    @"LUTL[222]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x16f4
    @"LUTH[222]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x16f8
    @"LUTL[223]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x16fc
    @"LUTH[223]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1700
    @"LUTL[224]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1704
    @"LUTH[224]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1708
    @"LUTL[225]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x170c
    @"LUTH[225]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1710
    @"LUTL[226]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1714
    @"LUTH[226]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1718
    @"LUTL[227]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x171c
    @"LUTH[227]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1720
    @"LUTL[228]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1724
    @"LUTH[228]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1728
    @"LUTL[229]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x172c
    @"LUTH[229]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1730
    @"LUTL[230]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1734
    @"LUTH[230]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1738
    @"LUTL[231]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x173c
    @"LUTH[231]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1740
    @"LUTL[232]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1744
    @"LUTH[232]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1748
    @"LUTL[233]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x174c
    @"LUTH[233]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1750
    @"LUTL[234]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1754
    @"LUTH[234]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1758
    @"LUTL[235]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x175c
    @"LUTH[235]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1760
    @"LUTL[236]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1764
    @"LUTH[236]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1768
    @"LUTL[237]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x176c
    @"LUTH[237]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1770
    @"LUTL[238]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1774
    @"LUTH[238]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1778
    @"LUTL[239]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x177c
    @"LUTH[239]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1780
    @"LUTL[240]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1784
    @"LUTH[240]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1788
    @"LUTL[241]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x178c
    @"LUTH[241]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1790
    @"LUTL[242]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1794
    @"LUTH[242]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1798
    @"LUTL[243]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x179c
    @"LUTH[243]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x17a0
    @"LUTL[244]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x17a4
    @"LUTH[244]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x17a8
    @"LUTL[245]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x17ac
    @"LUTH[245]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x17b0
    @"LUTL[246]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x17b4
    @"LUTH[246]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x17b8
    @"LUTL[247]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x17bc
    @"LUTH[247]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x17c0
    @"LUTL[248]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x17c4
    @"LUTH[248]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x17c8
    @"LUTL[249]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x17cc
    @"LUTH[249]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x17d0
    @"LUTL[250]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x17d4
    @"LUTH[250]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x17d8
    @"LUTL[251]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x17dc
    @"LUTH[251]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x17e0
    @"LUTL[252]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x17e4
    @"LUTH[252]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x17e8
    @"LUTL[253]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x17ec
    @"LUTH[253]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x17f0
    @"LUTL[254]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x17f4
    @"LUTH[254]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x17f8
    @"LUTL[255]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x17fc
    @"LUTH[255]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1800
    @"LUTL[256]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1804
    @"LUTH[256]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1808
    @"LUTL[257]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x180c
    @"LUTH[257]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1810
    @"LUTL[258]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1814
    @"LUTH[258]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1818
    @"LUTL[259]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x181c
    @"LUTH[259]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1820
    @"LUTL[260]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1824
    @"LUTH[260]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1828
    @"LUTL[261]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x182c
    @"LUTH[261]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1830
    @"LUTL[262]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1834
    @"LUTH[262]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1838
    @"LUTL[263]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x183c
    @"LUTH[263]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1840
    @"LUTL[264]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1844
    @"LUTH[264]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1848
    @"LUTL[265]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x184c
    @"LUTH[265]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1850
    @"LUTL[266]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1854
    @"LUTH[266]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1858
    @"LUTL[267]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x185c
    @"LUTH[267]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1860
    @"LUTL[268]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1864
    @"LUTH[268]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1868
    @"LUTL[269]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x186c
    @"LUTH[269]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1870
    @"LUTL[270]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1874
    @"LUTH[270]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1878
    @"LUTL[271]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x187c
    @"LUTH[271]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1880
    @"LUTL[272]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1884
    @"LUTH[272]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1888
    @"LUTL[273]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x188c
    @"LUTH[273]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1890
    @"LUTL[274]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1894
    @"LUTH[274]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1898
    @"LUTL[275]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x189c
    @"LUTH[275]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x18a0
    @"LUTL[276]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x18a4
    @"LUTH[276]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x18a8
    @"LUTL[277]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x18ac
    @"LUTH[277]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x18b0
    @"LUTL[278]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x18b4
    @"LUTH[278]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x18b8
    @"LUTL[279]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x18bc
    @"LUTH[279]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x18c0
    @"LUTL[280]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x18c4
    @"LUTH[280]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x18c8
    @"LUTL[281]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x18cc
    @"LUTH[281]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x18d0
    @"LUTL[282]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x18d4
    @"LUTH[282]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x18d8
    @"LUTL[283]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x18dc
    @"LUTH[283]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x18e0
    @"LUTL[284]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x18e4
    @"LUTH[284]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x18e8
    @"LUTL[285]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x18ec
    @"LUTH[285]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x18f0
    @"LUTL[286]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x18f4
    @"LUTH[286]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x18f8
    @"LUTL[287]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x18fc
    @"LUTH[287]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1900
    @"LUTL[288]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1904
    @"LUTH[288]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1908
    @"LUTL[289]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x190c
    @"LUTH[289]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1910
    @"LUTL[290]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1914
    @"LUTH[290]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1918
    @"LUTL[291]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x191c
    @"LUTH[291]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1920
    @"LUTL[292]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1924
    @"LUTH[292]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1928
    @"LUTL[293]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x192c
    @"LUTH[293]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1930
    @"LUTL[294]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1934
    @"LUTH[294]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1938
    @"LUTL[295]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x193c
    @"LUTH[295]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1940
    @"LUTL[296]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1944
    @"LUTH[296]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1948
    @"LUTL[297]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x194c
    @"LUTH[297]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1950
    @"LUTL[298]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1954
    @"LUTH[298]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1958
    @"LUTL[299]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x195c
    @"LUTH[299]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1960
    @"LUTL[300]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1964
    @"LUTH[300]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1968
    @"LUTL[301]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x196c
    @"LUTH[301]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1970
    @"LUTL[302]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1974
    @"LUTH[302]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1978
    @"LUTL[303]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x197c
    @"LUTH[303]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1980
    @"LUTL[304]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1984
    @"LUTH[304]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1988
    @"LUTL[305]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x198c
    @"LUTH[305]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1990
    @"LUTL[306]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1994
    @"LUTH[306]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1998
    @"LUTL[307]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x199c
    @"LUTH[307]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x19a0
    @"LUTL[308]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x19a4
    @"LUTH[308]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x19a8
    @"LUTL[309]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x19ac
    @"LUTH[309]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x19b0
    @"LUTL[310]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x19b4
    @"LUTH[310]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x19b8
    @"LUTL[311]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x19bc
    @"LUTH[311]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x19c0
    @"LUTL[312]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x19c4
    @"LUTH[312]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x19c8
    @"LUTL[313]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x19cc
    @"LUTH[313]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x19d0
    @"LUTL[314]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x19d4
    @"LUTH[314]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x19d8
    @"LUTL[315]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x19dc
    @"LUTH[315]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x19e0
    @"LUTL[316]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x19e4
    @"LUTH[316]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x19e8
    @"LUTL[317]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x19ec
    @"LUTH[317]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x19f0
    @"LUTL[318]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x19f4
    @"LUTH[318]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x19f8
    @"LUTL[319]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x19fc
    @"LUTH[319]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1a00
    @"LUTL[320]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1a04
    @"LUTH[320]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1a08
    @"LUTL[321]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1a0c
    @"LUTH[321]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1a10
    @"LUTL[322]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1a14
    @"LUTH[322]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1a18
    @"LUTL[323]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1a1c
    @"LUTH[323]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1a20
    @"LUTL[324]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1a24
    @"LUTH[324]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1a28
    @"LUTL[325]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1a2c
    @"LUTH[325]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1a30
    @"LUTL[326]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1a34
    @"LUTH[326]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1a38
    @"LUTL[327]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1a3c
    @"LUTH[327]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1a40
    @"LUTL[328]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1a44
    @"LUTH[328]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1a48
    @"LUTL[329]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1a4c
    @"LUTH[329]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1a50
    @"LUTL[330]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1a54
    @"LUTH[330]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1a58
    @"LUTL[331]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1a5c
    @"LUTH[331]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1a60
    @"LUTL[332]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1a64
    @"LUTH[332]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1a68
    @"LUTL[333]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1a6c
    @"LUTH[333]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1a70
    @"LUTL[334]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1a74
    @"LUTH[334]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1a78
    @"LUTL[335]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1a7c
    @"LUTH[335]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1a80
    @"LUTL[336]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1a84
    @"LUTH[336]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1a88
    @"LUTL[337]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1a8c
    @"LUTH[337]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1a90
    @"LUTL[338]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1a94
    @"LUTH[338]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1a98
    @"LUTL[339]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1a9c
    @"LUTH[339]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1aa0
    @"LUTL[340]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1aa4
    @"LUTH[340]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1aa8
    @"LUTL[341]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1aac
    @"LUTH[341]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1ab0
    @"LUTL[342]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1ab4
    @"LUTH[342]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1ab8
    @"LUTL[343]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1abc
    @"LUTH[343]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1ac0
    @"LUTL[344]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1ac4
    @"LUTH[344]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1ac8
    @"LUTL[345]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1acc
    @"LUTH[345]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1ad0
    @"LUTL[346]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1ad4
    @"LUTH[346]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1ad8
    @"LUTL[347]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1adc
    @"LUTH[347]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1ae0
    @"LUTL[348]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1ae4
    @"LUTH[348]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1ae8
    @"LUTL[349]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1aec
    @"LUTH[349]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1af0
    @"LUTL[350]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1af4
    @"LUTH[350]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1af8
    @"LUTL[351]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1afc
    @"LUTH[351]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1b00
    @"LUTL[352]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1b04
    @"LUTH[352]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1b08
    @"LUTL[353]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1b0c
    @"LUTH[353]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1b10
    @"LUTL[354]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1b14
    @"LUTH[354]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1b18
    @"LUTL[355]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1b1c
    @"LUTH[355]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1b20
    @"LUTL[356]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1b24
    @"LUTH[356]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1b28
    @"LUTL[357]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1b2c
    @"LUTH[357]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1b30
    @"LUTL[358]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1b34
    @"LUTH[358]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1b38
    @"LUTL[359]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1b3c
    @"LUTH[359]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1b40
    @"LUTL[360]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1b44
    @"LUTH[360]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1b48
    @"LUTL[361]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1b4c
    @"LUTH[361]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1b50
    @"LUTL[362]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1b54
    @"LUTH[362]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1b58
    @"LUTL[363]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1b5c
    @"LUTH[363]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1b60
    @"LUTL[364]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1b64
    @"LUTH[364]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1b68
    @"LUTL[365]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1b6c
    @"LUTH[365]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1b70
    @"LUTL[366]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1b74
    @"LUTH[366]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1b78
    @"LUTL[367]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1b7c
    @"LUTH[367]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1b80
    @"LUTL[368]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1b84
    @"LUTH[368]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1b88
    @"LUTL[369]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1b8c
    @"LUTH[369]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1b90
    @"LUTL[370]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1b94
    @"LUTH[370]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1b98
    @"LUTL[371]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1b9c
    @"LUTH[371]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1ba0
    @"LUTL[372]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1ba4
    @"LUTH[372]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1ba8
    @"LUTL[373]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1bac
    @"LUTH[373]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1bb0
    @"LUTL[374]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1bb4
    @"LUTH[374]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1bb8
    @"LUTL[375]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1bbc
    @"LUTH[375]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1bc0
    @"LUTL[376]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1bc4
    @"LUTH[376]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1bc8
    @"LUTL[377]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1bcc
    @"LUTH[377]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1bd0
    @"LUTL[378]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1bd4
    @"LUTH[378]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1bd8
    @"LUTL[379]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1bdc
    @"LUTH[379]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1be0
    @"LUTL[380]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1be4
    @"LUTH[380]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1be8
    @"LUTL[381]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1bec
    @"LUTH[381]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1bf0
    @"LUTL[382]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1bf4
    @"LUTH[382]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1bf8
    @"LUTL[383]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1bfc
    @"LUTH[383]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1c00
    @"LUTL[384]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1c04
    @"LUTH[384]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1c08
    @"LUTL[385]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1c0c
    @"LUTH[385]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1c10
    @"LUTL[386]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1c14
    @"LUTH[386]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1c18
    @"LUTL[387]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1c1c
    @"LUTH[387]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1c20
    @"LUTL[388]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1c24
    @"LUTH[388]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1c28
    @"LUTL[389]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1c2c
    @"LUTH[389]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1c30
    @"LUTL[390]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1c34
    @"LUTH[390]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1c38
    @"LUTL[391]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1c3c
    @"LUTH[391]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1c40
    @"LUTL[392]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1c44
    @"LUTH[392]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1c48
    @"LUTL[393]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1c4c
    @"LUTH[393]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1c50
    @"LUTL[394]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1c54
    @"LUTH[394]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1c58
    @"LUTL[395]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1c5c
    @"LUTH[395]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1c60
    @"LUTL[396]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1c64
    @"LUTH[396]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1c68
    @"LUTL[397]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1c6c
    @"LUTH[397]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1c70
    @"LUTL[398]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1c74
    @"LUTH[398]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1c78
    @"LUTL[399]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1c7c
    @"LUTH[399]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1c80
    @"LUTL[400]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1c84
    @"LUTH[400]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1c88
    @"LUTL[401]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1c8c
    @"LUTH[401]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1c90
    @"LUTL[402]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1c94
    @"LUTH[402]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1c98
    @"LUTL[403]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1c9c
    @"LUTH[403]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1ca0
    @"LUTL[404]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1ca4
    @"LUTH[404]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1ca8
    @"LUTL[405]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1cac
    @"LUTH[405]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1cb0
    @"LUTL[406]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1cb4
    @"LUTH[406]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1cb8
    @"LUTL[407]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1cbc
    @"LUTH[407]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1cc0
    @"LUTL[408]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1cc4
    @"LUTH[408]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1cc8
    @"LUTL[409]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1ccc
    @"LUTH[409]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1cd0
    @"LUTL[410]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1cd4
    @"LUTH[410]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1cd8
    @"LUTL[411]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1cdc
    @"LUTH[411]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1ce0
    @"LUTL[412]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1ce4
    @"LUTH[412]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1ce8
    @"LUTL[413]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1cec
    @"LUTH[413]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1cf0
    @"LUTL[414]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1cf4
    @"LUTH[414]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1cf8
    @"LUTL[415]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1cfc
    @"LUTH[415]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1d00
    @"LUTL[416]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1d04
    @"LUTH[416]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1d08
    @"LUTL[417]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1d0c
    @"LUTH[417]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1d10
    @"LUTL[418]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1d14
    @"LUTH[418]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1d18
    @"LUTL[419]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1d1c
    @"LUTH[419]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1d20
    @"LUTL[420]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1d24
    @"LUTH[420]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1d28
    @"LUTL[421]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1d2c
    @"LUTH[421]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1d30
    @"LUTL[422]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1d34
    @"LUTH[422]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1d38
    @"LUTL[423]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1d3c
    @"LUTH[423]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1d40
    @"LUTL[424]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1d44
    @"LUTH[424]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1d48
    @"LUTL[425]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1d4c
    @"LUTH[425]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1d50
    @"LUTL[426]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1d54
    @"LUTH[426]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1d58
    @"LUTL[427]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1d5c
    @"LUTH[427]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1d60
    @"LUTL[428]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1d64
    @"LUTH[428]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1d68
    @"LUTL[429]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1d6c
    @"LUTH[429]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1d70
    @"LUTL[430]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1d74
    @"LUTH[430]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1d78
    @"LUTL[431]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1d7c
    @"LUTH[431]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1d80
    @"LUTL[432]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1d84
    @"LUTH[432]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1d88
    @"LUTL[433]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1d8c
    @"LUTH[433]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1d90
    @"LUTL[434]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1d94
    @"LUTH[434]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1d98
    @"LUTL[435]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1d9c
    @"LUTH[435]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1da0
    @"LUTL[436]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1da4
    @"LUTH[436]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1da8
    @"LUTL[437]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1dac
    @"LUTH[437]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1db0
    @"LUTL[438]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1db4
    @"LUTH[438]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1db8
    @"LUTL[439]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1dbc
    @"LUTH[439]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1dc0
    @"LUTL[440]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1dc4
    @"LUTH[440]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1dc8
    @"LUTL[441]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1dcc
    @"LUTH[441]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1dd0
    @"LUTL[442]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1dd4
    @"LUTH[442]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1dd8
    @"LUTL[443]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1ddc
    @"LUTH[443]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1de0
    @"LUTL[444]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1de4
    @"LUTH[444]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1de8
    @"LUTL[445]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1dec
    @"LUTH[445]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1df0
    @"LUTL[446]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1df4
    @"LUTH[446]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1df8
    @"LUTL[447]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1dfc
    @"LUTH[447]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1e00
    @"LUTL[448]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1e04
    @"LUTH[448]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1e08
    @"LUTL[449]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1e0c
    @"LUTH[449]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1e10
    @"LUTL[450]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1e14
    @"LUTH[450]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1e18
    @"LUTL[451]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1e1c
    @"LUTH[451]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1e20
    @"LUTL[452]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1e24
    @"LUTH[452]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1e28
    @"LUTL[453]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1e2c
    @"LUTH[453]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1e30
    @"LUTL[454]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1e34
    @"LUTH[454]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1e38
    @"LUTL[455]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1e3c
    @"LUTH[455]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1e40
    @"LUTL[456]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1e44
    @"LUTH[456]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1e48
    @"LUTL[457]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1e4c
    @"LUTH[457]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1e50
    @"LUTL[458]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1e54
    @"LUTH[458]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1e58
    @"LUTL[459]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1e5c
    @"LUTH[459]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1e60
    @"LUTL[460]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1e64
    @"LUTH[460]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1e68
    @"LUTL[461]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1e6c
    @"LUTH[461]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1e70
    @"LUTL[462]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1e74
    @"LUTH[462]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1e78
    @"LUTL[463]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1e7c
    @"LUTH[463]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1e80
    @"LUTL[464]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1e84
    @"LUTH[464]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1e88
    @"LUTL[465]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1e8c
    @"LUTH[465]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1e90
    @"LUTL[466]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1e94
    @"LUTH[466]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1e98
    @"LUTL[467]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1e9c
    @"LUTH[467]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1ea0
    @"LUTL[468]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1ea4
    @"LUTH[468]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1ea8
    @"LUTL[469]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1eac
    @"LUTH[469]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1eb0
    @"LUTL[470]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1eb4
    @"LUTH[470]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1eb8
    @"LUTL[471]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1ebc
    @"LUTH[471]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1ec0
    @"LUTL[472]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1ec4
    @"LUTH[472]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1ec8
    @"LUTL[473]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1ecc
    @"LUTH[473]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1ed0
    @"LUTL[474]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1ed4
    @"LUTH[474]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1ed8
    @"LUTL[475]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1edc
    @"LUTH[475]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1ee0
    @"LUTL[476]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1ee4
    @"LUTH[476]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1ee8
    @"LUTL[477]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1eec
    @"LUTH[477]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1ef0
    @"LUTL[478]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1ef4
    @"LUTH[478]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1ef8
    @"LUTL[479]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1efc
    @"LUTH[479]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1f00
    @"LUTL[480]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1f04
    @"LUTH[480]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1f08
    @"LUTL[481]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1f0c
    @"LUTH[481]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1f10
    @"LUTL[482]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1f14
    @"LUTH[482]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1f18
    @"LUTL[483]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1f1c
    @"LUTH[483]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1f20
    @"LUTL[484]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1f24
    @"LUTH[484]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1f28
    @"LUTL[485]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1f2c
    @"LUTH[485]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1f30
    @"LUTL[486]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1f34
    @"LUTH[486]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1f38
    @"LUTL[487]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1f3c
    @"LUTH[487]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1f40
    @"LUTL[488]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1f44
    @"LUTH[488]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1f48
    @"LUTL[489]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1f4c
    @"LUTH[489]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1f50
    @"LUTL[490]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1f54
    @"LUTH[490]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1f58
    @"LUTL[491]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1f5c
    @"LUTH[491]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1f60
    @"LUTL[492]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1f64
    @"LUTH[492]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1f68
    @"LUTL[493]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1f6c
    @"LUTH[493]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1f70
    @"LUTL[494]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1f74
    @"LUTH[494]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1f78
    @"LUTL[495]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1f7c
    @"LUTH[495]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1f80
    @"LUTL[496]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1f84
    @"LUTH[496]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1f88
    @"LUTL[497]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1f8c
    @"LUTH[497]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1f90
    @"LUTL[498]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1f94
    @"LUTH[498]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1f98
    @"LUTL[499]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1f9c
    @"LUTH[499]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1fa0
    @"LUTL[500]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1fa4
    @"LUTH[500]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1fa8
    @"LUTL[501]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1fac
    @"LUTH[501]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1fb0
    @"LUTL[502]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1fb4
    @"LUTH[502]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1fb8
    @"LUTL[503]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1fbc
    @"LUTH[503]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1fc0
    @"LUTL[504]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1fc4
    @"LUTH[504]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1fc8
    @"LUTL[505]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1fcc
    @"LUTH[505]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1fd0
    @"LUTL[506]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1fd4
    @"LUTH[506]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1fd8
    @"LUTL[507]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1fdc
    @"LUTH[507]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1fe0
    @"LUTL[508]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1fe4
    @"LUTH[508]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1fe8
    @"LUTL[509]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1fec
    @"LUTH[509]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1ff0
    @"LUTL[510]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1ff4
    @"LUTH[510]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x1ff8
    @"LUTL[511]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x1ffc
    @"LUTH[511]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2000
    @"LUTL[512]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2004
    @"LUTH[512]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2008
    @"LUTL[513]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x200c
    @"LUTH[513]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2010
    @"LUTL[514]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2014
    @"LUTH[514]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2018
    @"LUTL[515]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x201c
    @"LUTH[515]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2020
    @"LUTL[516]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2024
    @"LUTH[516]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2028
    @"LUTL[517]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x202c
    @"LUTH[517]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2030
    @"LUTL[518]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2034
    @"LUTH[518]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2038
    @"LUTL[519]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x203c
    @"LUTH[519]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2040
    @"LUTL[520]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2044
    @"LUTH[520]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2048
    @"LUTL[521]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x204c
    @"LUTH[521]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2050
    @"LUTL[522]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2054
    @"LUTH[522]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2058
    @"LUTL[523]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x205c
    @"LUTH[523]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2060
    @"LUTL[524]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2064
    @"LUTH[524]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2068
    @"LUTL[525]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x206c
    @"LUTH[525]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2070
    @"LUTL[526]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2074
    @"LUTH[526]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2078
    @"LUTL[527]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x207c
    @"LUTH[527]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2080
    @"LUTL[528]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2084
    @"LUTH[528]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2088
    @"LUTL[529]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x208c
    @"LUTH[529]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2090
    @"LUTL[530]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2094
    @"LUTH[530]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2098
    @"LUTL[531]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x209c
    @"LUTH[531]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x20a0
    @"LUTL[532]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x20a4
    @"LUTH[532]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x20a8
    @"LUTL[533]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x20ac
    @"LUTH[533]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x20b0
    @"LUTL[534]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x20b4
    @"LUTH[534]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x20b8
    @"LUTL[535]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x20bc
    @"LUTH[535]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x20c0
    @"LUTL[536]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x20c4
    @"LUTH[536]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x20c8
    @"LUTL[537]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x20cc
    @"LUTH[537]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x20d0
    @"LUTL[538]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x20d4
    @"LUTH[538]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x20d8
    @"LUTL[539]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x20dc
    @"LUTH[539]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x20e0
    @"LUTL[540]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x20e4
    @"LUTH[540]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x20e8
    @"LUTL[541]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x20ec
    @"LUTH[541]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x20f0
    @"LUTL[542]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x20f4
    @"LUTH[542]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x20f8
    @"LUTL[543]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x20fc
    @"LUTH[543]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2100
    @"LUTL[544]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2104
    @"LUTH[544]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2108
    @"LUTL[545]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x210c
    @"LUTH[545]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2110
    @"LUTL[546]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2114
    @"LUTH[546]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2118
    @"LUTL[547]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x211c
    @"LUTH[547]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2120
    @"LUTL[548]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2124
    @"LUTH[548]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2128
    @"LUTL[549]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x212c
    @"LUTH[549]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2130
    @"LUTL[550]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2134
    @"LUTH[550]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2138
    @"LUTL[551]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x213c
    @"LUTH[551]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2140
    @"LUTL[552]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2144
    @"LUTH[552]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2148
    @"LUTL[553]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x214c
    @"LUTH[553]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2150
    @"LUTL[554]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2154
    @"LUTH[554]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2158
    @"LUTL[555]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x215c
    @"LUTH[555]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2160
    @"LUTL[556]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2164
    @"LUTH[556]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2168
    @"LUTL[557]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x216c
    @"LUTH[557]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2170
    @"LUTL[558]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2174
    @"LUTH[558]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2178
    @"LUTL[559]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x217c
    @"LUTH[559]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2180
    @"LUTL[560]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2184
    @"LUTH[560]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2188
    @"LUTL[561]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x218c
    @"LUTH[561]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2190
    @"LUTL[562]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2194
    @"LUTH[562]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2198
    @"LUTL[563]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x219c
    @"LUTH[563]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x21a0
    @"LUTL[564]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x21a4
    @"LUTH[564]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x21a8
    @"LUTL[565]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x21ac
    @"LUTH[565]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x21b0
    @"LUTL[566]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x21b4
    @"LUTH[566]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x21b8
    @"LUTL[567]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x21bc
    @"LUTH[567]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x21c0
    @"LUTL[568]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x21c4
    @"LUTH[568]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x21c8
    @"LUTL[569]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x21cc
    @"LUTH[569]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x21d0
    @"LUTL[570]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x21d4
    @"LUTH[570]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x21d8
    @"LUTL[571]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x21dc
    @"LUTH[571]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x21e0
    @"LUTL[572]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x21e4
    @"LUTH[572]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x21e8
    @"LUTL[573]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x21ec
    @"LUTH[573]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x21f0
    @"LUTL[574]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x21f4
    @"LUTH[574]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x21f8
    @"LUTL[575]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x21fc
    @"LUTH[575]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2200
    @"LUTL[576]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2204
    @"LUTH[576]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2208
    @"LUTL[577]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x220c
    @"LUTH[577]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2210
    @"LUTL[578]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2214
    @"LUTH[578]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2218
    @"LUTL[579]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x221c
    @"LUTH[579]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2220
    @"LUTL[580]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2224
    @"LUTH[580]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2228
    @"LUTL[581]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x222c
    @"LUTH[581]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2230
    @"LUTL[582]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2234
    @"LUTH[582]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2238
    @"LUTL[583]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x223c
    @"LUTH[583]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2240
    @"LUTL[584]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2244
    @"LUTH[584]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2248
    @"LUTL[585]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x224c
    @"LUTH[585]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2250
    @"LUTL[586]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2254
    @"LUTH[586]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2258
    @"LUTL[587]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x225c
    @"LUTH[587]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2260
    @"LUTL[588]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2264
    @"LUTH[588]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2268
    @"LUTL[589]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x226c
    @"LUTH[589]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2270
    @"LUTL[590]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2274
    @"LUTH[590]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2278
    @"LUTL[591]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x227c
    @"LUTH[591]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2280
    @"LUTL[592]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2284
    @"LUTH[592]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2288
    @"LUTL[593]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x228c
    @"LUTH[593]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2290
    @"LUTL[594]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2294
    @"LUTH[594]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2298
    @"LUTL[595]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x229c
    @"LUTH[595]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x22a0
    @"LUTL[596]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x22a4
    @"LUTH[596]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x22a8
    @"LUTL[597]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x22ac
    @"LUTH[597]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x22b0
    @"LUTL[598]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x22b4
    @"LUTH[598]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x22b8
    @"LUTL[599]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x22bc
    @"LUTH[599]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x22c0
    @"LUTL[600]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x22c4
    @"LUTH[600]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x22c8
    @"LUTL[601]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x22cc
    @"LUTH[601]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x22d0
    @"LUTL[602]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x22d4
    @"LUTH[602]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x22d8
    @"LUTL[603]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x22dc
    @"LUTH[603]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x22e0
    @"LUTL[604]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x22e4
    @"LUTH[604]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x22e8
    @"LUTL[605]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x22ec
    @"LUTH[605]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x22f0
    @"LUTL[606]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x22f4
    @"LUTH[606]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x22f8
    @"LUTL[607]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x22fc
    @"LUTH[607]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2300
    @"LUTL[608]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2304
    @"LUTH[608]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2308
    @"LUTL[609]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x230c
    @"LUTH[609]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2310
    @"LUTL[610]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2314
    @"LUTH[610]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2318
    @"LUTL[611]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x231c
    @"LUTH[611]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2320
    @"LUTL[612]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2324
    @"LUTH[612]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2328
    @"LUTL[613]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x232c
    @"LUTH[613]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2330
    @"LUTL[614]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2334
    @"LUTH[614]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2338
    @"LUTL[615]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x233c
    @"LUTH[615]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2340
    @"LUTL[616]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2344
    @"LUTH[616]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2348
    @"LUTL[617]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x234c
    @"LUTH[617]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2350
    @"LUTL[618]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2354
    @"LUTH[618]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2358
    @"LUTL[619]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x235c
    @"LUTH[619]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2360
    @"LUTL[620]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2364
    @"LUTH[620]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2368
    @"LUTL[621]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x236c
    @"LUTH[621]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2370
    @"LUTL[622]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2374
    @"LUTH[622]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2378
    @"LUTL[623]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x237c
    @"LUTH[623]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2380
    @"LUTL[624]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2384
    @"LUTH[624]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2388
    @"LUTL[625]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x238c
    @"LUTH[625]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2390
    @"LUTL[626]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2394
    @"LUTH[626]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2398
    @"LUTL[627]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x239c
    @"LUTH[627]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x23a0
    @"LUTL[628]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x23a4
    @"LUTH[628]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x23a8
    @"LUTL[629]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x23ac
    @"LUTH[629]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x23b0
    @"LUTL[630]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x23b4
    @"LUTH[630]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x23b8
    @"LUTL[631]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x23bc
    @"LUTH[631]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x23c0
    @"LUTL[632]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x23c4
    @"LUTH[632]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x23c8
    @"LUTL[633]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x23cc
    @"LUTH[633]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x23d0
    @"LUTL[634]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x23d4
    @"LUTH[634]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x23d8
    @"LUTL[635]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x23dc
    @"LUTH[635]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x23e0
    @"LUTL[636]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x23e4
    @"LUTH[636]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x23e8
    @"LUTL[637]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x23ec
    @"LUTH[637]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x23f0
    @"LUTL[638]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x23f4
    @"LUTH[638]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x23f8
    @"LUTL[639]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x23fc
    @"LUTH[639]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2400
    @"LUTL[640]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2404
    @"LUTH[640]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2408
    @"LUTL[641]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x240c
    @"LUTH[641]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2410
    @"LUTL[642]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2414
    @"LUTH[642]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2418
    @"LUTL[643]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x241c
    @"LUTH[643]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2420
    @"LUTL[644]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2424
    @"LUTH[644]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2428
    @"LUTL[645]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x242c
    @"LUTH[645]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2430
    @"LUTL[646]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2434
    @"LUTH[646]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2438
    @"LUTL[647]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x243c
    @"LUTH[647]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2440
    @"LUTL[648]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2444
    @"LUTH[648]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2448
    @"LUTL[649]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x244c
    @"LUTH[649]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2450
    @"LUTL[650]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2454
    @"LUTH[650]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2458
    @"LUTL[651]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x245c
    @"LUTH[651]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2460
    @"LUTL[652]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2464
    @"LUTH[652]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2468
    @"LUTL[653]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x246c
    @"LUTH[653]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2470
    @"LUTL[654]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2474
    @"LUTH[654]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2478
    @"LUTL[655]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x247c
    @"LUTH[655]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2480
    @"LUTL[656]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2484
    @"LUTH[656]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2488
    @"LUTL[657]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x248c
    @"LUTH[657]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2490
    @"LUTL[658]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2494
    @"LUTH[658]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2498
    @"LUTL[659]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x249c
    @"LUTH[659]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x24a0
    @"LUTL[660]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x24a4
    @"LUTH[660]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x24a8
    @"LUTL[661]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x24ac
    @"LUTH[661]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x24b0
    @"LUTL[662]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x24b4
    @"LUTH[662]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x24b8
    @"LUTL[663]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x24bc
    @"LUTH[663]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x24c0
    @"LUTL[664]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x24c4
    @"LUTH[664]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x24c8
    @"LUTL[665]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x24cc
    @"LUTH[665]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x24d0
    @"LUTL[666]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x24d4
    @"LUTH[666]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x24d8
    @"LUTL[667]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x24dc
    @"LUTH[667]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x24e0
    @"LUTL[668]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x24e4
    @"LUTH[668]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x24e8
    @"LUTL[669]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x24ec
    @"LUTH[669]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x24f0
    @"LUTL[670]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x24f4
    @"LUTH[670]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x24f8
    @"LUTL[671]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x24fc
    @"LUTH[671]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2500
    @"LUTL[672]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2504
    @"LUTH[672]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2508
    @"LUTL[673]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x250c
    @"LUTH[673]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2510
    @"LUTL[674]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2514
    @"LUTH[674]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2518
    @"LUTL[675]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x251c
    @"LUTH[675]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2520
    @"LUTL[676]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2524
    @"LUTH[676]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2528
    @"LUTL[677]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x252c
    @"LUTH[677]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2530
    @"LUTL[678]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2534
    @"LUTH[678]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2538
    @"LUTL[679]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x253c
    @"LUTH[679]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2540
    @"LUTL[680]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2544
    @"LUTH[680]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2548
    @"LUTL[681]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x254c
    @"LUTH[681]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2550
    @"LUTL[682]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2554
    @"LUTH[682]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2558
    @"LUTL[683]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x255c
    @"LUTH[683]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2560
    @"LUTL[684]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2564
    @"LUTH[684]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2568
    @"LUTL[685]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x256c
    @"LUTH[685]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2570
    @"LUTL[686]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2574
    @"LUTH[686]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2578
    @"LUTL[687]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x257c
    @"LUTH[687]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2580
    @"LUTL[688]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2584
    @"LUTH[688]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2588
    @"LUTL[689]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x258c
    @"LUTH[689]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2590
    @"LUTL[690]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2594
    @"LUTH[690]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2598
    @"LUTL[691]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x259c
    @"LUTH[691]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x25a0
    @"LUTL[692]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x25a4
    @"LUTH[692]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x25a8
    @"LUTL[693]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x25ac
    @"LUTH[693]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x25b0
    @"LUTL[694]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x25b4
    @"LUTH[694]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x25b8
    @"LUTL[695]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x25bc
    @"LUTH[695]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x25c0
    @"LUTL[696]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x25c4
    @"LUTH[696]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x25c8
    @"LUTL[697]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x25cc
    @"LUTH[697]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x25d0
    @"LUTL[698]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x25d4
    @"LUTH[698]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x25d8
    @"LUTL[699]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x25dc
    @"LUTH[699]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x25e0
    @"LUTL[700]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x25e4
    @"LUTH[700]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x25e8
    @"LUTL[701]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x25ec
    @"LUTH[701]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x25f0
    @"LUTL[702]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x25f4
    @"LUTH[702]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x25f8
    @"LUTL[703]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x25fc
    @"LUTH[703]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2600
    @"LUTL[704]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2604
    @"LUTH[704]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2608
    @"LUTL[705]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x260c
    @"LUTH[705]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2610
    @"LUTL[706]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2614
    @"LUTH[706]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2618
    @"LUTL[707]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x261c
    @"LUTH[707]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2620
    @"LUTL[708]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2624
    @"LUTH[708]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2628
    @"LUTL[709]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x262c
    @"LUTH[709]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2630
    @"LUTL[710]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2634
    @"LUTH[710]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2638
    @"LUTL[711]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x263c
    @"LUTH[711]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2640
    @"LUTL[712]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2644
    @"LUTH[712]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2648
    @"LUTL[713]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x264c
    @"LUTH[713]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2650
    @"LUTL[714]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2654
    @"LUTH[714]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2658
    @"LUTL[715]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x265c
    @"LUTH[715]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2660
    @"LUTL[716]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2664
    @"LUTH[716]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2668
    @"LUTL[717]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x266c
    @"LUTH[717]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2670
    @"LUTL[718]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2674
    @"LUTH[718]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2678
    @"LUTL[719]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x267c
    @"LUTH[719]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2680
    @"LUTL[720]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2684
    @"LUTH[720]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2688
    @"LUTL[721]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x268c
    @"LUTH[721]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2690
    @"LUTL[722]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2694
    @"LUTH[722]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2698
    @"LUTL[723]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x269c
    @"LUTH[723]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x26a0
    @"LUTL[724]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x26a4
    @"LUTH[724]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x26a8
    @"LUTL[725]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x26ac
    @"LUTH[725]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x26b0
    @"LUTL[726]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x26b4
    @"LUTH[726]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x26b8
    @"LUTL[727]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x26bc
    @"LUTH[727]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x26c0
    @"LUTL[728]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x26c4
    @"LUTH[728]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x26c8
    @"LUTL[729]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x26cc
    @"LUTH[729]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x26d0
    @"LUTL[730]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x26d4
    @"LUTH[730]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x26d8
    @"LUTL[731]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x26dc
    @"LUTH[731]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x26e0
    @"LUTL[732]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x26e4
    @"LUTH[732]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x26e8
    @"LUTL[733]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x26ec
    @"LUTH[733]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x26f0
    @"LUTL[734]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x26f4
    @"LUTH[734]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x26f8
    @"LUTL[735]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x26fc
    @"LUTH[735]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2700
    @"LUTL[736]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2704
    @"LUTH[736]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2708
    @"LUTL[737]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x270c
    @"LUTH[737]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2710
    @"LUTL[738]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2714
    @"LUTH[738]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2718
    @"LUTL[739]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x271c
    @"LUTH[739]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2720
    @"LUTL[740]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2724
    @"LUTH[740]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2728
    @"LUTL[741]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x272c
    @"LUTH[741]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2730
    @"LUTL[742]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2734
    @"LUTH[742]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2738
    @"LUTL[743]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x273c
    @"LUTH[743]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2740
    @"LUTL[744]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2744
    @"LUTH[744]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2748
    @"LUTL[745]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x274c
    @"LUTH[745]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2750
    @"LUTL[746]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2754
    @"LUTH[746]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2758
    @"LUTL[747]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x275c
    @"LUTH[747]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2760
    @"LUTL[748]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2764
    @"LUTH[748]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2768
    @"LUTL[749]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x276c
    @"LUTH[749]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2770
    @"LUTL[750]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2774
    @"LUTH[750]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2778
    @"LUTL[751]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x277c
    @"LUTH[751]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2780
    @"LUTL[752]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2784
    @"LUTH[752]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2788
    @"LUTL[753]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x278c
    @"LUTH[753]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2790
    @"LUTL[754]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2794
    @"LUTH[754]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2798
    @"LUTL[755]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x279c
    @"LUTH[755]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x27a0
    @"LUTL[756]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x27a4
    @"LUTH[756]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x27a8
    @"LUTL[757]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x27ac
    @"LUTH[757]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x27b0
    @"LUTL[758]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x27b4
    @"LUTH[758]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x27b8
    @"LUTL[759]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x27bc
    @"LUTH[759]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x27c0
    @"LUTL[760]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x27c4
    @"LUTH[760]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x27c8
    @"LUTL[761]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x27cc
    @"LUTH[761]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x27d0
    @"LUTL[762]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x27d4
    @"LUTH[762]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x27d8
    @"LUTL[763]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x27dc
    @"LUTH[763]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x27e0
    @"LUTL[764]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x27e4
    @"LUTH[764]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x27e8
    @"LUTL[765]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x27ec
    @"LUTH[765]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x27f0
    @"LUTL[766]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x27f4
    @"LUTH[766]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x27f8
    @"LUTL[767]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x27fc
    @"LUTH[767]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2800
    @"LUTL[768]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2804
    @"LUTH[768]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2808
    @"LUTL[769]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x280c
    @"LUTH[769]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2810
    @"LUTL[770]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2814
    @"LUTH[770]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2818
    @"LUTL[771]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x281c
    @"LUTH[771]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2820
    @"LUTL[772]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2824
    @"LUTH[772]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2828
    @"LUTL[773]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x282c
    @"LUTH[773]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2830
    @"LUTL[774]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2834
    @"LUTH[774]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2838
    @"LUTL[775]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x283c
    @"LUTH[775]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2840
    @"LUTL[776]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2844
    @"LUTH[776]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2848
    @"LUTL[777]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x284c
    @"LUTH[777]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2850
    @"LUTL[778]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2854
    @"LUTH[778]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2858
    @"LUTL[779]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x285c
    @"LUTH[779]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2860
    @"LUTL[780]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2864
    @"LUTH[780]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2868
    @"LUTL[781]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x286c
    @"LUTH[781]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2870
    @"LUTL[782]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2874
    @"LUTH[782]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2878
    @"LUTL[783]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x287c
    @"LUTH[783]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2880
    @"LUTL[784]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2884
    @"LUTH[784]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2888
    @"LUTL[785]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x288c
    @"LUTH[785]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2890
    @"LUTL[786]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2894
    @"LUTH[786]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2898
    @"LUTL[787]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x289c
    @"LUTH[787]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x28a0
    @"LUTL[788]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x28a4
    @"LUTH[788]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x28a8
    @"LUTL[789]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x28ac
    @"LUTH[789]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x28b0
    @"LUTL[790]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x28b4
    @"LUTH[790]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x28b8
    @"LUTL[791]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x28bc
    @"LUTH[791]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x28c0
    @"LUTL[792]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x28c4
    @"LUTH[792]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x28c8
    @"LUTL[793]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x28cc
    @"LUTH[793]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x28d0
    @"LUTL[794]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x28d4
    @"LUTH[794]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x28d8
    @"LUTL[795]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x28dc
    @"LUTH[795]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x28e0
    @"LUTL[796]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x28e4
    @"LUTH[796]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x28e8
    @"LUTL[797]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x28ec
    @"LUTH[797]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x28f0
    @"LUTL[798]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x28f4
    @"LUTH[798]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x28f8
    @"LUTL[799]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x28fc
    @"LUTH[799]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2900
    @"LUTL[800]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2904
    @"LUTH[800]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2908
    @"LUTL[801]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x290c
    @"LUTH[801]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2910
    @"LUTL[802]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2914
    @"LUTH[802]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2918
    @"LUTL[803]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x291c
    @"LUTH[803]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2920
    @"LUTL[804]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2924
    @"LUTH[804]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2928
    @"LUTL[805]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x292c
    @"LUTH[805]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2930
    @"LUTL[806]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2934
    @"LUTH[806]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2938
    @"LUTL[807]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x293c
    @"LUTH[807]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2940
    @"LUTL[808]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2944
    @"LUTH[808]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2948
    @"LUTL[809]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x294c
    @"LUTH[809]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2950
    @"LUTL[810]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2954
    @"LUTH[810]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2958
    @"LUTL[811]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x295c
    @"LUTH[811]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2960
    @"LUTL[812]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2964
    @"LUTH[812]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2968
    @"LUTL[813]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x296c
    @"LUTH[813]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2970
    @"LUTL[814]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2974
    @"LUTH[814]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2978
    @"LUTL[815]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x297c
    @"LUTH[815]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2980
    @"LUTL[816]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2984
    @"LUTH[816]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2988
    @"LUTL[817]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x298c
    @"LUTH[817]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2990
    @"LUTL[818]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2994
    @"LUTH[818]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2998
    @"LUTL[819]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x299c
    @"LUTH[819]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x29a0
    @"LUTL[820]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x29a4
    @"LUTH[820]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x29a8
    @"LUTL[821]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x29ac
    @"LUTH[821]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x29b0
    @"LUTL[822]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x29b4
    @"LUTH[822]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x29b8
    @"LUTL[823]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x29bc
    @"LUTH[823]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x29c0
    @"LUTL[824]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x29c4
    @"LUTH[824]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x29c8
    @"LUTL[825]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x29cc
    @"LUTH[825]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x29d0
    @"LUTL[826]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x29d4
    @"LUTH[826]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x29d8
    @"LUTL[827]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x29dc
    @"LUTH[827]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x29e0
    @"LUTL[828]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x29e4
    @"LUTH[828]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x29e8
    @"LUTL[829]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x29ec
    @"LUTH[829]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x29f0
    @"LUTL[830]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x29f4
    @"LUTH[830]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x29f8
    @"LUTL[831]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x29fc
    @"LUTH[831]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2a00
    @"LUTL[832]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2a04
    @"LUTH[832]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2a08
    @"LUTL[833]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2a0c
    @"LUTH[833]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2a10
    @"LUTL[834]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2a14
    @"LUTH[834]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2a18
    @"LUTL[835]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2a1c
    @"LUTH[835]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2a20
    @"LUTL[836]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2a24
    @"LUTH[836]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2a28
    @"LUTL[837]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2a2c
    @"LUTH[837]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2a30
    @"LUTL[838]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2a34
    @"LUTH[838]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2a38
    @"LUTL[839]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2a3c
    @"LUTH[839]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2a40
    @"LUTL[840]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2a44
    @"LUTH[840]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2a48
    @"LUTL[841]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2a4c
    @"LUTH[841]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2a50
    @"LUTL[842]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2a54
    @"LUTH[842]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2a58
    @"LUTL[843]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2a5c
    @"LUTH[843]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2a60
    @"LUTL[844]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2a64
    @"LUTH[844]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2a68
    @"LUTL[845]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2a6c
    @"LUTH[845]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2a70
    @"LUTL[846]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2a74
    @"LUTH[846]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2a78
    @"LUTL[847]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2a7c
    @"LUTH[847]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2a80
    @"LUTL[848]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2a84
    @"LUTH[848]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2a88
    @"LUTL[849]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2a8c
    @"LUTH[849]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2a90
    @"LUTL[850]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2a94
    @"LUTH[850]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2a98
    @"LUTL[851]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2a9c
    @"LUTH[851]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2aa0
    @"LUTL[852]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2aa4
    @"LUTH[852]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2aa8
    @"LUTL[853]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2aac
    @"LUTH[853]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2ab0
    @"LUTL[854]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2ab4
    @"LUTH[854]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2ab8
    @"LUTL[855]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2abc
    @"LUTH[855]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2ac0
    @"LUTL[856]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2ac4
    @"LUTH[856]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2ac8
    @"LUTL[857]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2acc
    @"LUTH[857]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2ad0
    @"LUTL[858]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2ad4
    @"LUTH[858]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2ad8
    @"LUTL[859]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2adc
    @"LUTH[859]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2ae0
    @"LUTL[860]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2ae4
    @"LUTH[860]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2ae8
    @"LUTL[861]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2aec
    @"LUTH[861]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2af0
    @"LUTL[862]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2af4
    @"LUTH[862]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2af8
    @"LUTL[863]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2afc
    @"LUTH[863]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2b00
    @"LUTL[864]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2b04
    @"LUTH[864]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2b08
    @"LUTL[865]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2b0c
    @"LUTH[865]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2b10
    @"LUTL[866]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2b14
    @"LUTH[866]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2b18
    @"LUTL[867]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2b1c
    @"LUTH[867]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2b20
    @"LUTL[868]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2b24
    @"LUTH[868]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2b28
    @"LUTL[869]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2b2c
    @"LUTH[869]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2b30
    @"LUTL[870]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2b34
    @"LUTH[870]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2b38
    @"LUTL[871]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2b3c
    @"LUTH[871]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2b40
    @"LUTL[872]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2b44
    @"LUTH[872]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2b48
    @"LUTL[873]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2b4c
    @"LUTH[873]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2b50
    @"LUTL[874]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2b54
    @"LUTH[874]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2b58
    @"LUTL[875]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2b5c
    @"LUTH[875]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2b60
    @"LUTL[876]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2b64
    @"LUTH[876]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2b68
    @"LUTL[877]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2b6c
    @"LUTH[877]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2b70
    @"LUTL[878]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2b74
    @"LUTH[878]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2b78
    @"LUTL[879]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2b7c
    @"LUTH[879]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2b80
    @"LUTL[880]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2b84
    @"LUTH[880]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2b88
    @"LUTL[881]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2b8c
    @"LUTH[881]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2b90
    @"LUTL[882]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2b94
    @"LUTH[882]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2b98
    @"LUTL[883]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2b9c
    @"LUTH[883]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2ba0
    @"LUTL[884]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2ba4
    @"LUTH[884]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2ba8
    @"LUTL[885]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2bac
    @"LUTH[885]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2bb0
    @"LUTL[886]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2bb4
    @"LUTH[886]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2bb8
    @"LUTL[887]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2bbc
    @"LUTH[887]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2bc0
    @"LUTL[888]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2bc4
    @"LUTH[888]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2bc8
    @"LUTL[889]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2bcc
    @"LUTH[889]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2bd0
    @"LUTL[890]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2bd4
    @"LUTH[890]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2bd8
    @"LUTL[891]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2bdc
    @"LUTH[891]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2be0
    @"LUTL[892]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2be4
    @"LUTH[892]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2be8
    @"LUTL[893]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2bec
    @"LUTH[893]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2bf0
    @"LUTL[894]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2bf4
    @"LUTH[894]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2bf8
    @"LUTL[895]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2bfc
    @"LUTH[895]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2c00
    @"LUTL[896]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2c04
    @"LUTH[896]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2c08
    @"LUTL[897]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2c0c
    @"LUTH[897]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2c10
    @"LUTL[898]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2c14
    @"LUTH[898]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2c18
    @"LUTL[899]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2c1c
    @"LUTH[899]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2c20
    @"LUTL[900]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2c24
    @"LUTH[900]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2c28
    @"LUTL[901]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2c2c
    @"LUTH[901]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2c30
    @"LUTL[902]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2c34
    @"LUTH[902]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2c38
    @"LUTL[903]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2c3c
    @"LUTH[903]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2c40
    @"LUTL[904]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2c44
    @"LUTH[904]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2c48
    @"LUTL[905]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2c4c
    @"LUTH[905]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2c50
    @"LUTL[906]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2c54
    @"LUTH[906]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2c58
    @"LUTL[907]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2c5c
    @"LUTH[907]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2c60
    @"LUTL[908]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2c64
    @"LUTH[908]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2c68
    @"LUTL[909]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2c6c
    @"LUTH[909]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2c70
    @"LUTL[910]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2c74
    @"LUTH[910]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2c78
    @"LUTL[911]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2c7c
    @"LUTH[911]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2c80
    @"LUTL[912]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2c84
    @"LUTH[912]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2c88
    @"LUTL[913]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2c8c
    @"LUTH[913]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2c90
    @"LUTL[914]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2c94
    @"LUTH[914]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2c98
    @"LUTL[915]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2c9c
    @"LUTH[915]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2ca0
    @"LUTL[916]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2ca4
    @"LUTH[916]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2ca8
    @"LUTL[917]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2cac
    @"LUTH[917]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2cb0
    @"LUTL[918]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2cb4
    @"LUTH[918]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2cb8
    @"LUTL[919]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2cbc
    @"LUTH[919]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2cc0
    @"LUTL[920]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2cc4
    @"LUTH[920]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2cc8
    @"LUTL[921]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2ccc
    @"LUTH[921]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2cd0
    @"LUTL[922]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2cd4
    @"LUTH[922]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2cd8
    @"LUTL[923]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2cdc
    @"LUTH[923]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2ce0
    @"LUTL[924]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2ce4
    @"LUTH[924]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2ce8
    @"LUTL[925]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2cec
    @"LUTH[925]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2cf0
    @"LUTL[926]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2cf4
    @"LUTH[926]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2cf8
    @"LUTL[927]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2cfc
    @"LUTH[927]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2d00
    @"LUTL[928]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2d04
    @"LUTH[928]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2d08
    @"LUTL[929]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2d0c
    @"LUTH[929]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2d10
    @"LUTL[930]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2d14
    @"LUTH[930]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2d18
    @"LUTL[931]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2d1c
    @"LUTH[931]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2d20
    @"LUTL[932]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2d24
    @"LUTH[932]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2d28
    @"LUTL[933]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2d2c
    @"LUTH[933]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2d30
    @"LUTL[934]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2d34
    @"LUTH[934]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2d38
    @"LUTL[935]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2d3c
    @"LUTH[935]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2d40
    @"LUTL[936]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2d44
    @"LUTH[936]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2d48
    @"LUTL[937]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2d4c
    @"LUTH[937]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2d50
    @"LUTL[938]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2d54
    @"LUTH[938]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2d58
    @"LUTL[939]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2d5c
    @"LUTH[939]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2d60
    @"LUTL[940]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2d64
    @"LUTH[940]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2d68
    @"LUTL[941]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2d6c
    @"LUTH[941]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2d70
    @"LUTL[942]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2d74
    @"LUTH[942]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2d78
    @"LUTL[943]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2d7c
    @"LUTH[943]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2d80
    @"LUTL[944]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2d84
    @"LUTH[944]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2d88
    @"LUTL[945]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2d8c
    @"LUTH[945]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2d90
    @"LUTL[946]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2d94
    @"LUTH[946]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2d98
    @"LUTL[947]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2d9c
    @"LUTH[947]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2da0
    @"LUTL[948]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2da4
    @"LUTH[948]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2da8
    @"LUTL[949]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2dac
    @"LUTH[949]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2db0
    @"LUTL[950]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2db4
    @"LUTH[950]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2db8
    @"LUTL[951]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2dbc
    @"LUTH[951]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2dc0
    @"LUTL[952]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2dc4
    @"LUTH[952]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2dc8
    @"LUTL[953]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2dcc
    @"LUTH[953]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2dd0
    @"LUTL[954]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2dd4
    @"LUTH[954]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2dd8
    @"LUTL[955]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2ddc
    @"LUTH[955]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2de0
    @"LUTL[956]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2de4
    @"LUTH[956]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2de8
    @"LUTL[957]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2dec
    @"LUTH[957]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2df0
    @"LUTL[958]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2df4
    @"LUTH[958]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2df8
    @"LUTL[959]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2dfc
    @"LUTH[959]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2e00
    @"LUTL[960]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2e04
    @"LUTH[960]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2e08
    @"LUTL[961]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2e0c
    @"LUTH[961]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2e10
    @"LUTL[962]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2e14
    @"LUTH[962]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2e18
    @"LUTL[963]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2e1c
    @"LUTH[963]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2e20
    @"LUTL[964]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2e24
    @"LUTH[964]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2e28
    @"LUTL[965]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2e2c
    @"LUTH[965]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2e30
    @"LUTL[966]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2e34
    @"LUTH[966]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2e38
    @"LUTL[967]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2e3c
    @"LUTH[967]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2e40
    @"LUTL[968]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2e44
    @"LUTH[968]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2e48
    @"LUTL[969]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2e4c
    @"LUTH[969]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2e50
    @"LUTL[970]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2e54
    @"LUTH[970]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2e58
    @"LUTL[971]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2e5c
    @"LUTH[971]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2e60
    @"LUTL[972]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2e64
    @"LUTH[972]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2e68
    @"LUTL[973]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2e6c
    @"LUTH[973]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2e70
    @"LUTL[974]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2e74
    @"LUTH[974]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2e78
    @"LUTL[975]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2e7c
    @"LUTH[975]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2e80
    @"LUTL[976]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2e84
    @"LUTH[976]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2e88
    @"LUTL[977]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2e8c
    @"LUTH[977]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2e90
    @"LUTL[978]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2e94
    @"LUTH[978]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2e98
    @"LUTL[979]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2e9c
    @"LUTH[979]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2ea0
    @"LUTL[980]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2ea4
    @"LUTH[980]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2ea8
    @"LUTL[981]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2eac
    @"LUTH[981]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2eb0
    @"LUTL[982]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2eb4
    @"LUTH[982]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2eb8
    @"LUTL[983]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2ebc
    @"LUTH[983]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2ec0
    @"LUTL[984]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2ec4
    @"LUTH[984]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2ec8
    @"LUTL[985]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2ecc
    @"LUTH[985]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2ed0
    @"LUTL[986]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2ed4
    @"LUTH[986]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2ed8
    @"LUTL[987]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2edc
    @"LUTH[987]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2ee0
    @"LUTL[988]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2ee4
    @"LUTH[988]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2ee8
    @"LUTL[989]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2eec
    @"LUTH[989]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2ef0
    @"LUTL[990]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2ef4
    @"LUTH[990]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2ef8
    @"LUTL[991]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2efc
    @"LUTH[991]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2f00
    @"LUTL[992]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2f04
    @"LUTH[992]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2f08
    @"LUTL[993]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2f0c
    @"LUTH[993]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2f10
    @"LUTL[994]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2f14
    @"LUTH[994]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2f18
    @"LUTL[995]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2f1c
    @"LUTH[995]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2f20
    @"LUTL[996]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2f24
    @"LUTH[996]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2f28
    @"LUTL[997]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2f2c
    @"LUTH[997]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2f30
    @"LUTL[998]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2f34
    @"LUTH[998]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2f38
    @"LUTL[999]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2f3c
    @"LUTH[999]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2f40
    @"LUTL[1000]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2f44
    @"LUTH[1000]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2f48
    @"LUTL[1001]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2f4c
    @"LUTH[1001]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2f50
    @"LUTL[1002]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2f54
    @"LUTH[1002]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2f58
    @"LUTL[1003]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2f5c
    @"LUTH[1003]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2f60
    @"LUTL[1004]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2f64
    @"LUTH[1004]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2f68
    @"LUTL[1005]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2f6c
    @"LUTH[1005]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2f70
    @"LUTL[1006]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2f74
    @"LUTH[1006]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2f78
    @"LUTL[1007]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2f7c
    @"LUTH[1007]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2f80
    @"LUTL[1008]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2f84
    @"LUTH[1008]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2f88
    @"LUTL[1009]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2f8c
    @"LUTH[1009]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2f90
    @"LUTL[1010]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2f94
    @"LUTH[1010]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2f98
    @"LUTL[1011]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2f9c
    @"LUTH[1011]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2fa0
    @"LUTL[1012]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2fa4
    @"LUTH[1012]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2fa8
    @"LUTL[1013]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2fac
    @"LUTH[1013]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2fb0
    @"LUTL[1014]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2fb4
    @"LUTH[1014]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2fb8
    @"LUTL[1015]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2fbc
    @"LUTH[1015]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2fc0
    @"LUTL[1016]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2fc4
    @"LUTH[1016]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2fc8
    @"LUTL[1017]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2fcc
    @"LUTH[1017]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2fd0
    @"LUTL[1018]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2fd4
    @"LUTH[1018]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2fd8
    @"LUTL[1019]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2fdc
    @"LUTH[1019]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2fe0
    @"LUTL[1020]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2fe4
    @"LUTH[1020]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2fe8
    @"LUTL[1021]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2fec
    @"LUTH[1021]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2ff0
    @"LUTL[1022]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2ff4
    @"LUTH[1022]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
    /// GFXMMU LUT entry 0 low.
    /// offset: 0x2ff8
    @"LUTL[1023]": mmio.Mmio(packed struct(u32) {
        /// Line enable.
        EN: u1,
        reserved8: u7 = 0,
        /// First Valid Block. Number of the first valid block of line number x.
        FVB: u8,
        /// Last Valid Block. Number of the last valid block of line number X.
        LVB: u8,
        padding: u8 = 0,
    }),
    /// GFXMMU LUT entry 0 high.
    /// offset: 0x2ffc
    @"LUTH[1023]": mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// Line offset. Line offset of line number x (i.e. offset of block 0 of line x).
        LO: u18,
        padding: u10 = 0,
    }),
};
