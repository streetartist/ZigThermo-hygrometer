const microzig = @import("microzig");
const mmio = microzig.mmio;

const types = @import("../../types.zig");

/// Cluster BANK%s, containing KEYR?, CR?, SR?, CCR?, PRAR_CUR?, PRAR_PRG?, SCAR_CUR?, SCAR_PRG?, WPSN_CUR?R, WPSN_PRG?R, CRCCR?, CRCSADD?R, CRCEADD?R, ECC_FA?R
pub const BANK = extern struct {
    /// FLASH key register for bank 1
    /// offset: 0x00
    KEYR: u32,
    /// offset: 0x04
    reserved4: [4]u8,
    /// FLASH control register for bank 1
    /// offset: 0x08
    CR: mmio.Mmio(packed struct(u32) {
        /// Bank 1 configuration lock bit
        LOCK: u1,
        /// Bank 1 program enable bit
        PG: u1,
        /// Bank 1 sector erase request
        SER: u1,
        /// Bank 1 erase request
        BER: u1,
        /// Bank 1 program size
        PSIZE: u2,
        /// Bank 1 write forcing control bit
        FW: u1,
        /// Bank 1 bank or sector erase start control bit
        START: u1,
        /// Bank 1 sector erase selection number
        SNB: u3,
        reserved15: u4 = 0,
        /// Bank 1 CRC control bit
        CRC_EN: u1,
        /// Bank 1 end-of-program interrupt control bit
        EOPIE: u1,
        /// Bank 1 write protection error interrupt enable bit
        WRPERRIE: u1,
        /// Bank 1 programming sequence error interrupt enable bit
        PGSERRIE: u1,
        /// Bank 1 strobe error interrupt enable bit
        STRBERRIE: u1,
        reserved21: u1 = 0,
        /// Bank 1 inconsistency error interrupt enable bit
        INCERRIE: u1,
        /// Bank 1 write/erase error interrupt enable bit
        OPERRIE: u1,
        /// Bank 1 read protection error interrupt enable bit
        RDPERRIE: u1,
        /// Bank 1 secure error interrupt enable bit
        RDSERRIE: u1,
        /// Bank 1 ECC single correction error interrupt enable bit
        SNECCERRIE: u1,
        /// Bank 1 ECC double detection error interrupt enable bit
        DBECCERRIE: u1,
        /// Bank 1 end of CRC calculation interrupt enable bit
        CRCENDIE: u1,
        /// Bank 1 CRC read error interrupt enable bit
        CRCRDERRIE: u1,
        padding: u3 = 0,
    }),
    /// FLASH status register for bank 1
    /// offset: 0x0c
    SR: mmio.Mmio(packed struct(u32) {
        /// Bank 1 ongoing program flag
        BSY: u1,
        /// Bank 1 write buffer not empty flag
        WBNE: u1,
        /// Bank 1 wait queue flag
        QW: u1,
        /// Bank 1 CRC busy flag
        CRC_BUSY: u1,
        reserved16: u12 = 0,
        /// Bank 1 end-of-program flag
        EOP: u1,
        /// Bank 1 write protection error flag
        WRPERR: u1,
        /// Bank 1 programming sequence error flag
        PGSERR: u1,
        /// Bank 1 strobe error flag
        STRBERR: u1,
        reserved21: u1 = 0,
        /// Bank 1 inconsistency error flag
        INCERR: u1,
        /// Bank 1 write/erase error flag
        OPERR: u1,
        /// Bank 1 read protection error flag
        RDPERR: u1,
        /// Bank 1 secure error flag
        RDSERR: u1,
        /// Bank 1 single correction error flag
        SNECCERR1: u1,
        /// Bank 1 ECC double detection error flag
        DBECCERR: u1,
        /// Bank 1 CRC-complete flag
        CRCEND: u1,
        /// Bank 1 CRC read error flag
        CRCRDERR: u1,
        padding: u3 = 0,
    }),
    /// FLASH clear control register for bank 1
    /// offset: 0x10
    CCR: mmio.Mmio(packed struct(u32) {
        reserved16: u16 = 0,
        /// Bank 1 EOP1 flag clear bit
        CLR_EOP: u1,
        /// Bank 1 WRPERR1 flag clear bit
        CLR_WRPERR: u1,
        /// Bank 1 PGSERR1 flag clear bi
        CLR_PGSERR: u1,
        /// Bank 1 STRBERR1 flag clear bit
        CLR_STRBERR: u1,
        reserved21: u1 = 0,
        /// Bank 1 INCERR1 flag clear bit
        CLR_INCERR: u1,
        /// Bank 1 OPERR1 flag clear bit
        CLR_OPERR: u1,
        /// Bank 1 RDPERR1 flag clear bit
        CLR_RDPERR: u1,
        /// Bank 1 RDSERR1 flag clear bit
        CLR_RDSERR: u1,
        /// Bank 1 SNECCERR1 flag clear bit
        CLR_SNECCERR: u1,
        /// Bank 1 DBECCERR1 flag clear bit
        CLR_DBECCERR: u1,
        /// Bank 1 CRCEND1 flag clear bit
        CLR_CRCEND: u1,
        /// Bank 1 CRC read error clear bit
        CLR_CRCRDERR: u1,
        padding: u3 = 0,
    }),
    /// offset: 0x14
    reserved20: [16]u8,
    /// FLASH protection address for bank 1
    /// offset: 0x24
    PRAR_CUR: mmio.Mmio(packed struct(u32) {
        /// Bank 1 lowest PCROP protected address
        PROT_AREA_START: u12,
        reserved16: u4 = 0,
        /// Bank 1 highest PCROP protected address
        PROT_AREA_END: u12,
        reserved31: u3 = 0,
        /// Bank 1 PCROP protected erase enable option status bit
        DMEP: u1,
    }),
    /// FLASH protection address for bank 1
    /// offset: 0x28
    PRAR_PRG: mmio.Mmio(packed struct(u32) {
        /// Bank 1 lowest PCROP protected address configuration
        PROT_AREA_START: u12,
        reserved16: u4 = 0,
        /// Bank 1 highest PCROP protected address configuration
        PROT_AREA_END: u12,
        reserved31: u3 = 0,
        /// Bank 1 PCROP protected erase enable option configuration bit
        DMEP: u1,
    }),
    /// FLASH secure address for bank 1
    /// offset: 0x2c
    SCAR_CUR: mmio.Mmio(packed struct(u32) {
        /// Bank 1 lowest secure protected address
        SEC_AREA_START: u12,
        reserved16: u4 = 0,
        /// Bank 1 highest secure protected address
        SEC_AREA_END: u12,
        reserved31: u3 = 0,
        /// Bank 1 secure protected erase enable option status bit
        DMES: u1,
    }),
    /// FLASH secure address for bank 1
    /// offset: 0x30
    SCAR_PRG: mmio.Mmio(packed struct(u32) {
        /// Bank 1 lowest secure protected address configuration
        SEC_AREA_START: u12,
        reserved16: u4 = 0,
        /// Bank 1 highest secure protected address configuration
        SEC_AREA_END: u12,
        reserved31: u3 = 0,
        /// Bank 1 secure protected erase enable option configuration bit
        DMES: u1,
    }),
    /// FLASH write sector protection for bank 1
    /// offset: 0x34
    WPSN_CURR: mmio.Mmio(packed struct(u32) {
        /// Bank 1 sector write protection option status byte
        WRPSn: u8,
        padding: u24 = 0,
    }),
    /// FLASH write sector protection for bank 1
    /// offset: 0x38
    WPSN_PRGR: mmio.Mmio(packed struct(u32) {
        /// Bank 1 sector write protection configuration byte
        WRPSn: u8,
        padding: u24 = 0,
    }),
    /// offset: 0x3c
    reserved60: [16]u8,
    /// FLASH CRC control register for bank 1
    /// offset: 0x4c
    CRCCR: mmio.Mmio(packed struct(u32) {
        /// Bank 1 CRC sector number
        CRC_SECT: u3,
        reserved7: u4 = 0,
        /// Bank 1 CRC select bit
        ALL_BANK: u1,
        /// Bank 1 CRC sector mode select bit
        CRC_BY_SECT: u1,
        /// Bank 1 CRC sector select bit
        ADD_SECT: u1,
        /// Bank 1 CRC sector list clear bit
        CLEAN_SECT: u1,
        reserved16: u5 = 0,
        /// Bank 1 CRC start bit
        START_CRC: u1,
        /// Bank 1 CRC clear bit
        CLEAN_CRC: u1,
        reserved20: u2 = 0,
        /// Bank 1 CRC burst size
        CRC_BURST: u2,
        padding: u10 = 0,
    }),
    /// FLASH CRC start address register for bank 1
    /// offset: 0x50
    CRCSADDR: mmio.Mmio(packed struct(u32) {
        /// CRC start address on bank 1
        CRC_START_ADDR: u32,
    }),
    /// FLASH CRC end address register for bank 1
    /// offset: 0x54
    CRCEADDR: mmio.Mmio(packed struct(u32) {
        /// CRC end address on bank 1
        CRC_END_ADDR: u32,
    }),
    /// offset: 0x58
    reserved88: [4]u8,
    /// FLASH ECC fail address for bank 1
    /// offset: 0x5c
    FAR: mmio.Mmio(packed struct(u32) {
        /// Bank 1 ECC error address
        FAIL_ECC_ADDR: u15,
        padding: u17 = 0,
    }),
};

/// Flash
pub const FLASH = extern struct {
    /// Access control register
    /// offset: 0x00
    ACR: mmio.Mmio(packed struct(u32) {
        /// Read latency
        LATENCY: u3,
        reserved4: u1 = 0,
        /// Flash signal delay
        WRHIGHFREQ: u2,
        padding: u26 = 0,
    }),
    /// Cluster BANK%s, containing KEYR?, CR?, SR?, CCR?, PRAR_CUR?, PRAR_PRG?, SCAR_CUR?, SCAR_PRG?, WPSN_CUR?R, WPSN_PRG?R, CRCCR?, CRCSADD?R, CRCEADD?R, ECC_FA?R
    /// offset: 0x04
    @"BANK[0]": BANK,
    /// offset: 0x64
    reserved100: [160]u8,
    /// Cluster BANK%s, containing KEYR?, CR?, SR?, CCR?, PRAR_CUR?, PRAR_PRG?, SCAR_CUR?, SCAR_PRG?, WPSN_CUR?R, WPSN_PRG?R, CRCCR?, CRCSADD?R, CRCEADD?R, ECC_FA?R
    /// offset: 0x104
    @"BANK[1]": BANK,
};
