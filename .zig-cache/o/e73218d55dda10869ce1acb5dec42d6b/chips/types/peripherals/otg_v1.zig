const microzig = @import("microzig");
const mmio = microzig.mmio;

const types = @import("../../types.zig");

pub const DPID = enum(u2) {
    DATA0 = 0x0,
    DATA2 = 0x1,
    DATA1 = 0x2,
    MDATA = 0x3,
};

pub const DSPD = enum(u2) {
    /// High speed
    HIGH_SPEED = 0x0,
    /// Full speed using external ULPI PHY
    FULL_SPEED_EXTERNAL = 0x1,
    /// Full speed using internal embedded PHY
    FULL_SPEED_INTERNAL = 0x3,
    _,
};

pub const EPTYP = enum(u2) {
    CONTROL = 0x0,
    ISOCHRONOUS = 0x1,
    BULK = 0x2,
    INTERRUPT = 0x3,
};

pub const PFIVL = enum(u2) {
    /// 80% of the frame interval
    FRAME_INTERVAL_80 = 0x0,
    /// 85% of the frame interval
    FRAME_INTERVAL_85 = 0x1,
    /// 90% of the frame interval
    FRAME_INTERVAL_90 = 0x2,
    /// 95% of the frame interval
    FRAME_INTERVAL_95 = 0x3,
};

pub const PKTSTSD = enum(u4) {
    /// Global OUT NAK (triggers an interrupt)
    OUT_NAK = 0x1,
    /// OUT data packet received
    OUT_DATA_RX = 0x2,
    /// OUT transfer completed (triggers an interrupt)
    OUT_DATA_DONE = 0x3,
    /// SETUP transaction completed (triggers an interrupt)
    SETUP_DATA_DONE = 0x4,
    /// SETUP data packet received
    SETUP_DATA_RX = 0x6,
    _,
};

pub const PKTSTSH = enum(u4) {
    /// IN data packet received
    IN_DATA_RX = 0x2,
    /// IN transfer completed (triggers an interrupt)
    IN_DATA_DONE = 0x3,
    /// Data toggle error (triggers an interrupt)
    DATA_TOGGLE_ERR = 0x5,
    /// Channel halted (triggers an interrupt)
    CHANNEL_HALTED = 0x7,
    _,
};

/// USB on the go
pub const OTG = extern struct {
    /// Control and status register
    /// offset: 0x00
    GOTGCTL: mmio.Mmio(packed struct(u32) {
        /// Session request success
        SRQSCS: u1,
        /// Session request
        SRQ: u1,
        /// VBUS valid override enable
        VBVALOEN: u1,
        /// VBUS valid override value
        VBVALOVAL: u1,
        /// A-peripheral session valid override enable
        AVALOEN: u1,
        /// A-peripheral session valid override value
        AVALOVAL: u1,
        /// B-peripheral session valid override enable
        BVALOEN: u1,
        /// B-peripheral session valid override value
        BVALOVAL: u1,
        /// Host negotiation success
        HNGSCS: u1,
        /// HNP request
        HNPRQ: u1,
        /// Host set HNP enable
        HSHNPEN: u1,
        /// Device HNP enabled
        DHNPEN: u1,
        /// Embedded host enable
        EHEN: u1,
        reserved16: u3 = 0,
        /// Connector ID status
        CIDSTS: u1,
        /// Long/short debounce time
        DBCT: u1,
        /// A-session valid
        ASVLD: u1,
        /// B-session valid
        BSVLD: u1,
        padding: u12 = 0,
    }),
    /// Interrupt register
    /// offset: 0x04
    GOTGINT: mmio.Mmio(packed struct(u32) {
        reserved2: u2 = 0,
        /// Session end detected
        SEDET: u1,
        reserved8: u5 = 0,
        /// Session request success status change
        SRSSCHG: u1,
        /// Host negotiation success status change
        HNSSCHG: u1,
        reserved17: u7 = 0,
        /// Host negotiation detected
        HNGDET: u1,
        /// A-device timeout change
        ADTOCHG: u1,
        /// Debounce done
        DBCDNE: u1,
        /// ID input pin changed
        IDCHNG: u1,
        padding: u11 = 0,
    }),
    /// AHB configuration register
    /// offset: 0x08
    GAHBCFG: mmio.Mmio(packed struct(u32) {
        /// Global interrupt mask
        GINT: u1,
        /// Burst length/type
        HBSTLEN: u4,
        /// DMA enable
        DMAEN: u1,
        reserved7: u1 = 0,
        /// TxFIFO empty level
        TXFELVL: u1,
        /// Periodic TxFIFO empty level
        PTXFELVL: u1,
        padding: u23 = 0,
    }),
    /// USB configuration register
    /// offset: 0x0c
    GUSBCFG: mmio.Mmio(packed struct(u32) {
        /// FS timeout calibration
        TOCAL: u3,
        reserved6: u3 = 0,
        /// Full-speed internal serial transceiver enable
        PHYSEL: u1,
        reserved8: u1 = 0,
        /// SRP-capable
        SRPCAP: u1,
        /// HNP-capable
        HNPCAP: u1,
        /// USB turnaround time
        TRDT: u4,
        reserved15: u1 = 0,
        /// PHY Low-power clock select
        PHYLPCS: u1,
        reserved17: u1 = 0,
        /// ULPI FS/LS select
        ULPIFSLS: u1,
        /// ULPI Auto-resume
        ULPIAR: u1,
        /// ULPI Clock SuspendM
        ULPICSM: u1,
        /// ULPI External VBUS Drive
        ULPIEVBUSD: u1,
        /// ULPI external VBUS indicator
        ULPIEVBUSI: u1,
        /// TermSel DLine pulsing selection
        TSDPS: u1,
        /// Indicator complement
        PCCI: u1,
        /// Indicator pass through
        PTCI: u1,
        /// ULPI interface protect disable
        ULPIIPD: u1,
        reserved29: u3 = 0,
        /// Force host mode
        FHMOD: u1,
        /// Force device mode
        FDMOD: u1,
        /// Corrupt Tx packet
        CTXPKT: u1,
    }),
    /// Reset register
    /// offset: 0x10
    GRSTCTL: mmio.Mmio(packed struct(u32) {
        /// Core soft reset
        CSRST: u1,
        /// HCLK soft reset
        HSRST: u1,
        /// Host frame counter reset
        FCRST: u1,
        reserved4: u1 = 0,
        /// RxFIFO flush
        RXFFLSH: u1,
        /// TxFIFO flush
        TXFFLSH: u1,
        /// TxFIFO number
        TXFNUM: u5,
        reserved30: u19 = 0,
        /// DMA request signal enabled for USB OTG HS
        DMAREQ: u1,
        /// AHB master idle
        AHBIDL: u1,
    }),
    /// Core interrupt register
    /// offset: 0x14
    GINTSTS: mmio.Mmio(packed struct(u32) {
        /// Current mode of operation
        CMOD: u1,
        /// Mode mismatch interrupt
        MMIS: u1,
        /// OTG interrupt
        OTGINT: u1,
        /// Start of frame
        SOF: u1,
        /// RxFIFO non-empty
        RXFLVL: u1,
        /// Non-periodic TxFIFO empty
        NPTXFE: u1,
        /// Global IN non-periodic NAK effective
        GINAKEFF: u1,
        /// Global OUT NAK effective
        GOUTNAKEFF: u1,
        reserved10: u2 = 0,
        /// Early suspend
        ESUSP: u1,
        /// USB suspend
        USBSUSP: u1,
        /// USB reset
        USBRST: u1,
        /// Enumeration done
        ENUMDNE: u1,
        /// Isochronous OUT packet dropped interrupt
        ISOODRP: u1,
        /// End of periodic frame interrupt
        EOPF: u1,
        reserved18: u2 = 0,
        /// IN endpoint interrupt
        IEPINT: u1,
        /// OUT endpoint interrupt
        OEPINT: u1,
        /// Incomplete isochronous IN transfer
        IISOIXFR: u1,
        /// Incomplete periodic transfer (host mode) / Incomplete isochronous OUT transfer (device mode)
        IPXFR_INCOMPISOOUT: u1,
        /// Data fetch suspended
        DATAFSUSP: u1,
        reserved24: u1 = 0,
        /// Host port interrupt
        HPRTINT: u1,
        /// Host channels interrupt
        HCINT: u1,
        /// Periodic TxFIFO empty
        PTXFE: u1,
        reserved28: u1 = 0,
        /// Connector ID status change
        CIDSCHG: u1,
        /// Disconnect detected interrupt
        DISCINT: u1,
        /// Session request/new session detected interrupt
        SRQINT: u1,
        /// Resume/remote wakeup detected interrupt
        WKUPINT: u1,
    }),
    /// Interrupt mask register
    /// offset: 0x18
    GINTMSK: mmio.Mmio(packed struct(u32) {
        reserved1: u1 = 0,
        /// Mode mismatch interrupt mask
        MMISM: u1,
        /// OTG interrupt mask
        OTGINT: u1,
        /// Start of frame mask
        SOFM: u1,
        /// Receive FIFO non-empty mask
        RXFLVLM: u1,
        /// Non-periodic TxFIFO empty mask
        NPTXFEM: u1,
        /// Global non-periodic IN NAK effective mask
        GINAKEFFM: u1,
        /// Global OUT NAK effective mask
        GONAKEFFM: u1,
        reserved10: u2 = 0,
        /// Early suspend mask
        ESUSPM: u1,
        /// USB suspend mask
        USBSUSPM: u1,
        /// USB reset mask
        USBRST: u1,
        /// Enumeration done mask
        ENUMDNEM: u1,
        /// Isochronous OUT packet dropped interrupt mask
        ISOODRPM: u1,
        /// End of periodic frame interrupt mask
        EOPFM: u1,
        reserved17: u1 = 0,
        /// Endpoint mismatch interrupt mask
        EPMISM: u1,
        /// IN endpoints interrupt mask
        IEPINT: u1,
        /// OUT endpoints interrupt mask
        OEPINT: u1,
        /// Incomplete isochronous IN transfer mask
        IISOIXFRM: u1,
        /// Incomplete periodic transfer mask (host mode) / Incomplete isochronous OUT transfer mask (device mode)
        IPXFRM_IISOOXFRM: u1,
        /// Data fetch suspended mask
        FSUSPM: u1,
        /// Reset detected interrupt mask
        RSTDE: u1,
        /// Host port interrupt mask
        PRTIM: u1,
        /// Host channels interrupt mask
        HCIM: u1,
        /// Periodic TxFIFO empty mask
        PTXFEM: u1,
        /// LPM interrupt mask
        LPMINTM: u1,
        /// Connector ID status change mask
        CIDSCHGM: u1,
        /// Disconnect detected interrupt mask
        DISCINT: u1,
        /// Session request/new session detected interrupt mask
        SRQIM: u1,
        /// Resume/remote wakeup detected interrupt mask
        WUIM: u1,
    }),
    /// Receive status debug read register
    /// offset: 0x1c
    GRXSTSR: mmio.Mmio(packed struct(u32) {
        /// Endpoint number (device mode) / Channel number (host mode)
        EPNUM: u4,
        /// Byte count
        BCNT: u11,
        /// Data PID
        DPID: DPID,
        /// Packet status (device mode)
        PKTSTSD: PKTSTSD,
        /// Frame number (device mode)
        FRMNUM: u4,
        padding: u7 = 0,
    }),
    /// Status read and pop register
    /// offset: 0x20
    GRXSTSP: mmio.Mmio(packed struct(u32) {
        /// Endpoint number (device mode) / Channel number (host mode)
        EPNUM: u4,
        /// Byte count
        BCNT: u11,
        /// Data PID
        DPID: DPID,
        /// Packet status (device mode)
        PKTSTSD: PKTSTSD,
        /// Frame number (device mode)
        FRMNUM: u4,
        padding: u7 = 0,
    }),
    /// Receive FIFO size register
    /// offset: 0x24
    GRXFSIZ: mmio.Mmio(packed struct(u32) {
        /// RxFIFO depth
        RXFD: u16,
        padding: u16 = 0,
    }),
    /// Endpoint 0 transmit FIFO size register (device mode)
    /// offset: 0x28
    DIEPTXF0: mmio.Mmio(packed struct(u32) {
        /// RAM start address
        SA: u16,
        /// FIFO depth
        FD: u16,
    }),
    /// Non-periodic transmit FIFO/queue status register (host mode)
    /// offset: 0x2c
    HNPTXSTS: mmio.Mmio(packed struct(u32) {
        /// Non-periodic TxFIFO space available
        NPTXFSAV: u16,
        /// Non-periodic transmit request queue space available
        NPTQXSAV: u8,
        /// Top of the non-periodic transmit request queue
        NPTXQTOP: u7,
        padding: u1 = 0,
    }),
    /// OTG I2C access register
    /// offset: 0x30
    GI2CCTL: mmio.Mmio(packed struct(u32) {
        /// I2C Read/Write Data
        RWDATA: u8,
        /// I2C Register Address
        REGADDR: u8,
        /// I2C Address
        ADDR: u7,
        /// I2C Enable
        I2CEN: u1,
        /// I2C ACK
        ACK: u1,
        reserved26: u1 = 0,
        /// I2C Device Address
        I2CDEVADR: u2,
        /// I2C DatSe0 USB mode
        I2CDATSE0: u1,
        reserved30: u1 = 0,
        /// Read/Write Indicator
        RW: u1,
        /// I2C Busy/Done
        BSYDNE: u1,
    }),
    /// offset: 0x34
    reserved52: [4]u8,
    /// General core configuration register, for core_id 0x0000_1xxx
    /// offset: 0x38
    GCCFG_V1: mmio.Mmio(packed struct(u32) {
        reserved16: u16 = 0,
        /// Power down
        PWRDWN: u1,
        reserved18: u1 = 0,
        /// Enable the VBUS "A" sensing device
        VBUSASEN: u1,
        /// Enable the VBUS "B" sensing device
        VBUSBSEN: u1,
        /// SOF output enable
        SOFOUTEN: u1,
        /// VBUS sensing disable
        NOVBUSSENS: u1,
        padding: u10 = 0,
    }),
    /// Core ID register
    /// offset: 0x3c
    CID: mmio.Mmio(packed struct(u32) {
        /// Product ID field
        PRODUCT_ID: u32,
    }),
    /// offset: 0x40
    reserved64: [20]u8,
    /// OTG core LPM configuration register
    /// offset: 0x54
    GLPMCFG: mmio.Mmio(packed struct(u32) {
        /// LPM support enable
        LPMEN: u1,
        /// LPM token acknowledge enable
        LPMACK: u1,
        /// Best effort service latency
        BESL: u4,
        /// bRemoteWake value
        REMWAKE: u1,
        /// L1 Shallow Sleep enable
        L1SSEN: u1,
        /// BESL threshold
        BESLTHRS: u4,
        /// L1 deep sleep enable
        L1DSEN: u1,
        /// LPM response
        LPMRST: u2,
        /// Port sleep status
        SLPSTS: u1,
        /// Sleep State Resume OK
        L1RSMOK: u1,
        /// LPM Channel Index
        LPMCHIDX: u4,
        /// LPM retry count
        LPMRCNT: u3,
        /// Send LPM transaction
        SNDLPM: u1,
        /// LPM retry count status
        LPMRCNTSTS: u3,
        /// Enable best effort service latency
        ENBESL: u1,
        padding: u3 = 0,
    }),
    /// offset: 0x58
    reserved88: [168]u8,
    /// Host periodic transmit FIFO size register
    /// offset: 0x100
    HPTXFSIZ: mmio.Mmio(packed struct(u32) {
        /// RAM start address
        SA: u16,
        /// FIFO depth
        FD: u16,
    }),
    /// Device IN endpoint transmit FIFO size register
    /// offset: 0x104
    DIEPTXF: [7]mmio.Mmio(packed struct(u32) {
        /// RAM start address
        SA: u16,
        /// FIFO depth
        FD: u16,
    }),
    /// offset: 0x120
    reserved288: [736]u8,
    /// Host configuration register
    /// offset: 0x400
    HCFG: mmio.Mmio(packed struct(u32) {
        /// FS/LS PHY clock select
        FSLSPCS: u2,
        /// FS- and LS-only support
        FSLSS: u1,
        padding: u29 = 0,
    }),
    /// Host frame interval register
    /// offset: 0x404
    HFIR: mmio.Mmio(packed struct(u32) {
        /// Frame interval
        FRIVL: u16,
        padding: u16 = 0,
    }),
    /// Host frame number/frame time remaining register
    /// offset: 0x408
    HFNUM: mmio.Mmio(packed struct(u32) {
        /// Frame number
        FRNUM: u16,
        /// Frame time remaining
        FTREM: u16,
    }),
    /// offset: 0x40c
    reserved1036: [4]u8,
    /// Periodic transmit FIFO/queue status register
    /// offset: 0x410
    HPTXSTS: mmio.Mmio(packed struct(u32) {
        /// Periodic transmit data FIFO space available
        PTXFSAVL: u16,
        /// Periodic transmit request queue space available
        PTXQSAV: u8,
        /// Top of the periodic transmit request queue
        PTXQTOP: u8,
    }),
    /// Host all channels interrupt register
    /// offset: 0x414
    HAINT: mmio.Mmio(packed struct(u32) {
        /// Channel interrupts
        HAINT: u16,
        padding: u16 = 0,
    }),
    /// Host all channels interrupt mask register
    /// offset: 0x418
    HAINTMSK: mmio.Mmio(packed struct(u32) {
        /// Channel interrupt mask
        HAINTM: u16,
        padding: u16 = 0,
    }),
    /// offset: 0x41c
    reserved1052: [36]u8,
    /// Host port control and status register
    /// offset: 0x440
    HPRT: mmio.Mmio(packed struct(u32) {
        /// Port connect status
        PCSTS: u1,
        /// Port connect detected
        PCDET: u1,
        /// Port enable
        PENA: u1,
        /// Port enable/disable change
        PENCHNG: u1,
        /// Port overcurrent active
        POCA: u1,
        /// Port overcurrent change
        POCCHNG: u1,
        /// Port resume
        PRES: u1,
        /// Port suspend
        PSUSP: u1,
        /// Port reset
        PRST: u1,
        reserved10: u1 = 0,
        /// Port line status
        PLSTS: u2,
        /// Port power
        PPWR: u1,
        /// Port test control
        PTCTL: u4,
        /// Port speed
        PSPD: u2,
        padding: u13 = 0,
    }),
    /// offset: 0x444
    reserved1092: [188]u8,
    /// Host channel characteristics register
    /// offset: 0x500
    @"HCCHAR[0]": mmio.Mmio(packed struct(u32) {
        /// Maximum packet size
        MPSIZ: u11,
        /// Endpoint number
        EPNUM: u4,
        /// Endpoint direction
        EPDIR: u1,
        reserved17: u1 = 0,
        /// Low-speed device
        LSDEV: u1,
        /// Endpoint type
        EPTYP: EPTYP,
        /// Multicount
        MCNT: u2,
        /// Device address
        DAD: u7,
        /// Odd frame
        ODDFRM: u1,
        /// Channel disable
        CHDIS: u1,
        /// Channel enable
        CHENA: u1,
    }),
    /// Host channel split control register
    /// offset: 0x504
    @"HCSPLT[0]": u32,
    /// Host channel interrupt register
    /// offset: 0x508
    @"HCINT[0]": mmio.Mmio(packed struct(u32) {
        /// Transfer completed
        XFRC: u1,
        /// Channel halted
        CHH: u1,
        reserved3: u1 = 0,
        /// STALL response received interrupt
        STALL: u1,
        /// NAK response received interrupt
        NAK: u1,
        /// ACK response received/transmitted interrupt
        ACK: u1,
        reserved7: u1 = 0,
        /// Transaction error
        TXERR: u1,
        /// Babble error
        BBERR: u1,
        /// Frame overrun
        FRMOR: u1,
        /// Data toggle error
        DTERR: u1,
        padding: u21 = 0,
    }),
    /// Host channel mask register
    /// offset: 0x50c
    @"HCINTMSK[0]": mmio.Mmio(packed struct(u32) {
        /// Transfer completed mask
        XFRCM: u1,
        /// Channel halted mask
        CHHM: u1,
        reserved3: u1 = 0,
        /// STALL response received interrupt mask
        STALLM: u1,
        /// NAK response received interrupt mask
        NAKM: u1,
        /// ACK response received/transmitted interrupt mask
        ACKM: u1,
        /// Response received interrupt mask
        NYET: u1,
        /// Transaction error mask
        TXERRM: u1,
        /// Babble error mask
        BBERRM: u1,
        /// Frame overrun mask
        FRMORM: u1,
        /// Data toggle error mask
        DTERRM: u1,
        padding: u21 = 0,
    }),
    /// Host channel transfer size register
    /// offset: 0x510
    @"HCTSIZ[0]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Data PID
        DPID: u2,
        padding: u1 = 0,
    }),
    /// offset: 0x514
    reserved1300: [12]u8,
    /// Host channel characteristics register
    /// offset: 0x520
    @"HCCHAR[1]": mmio.Mmio(packed struct(u32) {
        /// Maximum packet size
        MPSIZ: u11,
        /// Endpoint number
        EPNUM: u4,
        /// Endpoint direction
        EPDIR: u1,
        reserved17: u1 = 0,
        /// Low-speed device
        LSDEV: u1,
        /// Endpoint type
        EPTYP: EPTYP,
        /// Multicount
        MCNT: u2,
        /// Device address
        DAD: u7,
        /// Odd frame
        ODDFRM: u1,
        /// Channel disable
        CHDIS: u1,
        /// Channel enable
        CHENA: u1,
    }),
    /// Host channel split control register
    /// offset: 0x524
    @"HCSPLT[1]": u32,
    /// Host channel interrupt register
    /// offset: 0x528
    @"HCINT[1]": mmio.Mmio(packed struct(u32) {
        /// Transfer completed
        XFRC: u1,
        /// Channel halted
        CHH: u1,
        reserved3: u1 = 0,
        /// STALL response received interrupt
        STALL: u1,
        /// NAK response received interrupt
        NAK: u1,
        /// ACK response received/transmitted interrupt
        ACK: u1,
        reserved7: u1 = 0,
        /// Transaction error
        TXERR: u1,
        /// Babble error
        BBERR: u1,
        /// Frame overrun
        FRMOR: u1,
        /// Data toggle error
        DTERR: u1,
        padding: u21 = 0,
    }),
    /// Host channel mask register
    /// offset: 0x52c
    @"HCINTMSK[1]": mmio.Mmio(packed struct(u32) {
        /// Transfer completed mask
        XFRCM: u1,
        /// Channel halted mask
        CHHM: u1,
        reserved3: u1 = 0,
        /// STALL response received interrupt mask
        STALLM: u1,
        /// NAK response received interrupt mask
        NAKM: u1,
        /// ACK response received/transmitted interrupt mask
        ACKM: u1,
        /// Response received interrupt mask
        NYET: u1,
        /// Transaction error mask
        TXERRM: u1,
        /// Babble error mask
        BBERRM: u1,
        /// Frame overrun mask
        FRMORM: u1,
        /// Data toggle error mask
        DTERRM: u1,
        padding: u21 = 0,
    }),
    /// Host channel transfer size register
    /// offset: 0x530
    @"HCTSIZ[1]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Data PID
        DPID: u2,
        padding: u1 = 0,
    }),
    /// offset: 0x534
    reserved1332: [12]u8,
    /// Host channel characteristics register
    /// offset: 0x540
    @"HCCHAR[2]": mmio.Mmio(packed struct(u32) {
        /// Maximum packet size
        MPSIZ: u11,
        /// Endpoint number
        EPNUM: u4,
        /// Endpoint direction
        EPDIR: u1,
        reserved17: u1 = 0,
        /// Low-speed device
        LSDEV: u1,
        /// Endpoint type
        EPTYP: EPTYP,
        /// Multicount
        MCNT: u2,
        /// Device address
        DAD: u7,
        /// Odd frame
        ODDFRM: u1,
        /// Channel disable
        CHDIS: u1,
        /// Channel enable
        CHENA: u1,
    }),
    /// Host channel split control register
    /// offset: 0x544
    @"HCSPLT[2]": u32,
    /// Host channel interrupt register
    /// offset: 0x548
    @"HCINT[2]": mmio.Mmio(packed struct(u32) {
        /// Transfer completed
        XFRC: u1,
        /// Channel halted
        CHH: u1,
        reserved3: u1 = 0,
        /// STALL response received interrupt
        STALL: u1,
        /// NAK response received interrupt
        NAK: u1,
        /// ACK response received/transmitted interrupt
        ACK: u1,
        reserved7: u1 = 0,
        /// Transaction error
        TXERR: u1,
        /// Babble error
        BBERR: u1,
        /// Frame overrun
        FRMOR: u1,
        /// Data toggle error
        DTERR: u1,
        padding: u21 = 0,
    }),
    /// Host channel mask register
    /// offset: 0x54c
    @"HCINTMSK[2]": mmio.Mmio(packed struct(u32) {
        /// Transfer completed mask
        XFRCM: u1,
        /// Channel halted mask
        CHHM: u1,
        reserved3: u1 = 0,
        /// STALL response received interrupt mask
        STALLM: u1,
        /// NAK response received interrupt mask
        NAKM: u1,
        /// ACK response received/transmitted interrupt mask
        ACKM: u1,
        /// Response received interrupt mask
        NYET: u1,
        /// Transaction error mask
        TXERRM: u1,
        /// Babble error mask
        BBERRM: u1,
        /// Frame overrun mask
        FRMORM: u1,
        /// Data toggle error mask
        DTERRM: u1,
        padding: u21 = 0,
    }),
    /// Host channel transfer size register
    /// offset: 0x550
    @"HCTSIZ[2]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Data PID
        DPID: u2,
        padding: u1 = 0,
    }),
    /// offset: 0x554
    reserved1364: [12]u8,
    /// Host channel characteristics register
    /// offset: 0x560
    @"HCCHAR[3]": mmio.Mmio(packed struct(u32) {
        /// Maximum packet size
        MPSIZ: u11,
        /// Endpoint number
        EPNUM: u4,
        /// Endpoint direction
        EPDIR: u1,
        reserved17: u1 = 0,
        /// Low-speed device
        LSDEV: u1,
        /// Endpoint type
        EPTYP: EPTYP,
        /// Multicount
        MCNT: u2,
        /// Device address
        DAD: u7,
        /// Odd frame
        ODDFRM: u1,
        /// Channel disable
        CHDIS: u1,
        /// Channel enable
        CHENA: u1,
    }),
    /// Host channel split control register
    /// offset: 0x564
    @"HCSPLT[3]": u32,
    /// Host channel interrupt register
    /// offset: 0x568
    @"HCINT[3]": mmio.Mmio(packed struct(u32) {
        /// Transfer completed
        XFRC: u1,
        /// Channel halted
        CHH: u1,
        reserved3: u1 = 0,
        /// STALL response received interrupt
        STALL: u1,
        /// NAK response received interrupt
        NAK: u1,
        /// ACK response received/transmitted interrupt
        ACK: u1,
        reserved7: u1 = 0,
        /// Transaction error
        TXERR: u1,
        /// Babble error
        BBERR: u1,
        /// Frame overrun
        FRMOR: u1,
        /// Data toggle error
        DTERR: u1,
        padding: u21 = 0,
    }),
    /// Host channel mask register
    /// offset: 0x56c
    @"HCINTMSK[3]": mmio.Mmio(packed struct(u32) {
        /// Transfer completed mask
        XFRCM: u1,
        /// Channel halted mask
        CHHM: u1,
        reserved3: u1 = 0,
        /// STALL response received interrupt mask
        STALLM: u1,
        /// NAK response received interrupt mask
        NAKM: u1,
        /// ACK response received/transmitted interrupt mask
        ACKM: u1,
        /// Response received interrupt mask
        NYET: u1,
        /// Transaction error mask
        TXERRM: u1,
        /// Babble error mask
        BBERRM: u1,
        /// Frame overrun mask
        FRMORM: u1,
        /// Data toggle error mask
        DTERRM: u1,
        padding: u21 = 0,
    }),
    /// Host channel transfer size register
    /// offset: 0x570
    @"HCTSIZ[3]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Data PID
        DPID: u2,
        padding: u1 = 0,
    }),
    /// offset: 0x574
    reserved1396: [12]u8,
    /// Host channel characteristics register
    /// offset: 0x580
    @"HCCHAR[4]": mmio.Mmio(packed struct(u32) {
        /// Maximum packet size
        MPSIZ: u11,
        /// Endpoint number
        EPNUM: u4,
        /// Endpoint direction
        EPDIR: u1,
        reserved17: u1 = 0,
        /// Low-speed device
        LSDEV: u1,
        /// Endpoint type
        EPTYP: EPTYP,
        /// Multicount
        MCNT: u2,
        /// Device address
        DAD: u7,
        /// Odd frame
        ODDFRM: u1,
        /// Channel disable
        CHDIS: u1,
        /// Channel enable
        CHENA: u1,
    }),
    /// Host channel split control register
    /// offset: 0x584
    @"HCSPLT[4]": u32,
    /// Host channel interrupt register
    /// offset: 0x588
    @"HCINT[4]": mmio.Mmio(packed struct(u32) {
        /// Transfer completed
        XFRC: u1,
        /// Channel halted
        CHH: u1,
        reserved3: u1 = 0,
        /// STALL response received interrupt
        STALL: u1,
        /// NAK response received interrupt
        NAK: u1,
        /// ACK response received/transmitted interrupt
        ACK: u1,
        reserved7: u1 = 0,
        /// Transaction error
        TXERR: u1,
        /// Babble error
        BBERR: u1,
        /// Frame overrun
        FRMOR: u1,
        /// Data toggle error
        DTERR: u1,
        padding: u21 = 0,
    }),
    /// Host channel mask register
    /// offset: 0x58c
    @"HCINTMSK[4]": mmio.Mmio(packed struct(u32) {
        /// Transfer completed mask
        XFRCM: u1,
        /// Channel halted mask
        CHHM: u1,
        reserved3: u1 = 0,
        /// STALL response received interrupt mask
        STALLM: u1,
        /// NAK response received interrupt mask
        NAKM: u1,
        /// ACK response received/transmitted interrupt mask
        ACKM: u1,
        /// Response received interrupt mask
        NYET: u1,
        /// Transaction error mask
        TXERRM: u1,
        /// Babble error mask
        BBERRM: u1,
        /// Frame overrun mask
        FRMORM: u1,
        /// Data toggle error mask
        DTERRM: u1,
        padding: u21 = 0,
    }),
    /// Host channel transfer size register
    /// offset: 0x590
    @"HCTSIZ[4]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Data PID
        DPID: u2,
        padding: u1 = 0,
    }),
    /// offset: 0x594
    reserved1428: [12]u8,
    /// Host channel characteristics register
    /// offset: 0x5a0
    @"HCCHAR[5]": mmio.Mmio(packed struct(u32) {
        /// Maximum packet size
        MPSIZ: u11,
        /// Endpoint number
        EPNUM: u4,
        /// Endpoint direction
        EPDIR: u1,
        reserved17: u1 = 0,
        /// Low-speed device
        LSDEV: u1,
        /// Endpoint type
        EPTYP: EPTYP,
        /// Multicount
        MCNT: u2,
        /// Device address
        DAD: u7,
        /// Odd frame
        ODDFRM: u1,
        /// Channel disable
        CHDIS: u1,
        /// Channel enable
        CHENA: u1,
    }),
    /// Host channel split control register
    /// offset: 0x5a4
    @"HCSPLT[5]": u32,
    /// Host channel interrupt register
    /// offset: 0x5a8
    @"HCINT[5]": mmio.Mmio(packed struct(u32) {
        /// Transfer completed
        XFRC: u1,
        /// Channel halted
        CHH: u1,
        reserved3: u1 = 0,
        /// STALL response received interrupt
        STALL: u1,
        /// NAK response received interrupt
        NAK: u1,
        /// ACK response received/transmitted interrupt
        ACK: u1,
        reserved7: u1 = 0,
        /// Transaction error
        TXERR: u1,
        /// Babble error
        BBERR: u1,
        /// Frame overrun
        FRMOR: u1,
        /// Data toggle error
        DTERR: u1,
        padding: u21 = 0,
    }),
    /// Host channel mask register
    /// offset: 0x5ac
    @"HCINTMSK[5]": mmio.Mmio(packed struct(u32) {
        /// Transfer completed mask
        XFRCM: u1,
        /// Channel halted mask
        CHHM: u1,
        reserved3: u1 = 0,
        /// STALL response received interrupt mask
        STALLM: u1,
        /// NAK response received interrupt mask
        NAKM: u1,
        /// ACK response received/transmitted interrupt mask
        ACKM: u1,
        /// Response received interrupt mask
        NYET: u1,
        /// Transaction error mask
        TXERRM: u1,
        /// Babble error mask
        BBERRM: u1,
        /// Frame overrun mask
        FRMORM: u1,
        /// Data toggle error mask
        DTERRM: u1,
        padding: u21 = 0,
    }),
    /// Host channel transfer size register
    /// offset: 0x5b0
    @"HCTSIZ[5]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Data PID
        DPID: u2,
        padding: u1 = 0,
    }),
    /// offset: 0x5b4
    reserved1460: [12]u8,
    /// Host channel characteristics register
    /// offset: 0x5c0
    @"HCCHAR[6]": mmio.Mmio(packed struct(u32) {
        /// Maximum packet size
        MPSIZ: u11,
        /// Endpoint number
        EPNUM: u4,
        /// Endpoint direction
        EPDIR: u1,
        reserved17: u1 = 0,
        /// Low-speed device
        LSDEV: u1,
        /// Endpoint type
        EPTYP: EPTYP,
        /// Multicount
        MCNT: u2,
        /// Device address
        DAD: u7,
        /// Odd frame
        ODDFRM: u1,
        /// Channel disable
        CHDIS: u1,
        /// Channel enable
        CHENA: u1,
    }),
    /// Host channel split control register
    /// offset: 0x5c4
    @"HCSPLT[6]": u32,
    /// Host channel interrupt register
    /// offset: 0x5c8
    @"HCINT[6]": mmio.Mmio(packed struct(u32) {
        /// Transfer completed
        XFRC: u1,
        /// Channel halted
        CHH: u1,
        reserved3: u1 = 0,
        /// STALL response received interrupt
        STALL: u1,
        /// NAK response received interrupt
        NAK: u1,
        /// ACK response received/transmitted interrupt
        ACK: u1,
        reserved7: u1 = 0,
        /// Transaction error
        TXERR: u1,
        /// Babble error
        BBERR: u1,
        /// Frame overrun
        FRMOR: u1,
        /// Data toggle error
        DTERR: u1,
        padding: u21 = 0,
    }),
    /// Host channel mask register
    /// offset: 0x5cc
    @"HCINTMSK[6]": mmio.Mmio(packed struct(u32) {
        /// Transfer completed mask
        XFRCM: u1,
        /// Channel halted mask
        CHHM: u1,
        reserved3: u1 = 0,
        /// STALL response received interrupt mask
        STALLM: u1,
        /// NAK response received interrupt mask
        NAKM: u1,
        /// ACK response received/transmitted interrupt mask
        ACKM: u1,
        /// Response received interrupt mask
        NYET: u1,
        /// Transaction error mask
        TXERRM: u1,
        /// Babble error mask
        BBERRM: u1,
        /// Frame overrun mask
        FRMORM: u1,
        /// Data toggle error mask
        DTERRM: u1,
        padding: u21 = 0,
    }),
    /// Host channel transfer size register
    /// offset: 0x5d0
    @"HCTSIZ[6]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Data PID
        DPID: u2,
        padding: u1 = 0,
    }),
    /// offset: 0x5d4
    reserved1492: [12]u8,
    /// Host channel characteristics register
    /// offset: 0x5e0
    @"HCCHAR[7]": mmio.Mmio(packed struct(u32) {
        /// Maximum packet size
        MPSIZ: u11,
        /// Endpoint number
        EPNUM: u4,
        /// Endpoint direction
        EPDIR: u1,
        reserved17: u1 = 0,
        /// Low-speed device
        LSDEV: u1,
        /// Endpoint type
        EPTYP: EPTYP,
        /// Multicount
        MCNT: u2,
        /// Device address
        DAD: u7,
        /// Odd frame
        ODDFRM: u1,
        /// Channel disable
        CHDIS: u1,
        /// Channel enable
        CHENA: u1,
    }),
    /// Host channel split control register
    /// offset: 0x5e4
    @"HCSPLT[7]": u32,
    /// Host channel interrupt register
    /// offset: 0x5e8
    @"HCINT[7]": mmio.Mmio(packed struct(u32) {
        /// Transfer completed
        XFRC: u1,
        /// Channel halted
        CHH: u1,
        reserved3: u1 = 0,
        /// STALL response received interrupt
        STALL: u1,
        /// NAK response received interrupt
        NAK: u1,
        /// ACK response received/transmitted interrupt
        ACK: u1,
        reserved7: u1 = 0,
        /// Transaction error
        TXERR: u1,
        /// Babble error
        BBERR: u1,
        /// Frame overrun
        FRMOR: u1,
        /// Data toggle error
        DTERR: u1,
        padding: u21 = 0,
    }),
    /// Host channel mask register
    /// offset: 0x5ec
    @"HCINTMSK[7]": mmio.Mmio(packed struct(u32) {
        /// Transfer completed mask
        XFRCM: u1,
        /// Channel halted mask
        CHHM: u1,
        reserved3: u1 = 0,
        /// STALL response received interrupt mask
        STALLM: u1,
        /// NAK response received interrupt mask
        NAKM: u1,
        /// ACK response received/transmitted interrupt mask
        ACKM: u1,
        /// Response received interrupt mask
        NYET: u1,
        /// Transaction error mask
        TXERRM: u1,
        /// Babble error mask
        BBERRM: u1,
        /// Frame overrun mask
        FRMORM: u1,
        /// Data toggle error mask
        DTERRM: u1,
        padding: u21 = 0,
    }),
    /// Host channel transfer size register
    /// offset: 0x5f0
    @"HCTSIZ[7]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Data PID
        DPID: u2,
        padding: u1 = 0,
    }),
    /// offset: 0x5f4
    reserved1524: [12]u8,
    /// Host channel characteristics register
    /// offset: 0x600
    @"HCCHAR[8]": mmio.Mmio(packed struct(u32) {
        /// Maximum packet size
        MPSIZ: u11,
        /// Endpoint number
        EPNUM: u4,
        /// Endpoint direction
        EPDIR: u1,
        reserved17: u1 = 0,
        /// Low-speed device
        LSDEV: u1,
        /// Endpoint type
        EPTYP: EPTYP,
        /// Multicount
        MCNT: u2,
        /// Device address
        DAD: u7,
        /// Odd frame
        ODDFRM: u1,
        /// Channel disable
        CHDIS: u1,
        /// Channel enable
        CHENA: u1,
    }),
    /// Host channel split control register
    /// offset: 0x604
    @"HCSPLT[8]": u32,
    /// Host channel interrupt register
    /// offset: 0x608
    @"HCINT[8]": mmio.Mmio(packed struct(u32) {
        /// Transfer completed
        XFRC: u1,
        /// Channel halted
        CHH: u1,
        reserved3: u1 = 0,
        /// STALL response received interrupt
        STALL: u1,
        /// NAK response received interrupt
        NAK: u1,
        /// ACK response received/transmitted interrupt
        ACK: u1,
        reserved7: u1 = 0,
        /// Transaction error
        TXERR: u1,
        /// Babble error
        BBERR: u1,
        /// Frame overrun
        FRMOR: u1,
        /// Data toggle error
        DTERR: u1,
        padding: u21 = 0,
    }),
    /// Host channel mask register
    /// offset: 0x60c
    @"HCINTMSK[8]": mmio.Mmio(packed struct(u32) {
        /// Transfer completed mask
        XFRCM: u1,
        /// Channel halted mask
        CHHM: u1,
        reserved3: u1 = 0,
        /// STALL response received interrupt mask
        STALLM: u1,
        /// NAK response received interrupt mask
        NAKM: u1,
        /// ACK response received/transmitted interrupt mask
        ACKM: u1,
        /// Response received interrupt mask
        NYET: u1,
        /// Transaction error mask
        TXERRM: u1,
        /// Babble error mask
        BBERRM: u1,
        /// Frame overrun mask
        FRMORM: u1,
        /// Data toggle error mask
        DTERRM: u1,
        padding: u21 = 0,
    }),
    /// Host channel transfer size register
    /// offset: 0x610
    @"HCTSIZ[8]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Data PID
        DPID: u2,
        padding: u1 = 0,
    }),
    /// offset: 0x614
    reserved1556: [12]u8,
    /// Host channel characteristics register
    /// offset: 0x620
    @"HCCHAR[9]": mmio.Mmio(packed struct(u32) {
        /// Maximum packet size
        MPSIZ: u11,
        /// Endpoint number
        EPNUM: u4,
        /// Endpoint direction
        EPDIR: u1,
        reserved17: u1 = 0,
        /// Low-speed device
        LSDEV: u1,
        /// Endpoint type
        EPTYP: EPTYP,
        /// Multicount
        MCNT: u2,
        /// Device address
        DAD: u7,
        /// Odd frame
        ODDFRM: u1,
        /// Channel disable
        CHDIS: u1,
        /// Channel enable
        CHENA: u1,
    }),
    /// Host channel split control register
    /// offset: 0x624
    @"HCSPLT[9]": u32,
    /// Host channel interrupt register
    /// offset: 0x628
    @"HCINT[9]": mmio.Mmio(packed struct(u32) {
        /// Transfer completed
        XFRC: u1,
        /// Channel halted
        CHH: u1,
        reserved3: u1 = 0,
        /// STALL response received interrupt
        STALL: u1,
        /// NAK response received interrupt
        NAK: u1,
        /// ACK response received/transmitted interrupt
        ACK: u1,
        reserved7: u1 = 0,
        /// Transaction error
        TXERR: u1,
        /// Babble error
        BBERR: u1,
        /// Frame overrun
        FRMOR: u1,
        /// Data toggle error
        DTERR: u1,
        padding: u21 = 0,
    }),
    /// Host channel mask register
    /// offset: 0x62c
    @"HCINTMSK[9]": mmio.Mmio(packed struct(u32) {
        /// Transfer completed mask
        XFRCM: u1,
        /// Channel halted mask
        CHHM: u1,
        reserved3: u1 = 0,
        /// STALL response received interrupt mask
        STALLM: u1,
        /// NAK response received interrupt mask
        NAKM: u1,
        /// ACK response received/transmitted interrupt mask
        ACKM: u1,
        /// Response received interrupt mask
        NYET: u1,
        /// Transaction error mask
        TXERRM: u1,
        /// Babble error mask
        BBERRM: u1,
        /// Frame overrun mask
        FRMORM: u1,
        /// Data toggle error mask
        DTERRM: u1,
        padding: u21 = 0,
    }),
    /// Host channel transfer size register
    /// offset: 0x630
    @"HCTSIZ[9]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Data PID
        DPID: u2,
        padding: u1 = 0,
    }),
    /// offset: 0x634
    reserved1588: [12]u8,
    /// Host channel characteristics register
    /// offset: 0x640
    @"HCCHAR[10]": mmio.Mmio(packed struct(u32) {
        /// Maximum packet size
        MPSIZ: u11,
        /// Endpoint number
        EPNUM: u4,
        /// Endpoint direction
        EPDIR: u1,
        reserved17: u1 = 0,
        /// Low-speed device
        LSDEV: u1,
        /// Endpoint type
        EPTYP: EPTYP,
        /// Multicount
        MCNT: u2,
        /// Device address
        DAD: u7,
        /// Odd frame
        ODDFRM: u1,
        /// Channel disable
        CHDIS: u1,
        /// Channel enable
        CHENA: u1,
    }),
    /// Host channel split control register
    /// offset: 0x644
    @"HCSPLT[10]": u32,
    /// Host channel interrupt register
    /// offset: 0x648
    @"HCINT[10]": mmio.Mmio(packed struct(u32) {
        /// Transfer completed
        XFRC: u1,
        /// Channel halted
        CHH: u1,
        reserved3: u1 = 0,
        /// STALL response received interrupt
        STALL: u1,
        /// NAK response received interrupt
        NAK: u1,
        /// ACK response received/transmitted interrupt
        ACK: u1,
        reserved7: u1 = 0,
        /// Transaction error
        TXERR: u1,
        /// Babble error
        BBERR: u1,
        /// Frame overrun
        FRMOR: u1,
        /// Data toggle error
        DTERR: u1,
        padding: u21 = 0,
    }),
    /// Host channel mask register
    /// offset: 0x64c
    @"HCINTMSK[10]": mmio.Mmio(packed struct(u32) {
        /// Transfer completed mask
        XFRCM: u1,
        /// Channel halted mask
        CHHM: u1,
        reserved3: u1 = 0,
        /// STALL response received interrupt mask
        STALLM: u1,
        /// NAK response received interrupt mask
        NAKM: u1,
        /// ACK response received/transmitted interrupt mask
        ACKM: u1,
        /// Response received interrupt mask
        NYET: u1,
        /// Transaction error mask
        TXERRM: u1,
        /// Babble error mask
        BBERRM: u1,
        /// Frame overrun mask
        FRMORM: u1,
        /// Data toggle error mask
        DTERRM: u1,
        padding: u21 = 0,
    }),
    /// Host channel transfer size register
    /// offset: 0x650
    @"HCTSIZ[10]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Data PID
        DPID: u2,
        padding: u1 = 0,
    }),
    /// offset: 0x654
    reserved1620: [12]u8,
    /// Host channel characteristics register
    /// offset: 0x660
    @"HCCHAR[11]": mmio.Mmio(packed struct(u32) {
        /// Maximum packet size
        MPSIZ: u11,
        /// Endpoint number
        EPNUM: u4,
        /// Endpoint direction
        EPDIR: u1,
        reserved17: u1 = 0,
        /// Low-speed device
        LSDEV: u1,
        /// Endpoint type
        EPTYP: EPTYP,
        /// Multicount
        MCNT: u2,
        /// Device address
        DAD: u7,
        /// Odd frame
        ODDFRM: u1,
        /// Channel disable
        CHDIS: u1,
        /// Channel enable
        CHENA: u1,
    }),
    /// Host channel split control register
    /// offset: 0x664
    @"HCSPLT[11]": u32,
    /// Host channel interrupt register
    /// offset: 0x668
    @"HCINT[11]": mmio.Mmio(packed struct(u32) {
        /// Transfer completed
        XFRC: u1,
        /// Channel halted
        CHH: u1,
        reserved3: u1 = 0,
        /// STALL response received interrupt
        STALL: u1,
        /// NAK response received interrupt
        NAK: u1,
        /// ACK response received/transmitted interrupt
        ACK: u1,
        reserved7: u1 = 0,
        /// Transaction error
        TXERR: u1,
        /// Babble error
        BBERR: u1,
        /// Frame overrun
        FRMOR: u1,
        /// Data toggle error
        DTERR: u1,
        padding: u21 = 0,
    }),
    /// Host channel mask register
    /// offset: 0x66c
    @"HCINTMSK[11]": mmio.Mmio(packed struct(u32) {
        /// Transfer completed mask
        XFRCM: u1,
        /// Channel halted mask
        CHHM: u1,
        reserved3: u1 = 0,
        /// STALL response received interrupt mask
        STALLM: u1,
        /// NAK response received interrupt mask
        NAKM: u1,
        /// ACK response received/transmitted interrupt mask
        ACKM: u1,
        /// Response received interrupt mask
        NYET: u1,
        /// Transaction error mask
        TXERRM: u1,
        /// Babble error mask
        BBERRM: u1,
        /// Frame overrun mask
        FRMORM: u1,
        /// Data toggle error mask
        DTERRM: u1,
        padding: u21 = 0,
    }),
    /// Host channel transfer size register
    /// offset: 0x670
    @"HCTSIZ[11]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Data PID
        DPID: u2,
        padding: u1 = 0,
    }),
    /// offset: 0x674
    reserved1652: [396]u8,
    /// Device configuration register
    /// offset: 0x800
    DCFG: mmio.Mmio(packed struct(u32) {
        /// Device speed
        DSPD: DSPD,
        /// Non-zero-length status OUT handshake
        NZLSOHSK: u1,
        reserved4: u1 = 0,
        /// Device address
        DAD: u7,
        /// Periodic frame interval
        PFIVL: PFIVL,
        reserved14: u1 = 0,
        /// Transceiver delay
        XCVRDLY: u1,
        padding: u17 = 0,
    }),
    /// Device control register
    /// offset: 0x804
    DCTL: mmio.Mmio(packed struct(u32) {
        /// Remote wakeup signaling
        RWUSIG: u1,
        /// Soft disconnect
        SDIS: u1,
        /// Global IN NAK status
        GINSTS: u1,
        /// Global OUT NAK status
        GONSTS: u1,
        /// Test control
        TCTL: u3,
        /// Set global IN NAK
        SGINAK: u1,
        /// Clear global IN NAK
        CGINAK: u1,
        /// Set global OUT NAK
        SGONAK: u1,
        /// Clear global OUT NAK
        CGONAK: u1,
        /// Power-on programming done
        POPRGDNE: u1,
        padding: u20 = 0,
    }),
    /// Device status register
    /// offset: 0x808
    DSTS: mmio.Mmio(packed struct(u32) {
        /// Suspend status
        SUSPSTS: u1,
        /// Enumerated speed
        ENUMSPD: DSPD,
        /// Erratic error
        EERR: u1,
        reserved8: u4 = 0,
        /// Frame number of the received SOF
        FNSOF: u14,
        padding: u10 = 0,
    }),
    /// offset: 0x80c
    reserved2060: [4]u8,
    /// Device IN endpoint common interrupt mask register
    /// offset: 0x810
    DIEPMSK: mmio.Mmio(packed struct(u32) {
        /// Transfer completed interrupt mask
        XFRCM: u1,
        /// Endpoint disabled interrupt mask
        EPDM: u1,
        reserved3: u1 = 0,
        /// Timeout condition mask (Non-isochronous endpoints)
        TOM: u1,
        /// IN token received when TxFIFO empty mask
        ITTXFEMSK: u1,
        /// IN token received with EP mismatch mask
        INEPNMM: u1,
        /// IN endpoint NAK effective mask
        INEPNEM: u1,
        padding: u25 = 0,
    }),
    /// Device OUT endpoint common interrupt mask register
    /// offset: 0x814
    DOEPMSK: mmio.Mmio(packed struct(u32) {
        /// Transfer completed interrupt mask
        XFRCM: u1,
        /// Endpoint disabled interrupt mask
        EPDM: u1,
        reserved3: u1 = 0,
        /// SETUP phase done mask
        STUPM: u1,
        /// OUT token received when endpoint disabled mask
        OTEPDM: u1,
        padding: u27 = 0,
    }),
    /// Device all endpoints interrupt register
    /// offset: 0x818
    DAINT: mmio.Mmio(packed struct(u32) {
        /// IN endpoint interrupt bits
        IEPINT: u16,
        /// OUT endpoint interrupt bits
        OEPINT: u16,
    }),
    /// All endpoints interrupt mask register
    /// offset: 0x81c
    DAINTMSK: mmio.Mmio(packed struct(u32) {
        /// IN EP interrupt mask bits
        IEPM: u16,
        /// OUT EP interrupt mask bits
        OEPM: u16,
    }),
    /// offset: 0x820
    reserved2080: [8]u8,
    /// Device VBUS discharge time register
    /// offset: 0x828
    DVBUSDIS: mmio.Mmio(packed struct(u32) {
        /// Device VBUS discharge time
        VBUSDT: u16,
        padding: u16 = 0,
    }),
    /// Device VBUS pulsing time register
    /// offset: 0x82c
    DVBUSPULSE: mmio.Mmio(packed struct(u32) {
        /// Device VBUS pulsing time
        DVBUSP: u12,
        padding: u20 = 0,
    }),
    /// offset: 0x830
    reserved2096: [4]u8,
    /// Device IN endpoint FIFO empty interrupt mask register
    /// offset: 0x834
    DIEPEMPMSK: mmio.Mmio(packed struct(u32) {
        /// IN EP Tx FIFO empty interrupt mask bits
        INEPTXFEM: u16,
        padding: u16 = 0,
    }),
    /// offset: 0x838
    reserved2104: [200]u8,
    /// Device IN endpoint control register
    /// offset: 0x900
    @"DIEPCTL[0]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        /// TXFNUM
        TXFNUM: u4,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM/SD1PID
        SODDFRM_SD1PID: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0x904
    reserved2308: [4]u8,
    /// Device IN endpoint interrupt register
    /// offset: 0x908
    @"DIEPINT[0]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// TOC
        TOC: u1,
        /// ITTXFE
        ITTXFE: u1,
        reserved6: u1 = 0,
        /// INEPNE
        INEPNE: u1,
        /// TXFE
        TXFE: u1,
        padding: u24 = 0,
    }),
    /// offset: 0x90c
    reserved2316: [4]u8,
    /// Device IN endpoint transfer size register
    /// offset: 0x910
    @"DIEPTSIZ[0]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Multi count
        MCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0x914
    reserved2324: [4]u8,
    /// Device IN endpoint transmit FIFO status register
    /// offset: 0x918
    @"DTXFSTS[0]": mmio.Mmio(packed struct(u32) {
        /// IN endpoint TxFIFO space available
        INEPTFSAV: u16,
        padding: u16 = 0,
    }),
    /// offset: 0x91c
    reserved2332: [4]u8,
    /// Device IN endpoint control register
    /// offset: 0x920
    @"DIEPCTL[1]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        /// TXFNUM
        TXFNUM: u4,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM/SD1PID
        SODDFRM_SD1PID: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0x924
    reserved2340: [4]u8,
    /// Device IN endpoint interrupt register
    /// offset: 0x928
    @"DIEPINT[1]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// TOC
        TOC: u1,
        /// ITTXFE
        ITTXFE: u1,
        reserved6: u1 = 0,
        /// INEPNE
        INEPNE: u1,
        /// TXFE
        TXFE: u1,
        padding: u24 = 0,
    }),
    /// offset: 0x92c
    reserved2348: [4]u8,
    /// Device IN endpoint transfer size register
    /// offset: 0x930
    @"DIEPTSIZ[1]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Multi count
        MCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0x934
    reserved2356: [4]u8,
    /// Device IN endpoint transmit FIFO status register
    /// offset: 0x938
    @"DTXFSTS[1]": mmio.Mmio(packed struct(u32) {
        /// IN endpoint TxFIFO space available
        INEPTFSAV: u16,
        padding: u16 = 0,
    }),
    /// offset: 0x93c
    reserved2364: [4]u8,
    /// Device IN endpoint control register
    /// offset: 0x940
    @"DIEPCTL[2]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        /// TXFNUM
        TXFNUM: u4,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM/SD1PID
        SODDFRM_SD1PID: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0x944
    reserved2372: [4]u8,
    /// Device IN endpoint interrupt register
    /// offset: 0x948
    @"DIEPINT[2]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// TOC
        TOC: u1,
        /// ITTXFE
        ITTXFE: u1,
        reserved6: u1 = 0,
        /// INEPNE
        INEPNE: u1,
        /// TXFE
        TXFE: u1,
        padding: u24 = 0,
    }),
    /// offset: 0x94c
    reserved2380: [4]u8,
    /// Device IN endpoint transfer size register
    /// offset: 0x950
    @"DIEPTSIZ[2]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Multi count
        MCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0x954
    reserved2388: [4]u8,
    /// Device IN endpoint transmit FIFO status register
    /// offset: 0x958
    @"DTXFSTS[2]": mmio.Mmio(packed struct(u32) {
        /// IN endpoint TxFIFO space available
        INEPTFSAV: u16,
        padding: u16 = 0,
    }),
    /// offset: 0x95c
    reserved2396: [4]u8,
    /// Device IN endpoint control register
    /// offset: 0x960
    @"DIEPCTL[3]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        /// TXFNUM
        TXFNUM: u4,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM/SD1PID
        SODDFRM_SD1PID: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0x964
    reserved2404: [4]u8,
    /// Device IN endpoint interrupt register
    /// offset: 0x968
    @"DIEPINT[3]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// TOC
        TOC: u1,
        /// ITTXFE
        ITTXFE: u1,
        reserved6: u1 = 0,
        /// INEPNE
        INEPNE: u1,
        /// TXFE
        TXFE: u1,
        padding: u24 = 0,
    }),
    /// offset: 0x96c
    reserved2412: [4]u8,
    /// Device IN endpoint transfer size register
    /// offset: 0x970
    @"DIEPTSIZ[3]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Multi count
        MCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0x974
    reserved2420: [4]u8,
    /// Device IN endpoint transmit FIFO status register
    /// offset: 0x978
    @"DTXFSTS[3]": mmio.Mmio(packed struct(u32) {
        /// IN endpoint TxFIFO space available
        INEPTFSAV: u16,
        padding: u16 = 0,
    }),
    /// offset: 0x97c
    reserved2428: [4]u8,
    /// Device IN endpoint control register
    /// offset: 0x980
    @"DIEPCTL[4]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        /// TXFNUM
        TXFNUM: u4,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM/SD1PID
        SODDFRM_SD1PID: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0x984
    reserved2436: [4]u8,
    /// Device IN endpoint interrupt register
    /// offset: 0x988
    @"DIEPINT[4]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// TOC
        TOC: u1,
        /// ITTXFE
        ITTXFE: u1,
        reserved6: u1 = 0,
        /// INEPNE
        INEPNE: u1,
        /// TXFE
        TXFE: u1,
        padding: u24 = 0,
    }),
    /// offset: 0x98c
    reserved2444: [4]u8,
    /// Device IN endpoint transfer size register
    /// offset: 0x990
    @"DIEPTSIZ[4]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Multi count
        MCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0x994
    reserved2452: [4]u8,
    /// Device IN endpoint transmit FIFO status register
    /// offset: 0x998
    @"DTXFSTS[4]": mmio.Mmio(packed struct(u32) {
        /// IN endpoint TxFIFO space available
        INEPTFSAV: u16,
        padding: u16 = 0,
    }),
    /// offset: 0x99c
    reserved2460: [4]u8,
    /// Device IN endpoint control register
    /// offset: 0x9a0
    @"DIEPCTL[5]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        /// TXFNUM
        TXFNUM: u4,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM/SD1PID
        SODDFRM_SD1PID: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0x9a4
    reserved2468: [4]u8,
    /// Device IN endpoint interrupt register
    /// offset: 0x9a8
    @"DIEPINT[5]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// TOC
        TOC: u1,
        /// ITTXFE
        ITTXFE: u1,
        reserved6: u1 = 0,
        /// INEPNE
        INEPNE: u1,
        /// TXFE
        TXFE: u1,
        padding: u24 = 0,
    }),
    /// offset: 0x9ac
    reserved2476: [4]u8,
    /// Device IN endpoint transfer size register
    /// offset: 0x9b0
    @"DIEPTSIZ[5]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Multi count
        MCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0x9b4
    reserved2484: [4]u8,
    /// Device IN endpoint transmit FIFO status register
    /// offset: 0x9b8
    @"DTXFSTS[5]": mmio.Mmio(packed struct(u32) {
        /// IN endpoint TxFIFO space available
        INEPTFSAV: u16,
        padding: u16 = 0,
    }),
    /// offset: 0x9bc
    reserved2492: [4]u8,
    /// Device IN endpoint control register
    /// offset: 0x9c0
    @"DIEPCTL[6]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        /// TXFNUM
        TXFNUM: u4,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM/SD1PID
        SODDFRM_SD1PID: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0x9c4
    reserved2500: [4]u8,
    /// Device IN endpoint interrupt register
    /// offset: 0x9c8
    @"DIEPINT[6]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// TOC
        TOC: u1,
        /// ITTXFE
        ITTXFE: u1,
        reserved6: u1 = 0,
        /// INEPNE
        INEPNE: u1,
        /// TXFE
        TXFE: u1,
        padding: u24 = 0,
    }),
    /// offset: 0x9cc
    reserved2508: [4]u8,
    /// Device IN endpoint transfer size register
    /// offset: 0x9d0
    @"DIEPTSIZ[6]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Multi count
        MCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0x9d4
    reserved2516: [4]u8,
    /// Device IN endpoint transmit FIFO status register
    /// offset: 0x9d8
    @"DTXFSTS[6]": mmio.Mmio(packed struct(u32) {
        /// IN endpoint TxFIFO space available
        INEPTFSAV: u16,
        padding: u16 = 0,
    }),
    /// offset: 0x9dc
    reserved2524: [4]u8,
    /// Device IN endpoint control register
    /// offset: 0x9e0
    @"DIEPCTL[7]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        /// TXFNUM
        TXFNUM: u4,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM/SD1PID
        SODDFRM_SD1PID: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0x9e4
    reserved2532: [4]u8,
    /// Device IN endpoint interrupt register
    /// offset: 0x9e8
    @"DIEPINT[7]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// TOC
        TOC: u1,
        /// ITTXFE
        ITTXFE: u1,
        reserved6: u1 = 0,
        /// INEPNE
        INEPNE: u1,
        /// TXFE
        TXFE: u1,
        padding: u24 = 0,
    }),
    /// offset: 0x9ec
    reserved2540: [4]u8,
    /// Device IN endpoint transfer size register
    /// offset: 0x9f0
    @"DIEPTSIZ[7]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Multi count
        MCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0x9f4
    reserved2548: [4]u8,
    /// Device IN endpoint transmit FIFO status register
    /// offset: 0x9f8
    @"DTXFSTS[7]": mmio.Mmio(packed struct(u32) {
        /// IN endpoint TxFIFO space available
        INEPTFSAV: u16,
        padding: u16 = 0,
    }),
    /// offset: 0x9fc
    reserved2556: [4]u8,
    /// Device IN endpoint control register
    /// offset: 0xa00
    @"DIEPCTL[8]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        /// TXFNUM
        TXFNUM: u4,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM/SD1PID
        SODDFRM_SD1PID: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0xa04
    reserved2564: [4]u8,
    /// Device IN endpoint interrupt register
    /// offset: 0xa08
    @"DIEPINT[8]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// TOC
        TOC: u1,
        /// ITTXFE
        ITTXFE: u1,
        reserved6: u1 = 0,
        /// INEPNE
        INEPNE: u1,
        /// TXFE
        TXFE: u1,
        padding: u24 = 0,
    }),
    /// offset: 0xa0c
    reserved2572: [4]u8,
    /// Device IN endpoint transfer size register
    /// offset: 0xa10
    @"DIEPTSIZ[8]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Multi count
        MCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0xa14
    reserved2580: [4]u8,
    /// Device IN endpoint transmit FIFO status register
    /// offset: 0xa18
    @"DTXFSTS[8]": mmio.Mmio(packed struct(u32) {
        /// IN endpoint TxFIFO space available
        INEPTFSAV: u16,
        padding: u16 = 0,
    }),
    /// offset: 0xa1c
    reserved2588: [4]u8,
    /// Device IN endpoint control register
    /// offset: 0xa20
    @"DIEPCTL[9]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        /// TXFNUM
        TXFNUM: u4,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM/SD1PID
        SODDFRM_SD1PID: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0xa24
    reserved2596: [4]u8,
    /// Device IN endpoint interrupt register
    /// offset: 0xa28
    @"DIEPINT[9]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// TOC
        TOC: u1,
        /// ITTXFE
        ITTXFE: u1,
        reserved6: u1 = 0,
        /// INEPNE
        INEPNE: u1,
        /// TXFE
        TXFE: u1,
        padding: u24 = 0,
    }),
    /// offset: 0xa2c
    reserved2604: [4]u8,
    /// Device IN endpoint transfer size register
    /// offset: 0xa30
    @"DIEPTSIZ[9]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Multi count
        MCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0xa34
    reserved2612: [4]u8,
    /// Device IN endpoint transmit FIFO status register
    /// offset: 0xa38
    @"DTXFSTS[9]": mmio.Mmio(packed struct(u32) {
        /// IN endpoint TxFIFO space available
        INEPTFSAV: u16,
        padding: u16 = 0,
    }),
    /// offset: 0xa3c
    reserved2620: [4]u8,
    /// Device IN endpoint control register
    /// offset: 0xa40
    @"DIEPCTL[10]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        /// TXFNUM
        TXFNUM: u4,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM/SD1PID
        SODDFRM_SD1PID: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0xa44
    reserved2628: [4]u8,
    /// Device IN endpoint interrupt register
    /// offset: 0xa48
    @"DIEPINT[10]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// TOC
        TOC: u1,
        /// ITTXFE
        ITTXFE: u1,
        reserved6: u1 = 0,
        /// INEPNE
        INEPNE: u1,
        /// TXFE
        TXFE: u1,
        padding: u24 = 0,
    }),
    /// offset: 0xa4c
    reserved2636: [4]u8,
    /// Device IN endpoint transfer size register
    /// offset: 0xa50
    @"DIEPTSIZ[10]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Multi count
        MCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0xa54
    reserved2644: [4]u8,
    /// Device IN endpoint transmit FIFO status register
    /// offset: 0xa58
    @"DTXFSTS[10]": mmio.Mmio(packed struct(u32) {
        /// IN endpoint TxFIFO space available
        INEPTFSAV: u16,
        padding: u16 = 0,
    }),
    /// offset: 0xa5c
    reserved2652: [4]u8,
    /// Device IN endpoint control register
    /// offset: 0xa60
    @"DIEPCTL[11]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        /// TXFNUM
        TXFNUM: u4,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM/SD1PID
        SODDFRM_SD1PID: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0xa64
    reserved2660: [4]u8,
    /// Device IN endpoint interrupt register
    /// offset: 0xa68
    @"DIEPINT[11]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// TOC
        TOC: u1,
        /// ITTXFE
        ITTXFE: u1,
        reserved6: u1 = 0,
        /// INEPNE
        INEPNE: u1,
        /// TXFE
        TXFE: u1,
        padding: u24 = 0,
    }),
    /// offset: 0xa6c
    reserved2668: [4]u8,
    /// Device IN endpoint transfer size register
    /// offset: 0xa70
    @"DIEPTSIZ[11]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Multi count
        MCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0xa74
    reserved2676: [4]u8,
    /// Device IN endpoint transmit FIFO status register
    /// offset: 0xa78
    @"DTXFSTS[11]": mmio.Mmio(packed struct(u32) {
        /// IN endpoint TxFIFO space available
        INEPTFSAV: u16,
        padding: u16 = 0,
    }),
    /// offset: 0xa7c
    reserved2684: [4]u8,
    /// Device IN endpoint control register
    /// offset: 0xa80
    @"DIEPCTL[12]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        /// TXFNUM
        TXFNUM: u4,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM/SD1PID
        SODDFRM_SD1PID: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0xa84
    reserved2692: [4]u8,
    /// Device IN endpoint interrupt register
    /// offset: 0xa88
    @"DIEPINT[12]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// TOC
        TOC: u1,
        /// ITTXFE
        ITTXFE: u1,
        reserved6: u1 = 0,
        /// INEPNE
        INEPNE: u1,
        /// TXFE
        TXFE: u1,
        padding: u24 = 0,
    }),
    /// offset: 0xa8c
    reserved2700: [4]u8,
    /// Device IN endpoint transfer size register
    /// offset: 0xa90
    @"DIEPTSIZ[12]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Multi count
        MCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0xa94
    reserved2708: [4]u8,
    /// Device IN endpoint transmit FIFO status register
    /// offset: 0xa98
    @"DTXFSTS[12]": mmio.Mmio(packed struct(u32) {
        /// IN endpoint TxFIFO space available
        INEPTFSAV: u16,
        padding: u16 = 0,
    }),
    /// offset: 0xa9c
    reserved2716: [4]u8,
    /// Device IN endpoint control register
    /// offset: 0xaa0
    @"DIEPCTL[13]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        /// TXFNUM
        TXFNUM: u4,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM/SD1PID
        SODDFRM_SD1PID: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0xaa4
    reserved2724: [4]u8,
    /// Device IN endpoint interrupt register
    /// offset: 0xaa8
    @"DIEPINT[13]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// TOC
        TOC: u1,
        /// ITTXFE
        ITTXFE: u1,
        reserved6: u1 = 0,
        /// INEPNE
        INEPNE: u1,
        /// TXFE
        TXFE: u1,
        padding: u24 = 0,
    }),
    /// offset: 0xaac
    reserved2732: [4]u8,
    /// Device IN endpoint transfer size register
    /// offset: 0xab0
    @"DIEPTSIZ[13]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Multi count
        MCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0xab4
    reserved2740: [4]u8,
    /// Device IN endpoint transmit FIFO status register
    /// offset: 0xab8
    @"DTXFSTS[13]": mmio.Mmio(packed struct(u32) {
        /// IN endpoint TxFIFO space available
        INEPTFSAV: u16,
        padding: u16 = 0,
    }),
    /// offset: 0xabc
    reserved2748: [4]u8,
    /// Device IN endpoint control register
    /// offset: 0xac0
    @"DIEPCTL[14]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        /// TXFNUM
        TXFNUM: u4,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM/SD1PID
        SODDFRM_SD1PID: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0xac4
    reserved2756: [4]u8,
    /// Device IN endpoint interrupt register
    /// offset: 0xac8
    @"DIEPINT[14]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// TOC
        TOC: u1,
        /// ITTXFE
        ITTXFE: u1,
        reserved6: u1 = 0,
        /// INEPNE
        INEPNE: u1,
        /// TXFE
        TXFE: u1,
        padding: u24 = 0,
    }),
    /// offset: 0xacc
    reserved2764: [4]u8,
    /// Device IN endpoint transfer size register
    /// offset: 0xad0
    @"DIEPTSIZ[14]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Multi count
        MCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0xad4
    reserved2772: [4]u8,
    /// Device IN endpoint transmit FIFO status register
    /// offset: 0xad8
    @"DTXFSTS[14]": mmio.Mmio(packed struct(u32) {
        /// IN endpoint TxFIFO space available
        INEPTFSAV: u16,
        padding: u16 = 0,
    }),
    /// offset: 0xadc
    reserved2780: [4]u8,
    /// Device IN endpoint control register
    /// offset: 0xae0
    @"DIEPCTL[15]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        /// TXFNUM
        TXFNUM: u4,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM/SD1PID
        SODDFRM_SD1PID: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0xae4
    reserved2788: [4]u8,
    /// Device IN endpoint interrupt register
    /// offset: 0xae8
    @"DIEPINT[15]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// TOC
        TOC: u1,
        /// ITTXFE
        ITTXFE: u1,
        reserved6: u1 = 0,
        /// INEPNE
        INEPNE: u1,
        /// TXFE
        TXFE: u1,
        padding: u24 = 0,
    }),
    /// offset: 0xaec
    reserved2796: [4]u8,
    /// Device IN endpoint transfer size register
    /// offset: 0xaf0
    @"DIEPTSIZ[15]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Multi count
        MCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0xaf4
    reserved2804: [4]u8,
    /// Device IN endpoint transmit FIFO status register
    /// offset: 0xaf8
    @"DTXFSTS[15]": mmio.Mmio(packed struct(u32) {
        /// IN endpoint TxFIFO space available
        INEPTFSAV: u16,
        padding: u16 = 0,
    }),
    /// offset: 0xafc
    reserved2812: [4]u8,
    /// Device OUT endpoint control register
    /// offset: 0xb00
    @"DOEPCTL[0]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        reserved26: u4 = 0,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM
        SODDFRM: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0xb04
    reserved2820: [4]u8,
    /// Device OUT endpoint interrupt register
    /// offset: 0xb08
    @"DOEPINT[0]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// STUP
        STUP: u1,
        /// OTEPDIS
        OTEPDIS: u1,
        reserved6: u1 = 0,
        /// B2BSTUP
        B2BSTUP: u1,
        padding: u25 = 0,
    }),
    /// offset: 0xb0c
    reserved2828: [4]u8,
    /// Device OUT endpoint transfer size register
    /// offset: 0xb10
    @"DOEPTSIZ[0]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Received data PID/SETUP packet count
        RXDPID_STUPCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0xb14
    reserved2836: [12]u8,
    /// Device OUT endpoint control register
    /// offset: 0xb20
    @"DOEPCTL[1]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        reserved26: u4 = 0,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM
        SODDFRM: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0xb24
    reserved2852: [4]u8,
    /// Device OUT endpoint interrupt register
    /// offset: 0xb28
    @"DOEPINT[1]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// STUP
        STUP: u1,
        /// OTEPDIS
        OTEPDIS: u1,
        reserved6: u1 = 0,
        /// B2BSTUP
        B2BSTUP: u1,
        padding: u25 = 0,
    }),
    /// offset: 0xb2c
    reserved2860: [4]u8,
    /// Device OUT endpoint transfer size register
    /// offset: 0xb30
    @"DOEPTSIZ[1]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Received data PID/SETUP packet count
        RXDPID_STUPCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0xb34
    reserved2868: [12]u8,
    /// Device OUT endpoint control register
    /// offset: 0xb40
    @"DOEPCTL[2]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        reserved26: u4 = 0,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM
        SODDFRM: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0xb44
    reserved2884: [4]u8,
    /// Device OUT endpoint interrupt register
    /// offset: 0xb48
    @"DOEPINT[2]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// STUP
        STUP: u1,
        /// OTEPDIS
        OTEPDIS: u1,
        reserved6: u1 = 0,
        /// B2BSTUP
        B2BSTUP: u1,
        padding: u25 = 0,
    }),
    /// offset: 0xb4c
    reserved2892: [4]u8,
    /// Device OUT endpoint transfer size register
    /// offset: 0xb50
    @"DOEPTSIZ[2]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Received data PID/SETUP packet count
        RXDPID_STUPCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0xb54
    reserved2900: [12]u8,
    /// Device OUT endpoint control register
    /// offset: 0xb60
    @"DOEPCTL[3]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        reserved26: u4 = 0,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM
        SODDFRM: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0xb64
    reserved2916: [4]u8,
    /// Device OUT endpoint interrupt register
    /// offset: 0xb68
    @"DOEPINT[3]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// STUP
        STUP: u1,
        /// OTEPDIS
        OTEPDIS: u1,
        reserved6: u1 = 0,
        /// B2BSTUP
        B2BSTUP: u1,
        padding: u25 = 0,
    }),
    /// offset: 0xb6c
    reserved2924: [4]u8,
    /// Device OUT endpoint transfer size register
    /// offset: 0xb70
    @"DOEPTSIZ[3]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Received data PID/SETUP packet count
        RXDPID_STUPCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0xb74
    reserved2932: [12]u8,
    /// Device OUT endpoint control register
    /// offset: 0xb80
    @"DOEPCTL[4]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        reserved26: u4 = 0,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM
        SODDFRM: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0xb84
    reserved2948: [4]u8,
    /// Device OUT endpoint interrupt register
    /// offset: 0xb88
    @"DOEPINT[4]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// STUP
        STUP: u1,
        /// OTEPDIS
        OTEPDIS: u1,
        reserved6: u1 = 0,
        /// B2BSTUP
        B2BSTUP: u1,
        padding: u25 = 0,
    }),
    /// offset: 0xb8c
    reserved2956: [4]u8,
    /// Device OUT endpoint transfer size register
    /// offset: 0xb90
    @"DOEPTSIZ[4]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Received data PID/SETUP packet count
        RXDPID_STUPCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0xb94
    reserved2964: [12]u8,
    /// Device OUT endpoint control register
    /// offset: 0xba0
    @"DOEPCTL[5]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        reserved26: u4 = 0,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM
        SODDFRM: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0xba4
    reserved2980: [4]u8,
    /// Device OUT endpoint interrupt register
    /// offset: 0xba8
    @"DOEPINT[5]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// STUP
        STUP: u1,
        /// OTEPDIS
        OTEPDIS: u1,
        reserved6: u1 = 0,
        /// B2BSTUP
        B2BSTUP: u1,
        padding: u25 = 0,
    }),
    /// offset: 0xbac
    reserved2988: [4]u8,
    /// Device OUT endpoint transfer size register
    /// offset: 0xbb0
    @"DOEPTSIZ[5]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Received data PID/SETUP packet count
        RXDPID_STUPCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0xbb4
    reserved2996: [12]u8,
    /// Device OUT endpoint control register
    /// offset: 0xbc0
    @"DOEPCTL[6]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        reserved26: u4 = 0,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM
        SODDFRM: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0xbc4
    reserved3012: [4]u8,
    /// Device OUT endpoint interrupt register
    /// offset: 0xbc8
    @"DOEPINT[6]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// STUP
        STUP: u1,
        /// OTEPDIS
        OTEPDIS: u1,
        reserved6: u1 = 0,
        /// B2BSTUP
        B2BSTUP: u1,
        padding: u25 = 0,
    }),
    /// offset: 0xbcc
    reserved3020: [4]u8,
    /// Device OUT endpoint transfer size register
    /// offset: 0xbd0
    @"DOEPTSIZ[6]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Received data PID/SETUP packet count
        RXDPID_STUPCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0xbd4
    reserved3028: [12]u8,
    /// Device OUT endpoint control register
    /// offset: 0xbe0
    @"DOEPCTL[7]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        reserved26: u4 = 0,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM
        SODDFRM: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0xbe4
    reserved3044: [4]u8,
    /// Device OUT endpoint interrupt register
    /// offset: 0xbe8
    @"DOEPINT[7]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// STUP
        STUP: u1,
        /// OTEPDIS
        OTEPDIS: u1,
        reserved6: u1 = 0,
        /// B2BSTUP
        B2BSTUP: u1,
        padding: u25 = 0,
    }),
    /// offset: 0xbec
    reserved3052: [4]u8,
    /// Device OUT endpoint transfer size register
    /// offset: 0xbf0
    @"DOEPTSIZ[7]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Received data PID/SETUP packet count
        RXDPID_STUPCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0xbf4
    reserved3060: [12]u8,
    /// Device OUT endpoint control register
    /// offset: 0xc00
    @"DOEPCTL[8]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        reserved26: u4 = 0,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM
        SODDFRM: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0xc04
    reserved3076: [4]u8,
    /// Device OUT endpoint interrupt register
    /// offset: 0xc08
    @"DOEPINT[8]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// STUP
        STUP: u1,
        /// OTEPDIS
        OTEPDIS: u1,
        reserved6: u1 = 0,
        /// B2BSTUP
        B2BSTUP: u1,
        padding: u25 = 0,
    }),
    /// offset: 0xc0c
    reserved3084: [4]u8,
    /// Device OUT endpoint transfer size register
    /// offset: 0xc10
    @"DOEPTSIZ[8]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Received data PID/SETUP packet count
        RXDPID_STUPCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0xc14
    reserved3092: [12]u8,
    /// Device OUT endpoint control register
    /// offset: 0xc20
    @"DOEPCTL[9]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        reserved26: u4 = 0,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM
        SODDFRM: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0xc24
    reserved3108: [4]u8,
    /// Device OUT endpoint interrupt register
    /// offset: 0xc28
    @"DOEPINT[9]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// STUP
        STUP: u1,
        /// OTEPDIS
        OTEPDIS: u1,
        reserved6: u1 = 0,
        /// B2BSTUP
        B2BSTUP: u1,
        padding: u25 = 0,
    }),
    /// offset: 0xc2c
    reserved3116: [4]u8,
    /// Device OUT endpoint transfer size register
    /// offset: 0xc30
    @"DOEPTSIZ[9]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Received data PID/SETUP packet count
        RXDPID_STUPCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0xc34
    reserved3124: [12]u8,
    /// Device OUT endpoint control register
    /// offset: 0xc40
    @"DOEPCTL[10]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        reserved26: u4 = 0,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM
        SODDFRM: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0xc44
    reserved3140: [4]u8,
    /// Device OUT endpoint interrupt register
    /// offset: 0xc48
    @"DOEPINT[10]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// STUP
        STUP: u1,
        /// OTEPDIS
        OTEPDIS: u1,
        reserved6: u1 = 0,
        /// B2BSTUP
        B2BSTUP: u1,
        padding: u25 = 0,
    }),
    /// offset: 0xc4c
    reserved3148: [4]u8,
    /// Device OUT endpoint transfer size register
    /// offset: 0xc50
    @"DOEPTSIZ[10]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Received data PID/SETUP packet count
        RXDPID_STUPCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0xc54
    reserved3156: [12]u8,
    /// Device OUT endpoint control register
    /// offset: 0xc60
    @"DOEPCTL[11]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        reserved26: u4 = 0,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM
        SODDFRM: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0xc64
    reserved3172: [4]u8,
    /// Device OUT endpoint interrupt register
    /// offset: 0xc68
    @"DOEPINT[11]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// STUP
        STUP: u1,
        /// OTEPDIS
        OTEPDIS: u1,
        reserved6: u1 = 0,
        /// B2BSTUP
        B2BSTUP: u1,
        padding: u25 = 0,
    }),
    /// offset: 0xc6c
    reserved3180: [4]u8,
    /// Device OUT endpoint transfer size register
    /// offset: 0xc70
    @"DOEPTSIZ[11]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Received data PID/SETUP packet count
        RXDPID_STUPCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0xc74
    reserved3188: [12]u8,
    /// Device OUT endpoint control register
    /// offset: 0xc80
    @"DOEPCTL[12]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        reserved26: u4 = 0,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM
        SODDFRM: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0xc84
    reserved3204: [4]u8,
    /// Device OUT endpoint interrupt register
    /// offset: 0xc88
    @"DOEPINT[12]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// STUP
        STUP: u1,
        /// OTEPDIS
        OTEPDIS: u1,
        reserved6: u1 = 0,
        /// B2BSTUP
        B2BSTUP: u1,
        padding: u25 = 0,
    }),
    /// offset: 0xc8c
    reserved3212: [4]u8,
    /// Device OUT endpoint transfer size register
    /// offset: 0xc90
    @"DOEPTSIZ[12]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Received data PID/SETUP packet count
        RXDPID_STUPCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0xc94
    reserved3220: [12]u8,
    /// Device OUT endpoint control register
    /// offset: 0xca0
    @"DOEPCTL[13]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        reserved26: u4 = 0,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM
        SODDFRM: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0xca4
    reserved3236: [4]u8,
    /// Device OUT endpoint interrupt register
    /// offset: 0xca8
    @"DOEPINT[13]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// STUP
        STUP: u1,
        /// OTEPDIS
        OTEPDIS: u1,
        reserved6: u1 = 0,
        /// B2BSTUP
        B2BSTUP: u1,
        padding: u25 = 0,
    }),
    /// offset: 0xcac
    reserved3244: [4]u8,
    /// Device OUT endpoint transfer size register
    /// offset: 0xcb0
    @"DOEPTSIZ[13]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Received data PID/SETUP packet count
        RXDPID_STUPCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0xcb4
    reserved3252: [12]u8,
    /// Device OUT endpoint control register
    /// offset: 0xcc0
    @"DOEPCTL[14]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        reserved26: u4 = 0,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM
        SODDFRM: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0xcc4
    reserved3268: [4]u8,
    /// Device OUT endpoint interrupt register
    /// offset: 0xcc8
    @"DOEPINT[14]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// STUP
        STUP: u1,
        /// OTEPDIS
        OTEPDIS: u1,
        reserved6: u1 = 0,
        /// B2BSTUP
        B2BSTUP: u1,
        padding: u25 = 0,
    }),
    /// offset: 0xccc
    reserved3276: [4]u8,
    /// Device OUT endpoint transfer size register
    /// offset: 0xcd0
    @"DOEPTSIZ[14]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Received data PID/SETUP packet count
        RXDPID_STUPCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0xcd4
    reserved3284: [12]u8,
    /// Device OUT endpoint control register
    /// offset: 0xce0
    @"DOEPCTL[15]": mmio.Mmio(packed struct(u32) {
        /// MPSIZ
        MPSIZ: u11,
        reserved15: u4 = 0,
        /// USBAEP
        USBAEP: u1,
        /// EONUM/DPID
        EONUM_DPID: u1,
        /// NAKSTS
        NAKSTS: u1,
        /// EPTYP
        EPTYP: EPTYP,
        /// SNPM
        SNPM: u1,
        /// STALL
        STALL: u1,
        reserved26: u4 = 0,
        /// CNAK
        CNAK: u1,
        /// SNAK
        SNAK: u1,
        /// SD0PID/SEVNFRM
        SD0PID_SEVNFRM: u1,
        /// SODDFRM
        SODDFRM: u1,
        /// EPDIS
        EPDIS: u1,
        /// EPENA
        EPENA: u1,
    }),
    /// offset: 0xce4
    reserved3300: [4]u8,
    /// Device OUT endpoint interrupt register
    /// offset: 0xce8
    @"DOEPINT[15]": mmio.Mmio(packed struct(u32) {
        /// XFRC
        XFRC: u1,
        /// EPDISD
        EPDISD: u1,
        reserved3: u1 = 0,
        /// STUP
        STUP: u1,
        /// OTEPDIS
        OTEPDIS: u1,
        reserved6: u1 = 0,
        /// B2BSTUP
        B2BSTUP: u1,
        padding: u25 = 0,
    }),
    /// offset: 0xcec
    reserved3308: [4]u8,
    /// Device OUT endpoint transfer size register
    /// offset: 0xcf0
    @"DOEPTSIZ[15]": mmio.Mmio(packed struct(u32) {
        /// Transfer size
        XFRSIZ: u19,
        /// Packet count
        PKTCNT: u10,
        /// Received data PID/SETUP packet count
        RXDPID_STUPCNT: u2,
        padding: u1 = 0,
    }),
    /// offset: 0xcf4
    reserved3316: [268]u8,
    /// Power and clock gating control register
    /// offset: 0xe00
    PCGCCTL: mmio.Mmio(packed struct(u32) {
        /// Stop PHY clock
        STPPCLK: u1,
        /// Gate HCLK
        GATEHCLK: u1,
        reserved4: u2 = 0,
        /// PHY Suspended
        PHYSUSP: u1,
        padding: u27 = 0,
    }),
    /// offset: 0xe04
    reserved3588: [508]u8,
    /// Device endpoint / host channel FIFO register
    /// offset: 0x1000
    @"FIFO[0]": mmio.Mmio(packed struct(u32) {
        /// Data
        DATA: u32,
    }),
    /// offset: 0x1004
    reserved4100: [4092]u8,
    /// Device endpoint / host channel FIFO register
    /// offset: 0x2000
    @"FIFO[1]": mmio.Mmio(packed struct(u32) {
        /// Data
        DATA: u32,
    }),
    /// offset: 0x2004
    reserved8196: [4092]u8,
    /// Device endpoint / host channel FIFO register
    /// offset: 0x3000
    @"FIFO[2]": mmio.Mmio(packed struct(u32) {
        /// Data
        DATA: u32,
    }),
    /// offset: 0x3004
    reserved12292: [4092]u8,
    /// Device endpoint / host channel FIFO register
    /// offset: 0x4000
    @"FIFO[3]": mmio.Mmio(packed struct(u32) {
        /// Data
        DATA: u32,
    }),
    /// offset: 0x4004
    reserved16388: [4092]u8,
    /// Device endpoint / host channel FIFO register
    /// offset: 0x5000
    @"FIFO[4]": mmio.Mmio(packed struct(u32) {
        /// Data
        DATA: u32,
    }),
    /// offset: 0x5004
    reserved20484: [4092]u8,
    /// Device endpoint / host channel FIFO register
    /// offset: 0x6000
    @"FIFO[5]": mmio.Mmio(packed struct(u32) {
        /// Data
        DATA: u32,
    }),
    /// offset: 0x6004
    reserved24580: [4092]u8,
    /// Device endpoint / host channel FIFO register
    /// offset: 0x7000
    @"FIFO[6]": mmio.Mmio(packed struct(u32) {
        /// Data
        DATA: u32,
    }),
    /// offset: 0x7004
    reserved28676: [4092]u8,
    /// Device endpoint / host channel FIFO register
    /// offset: 0x8000
    @"FIFO[7]": mmio.Mmio(packed struct(u32) {
        /// Data
        DATA: u32,
    }),
    /// offset: 0x8004
    reserved32772: [4092]u8,
    /// Device endpoint / host channel FIFO register
    /// offset: 0x9000
    @"FIFO[8]": mmio.Mmio(packed struct(u32) {
        /// Data
        DATA: u32,
    }),
    /// offset: 0x9004
    reserved36868: [4092]u8,
    /// Device endpoint / host channel FIFO register
    /// offset: 0xa000
    @"FIFO[9]": mmio.Mmio(packed struct(u32) {
        /// Data
        DATA: u32,
    }),
    /// offset: 0xa004
    reserved40964: [4092]u8,
    /// Device endpoint / host channel FIFO register
    /// offset: 0xb000
    @"FIFO[10]": mmio.Mmio(packed struct(u32) {
        /// Data
        DATA: u32,
    }),
    /// offset: 0xb004
    reserved45060: [4092]u8,
    /// Device endpoint / host channel FIFO register
    /// offset: 0xc000
    @"FIFO[11]": mmio.Mmio(packed struct(u32) {
        /// Data
        DATA: u32,
    }),
    /// offset: 0xc004
    reserved49156: [4092]u8,
    /// Device endpoint / host channel FIFO register
    /// offset: 0xd000
    @"FIFO[12]": mmio.Mmio(packed struct(u32) {
        /// Data
        DATA: u32,
    }),
    /// offset: 0xd004
    reserved53252: [4092]u8,
    /// Device endpoint / host channel FIFO register
    /// offset: 0xe000
    @"FIFO[13]": mmio.Mmio(packed struct(u32) {
        /// Data
        DATA: u32,
    }),
    /// offset: 0xe004
    reserved57348: [4092]u8,
    /// Device endpoint / host channel FIFO register
    /// offset: 0xf000
    @"FIFO[14]": mmio.Mmio(packed struct(u32) {
        /// Data
        DATA: u32,
    }),
    /// offset: 0xf004
    reserved61444: [4092]u8,
    /// Device endpoint / host channel FIFO register
    /// offset: 0x10000
    @"FIFO[15]": mmio.Mmio(packed struct(u32) {
        /// Data
        DATA: u32,
    }),
};
