// =========================================================================
// USB2_desc_RWBW_params.vh
// =========================================================================

parameter VENDORSTR = "Gowinsemi";
parameter VENDORSTR_LEN = 9;
parameter PRODUCTSTR = "Bandwidth Test";
parameter PRODUCTSTR_LEN = 14;
parameter SERIALSTR = "TEST";
parameter SERIALSTR_LEN = 4;

//STRING
parameter STR4           = "WinUSB Bulk";
parameter STR4_LEN       = 11;
parameter STR5           = "HID Interface";
parameter STR5_LEN       = 13;
parameter STR6           = "DFU Runtime";
parameter STR6_LEN       = 11;

localparam logic [15:0] DESC_DEV_ADDR  = 16'd0;
localparam logic [15:0] DESC_DEV_LEN   = 16'd18;

localparam logic [15:0] DESC_QUAL_ADDR = 16'd20;
localparam logic [15:0] DESC_QUAL_LEN  = 16'd10;

localparam logic [15:0] DESC_FSCFG_ADDR = 16'd32;
localparam logic [15:0] DESC_FSCFG_LEN  = 16'd46;

localparam logic [15:0] DESC_HSCFG_ADDR = DESC_FSCFG_ADDR + DESC_FSCFG_LEN;
localparam logic [15:0] DESC_HSCFG_LEN  = 16'd46;

localparam logic [15:0] DESC_OSCFG_ADDR = DESC_HSCFG_ADDR + DESC_HSCFG_LEN;
localparam logic [15:0] DESC_OSCFG_LEN  = 16'd1;

localparam logic [15:0] DESC_HIDRPT_ADDR = DESC_OSCFG_ADDR + DESC_OSCFG_LEN;
localparam logic [15:0] DESC_HIDRPT_LEN  = 16'd27;

localparam logic [15:0] DESC_BOS_ADDR = DESC_HIDRPT_ADDR + DESC_HIDRPT_LEN;
localparam logic [15:0] DESC_BOS_LEN  = 16'd33;

localparam logic [15:0] DESC_STRLANG_ADDR     = DESC_BOS_ADDR + DESC_BOS_LEN;

localparam logic [15:0] DESC_STRVENDOR_ADDR   = DESC_STRLANG_ADDR + 4;
localparam logic [15:0] DESC_STRVENDOR_LEN    = 16'd2 + 2*VENDORSTR_LEN;

localparam logic [15:0] DESC_STRPRODUCT_ADDR  = DESC_STRVENDOR_ADDR + DESC_STRVENDOR_LEN;
localparam logic [15:0] DESC_STRPRODUCT_LEN   = 16'd2 + 2*PRODUCTSTR_LEN;

localparam logic [15:0] DESC_STRSERIAL_ADDR   = DESC_STRPRODUCT_ADDR + DESC_STRPRODUCT_LEN;
localparam logic [15:0] DESC_STRSERIAL_LEN    = 16'd2 + 2*SERIALSTR_LEN;

localparam logic [15:0] DESC_STR4_ADDR        = DESC_STRSERIAL_ADDR + DESC_STRSERIAL_LEN;
localparam logic [15:0] DESC_STR4_LEN         = 16'd2 + 2*STR4_LEN;

localparam logic [15:0] DESC_STR5_ADDR        = DESC_STR4_ADDR + DESC_STR4_LEN;
localparam logic [15:0] DESC_STR5_LEN         = 16'd2 + 2*STR5_LEN;

localparam logic [15:0] DESC_STR6_ADDR        = DESC_STR5_ADDR + DESC_STR5_LEN;
localparam logic [15:0] DESC_STR6_LEN         = 16'd2 + 2*STR6_LEN;

localparam logic [15:0] DESC_DFUMODE_DEV_ADDR = DESC_STR6_ADDR + DESC_STR6_LEN;
localparam logic [15:0] DESC_DFUMODE_DEV_LEN  = 16'd18;

localparam logic [15:0] DESC_DFUMODE_CFG_ADDR = DESC_DFUMODE_DEV_ADDR + DESC_DFUMODE_DEV_LEN;
localparam logic [15:0] DESC_DFUMODE_CFG_LEN  = 16'd27;

localparam logic [15:0] DESC_END_ADDR         = DESC_DFUMODE_CFG_ADDR + DESC_DFUMODE_CFG_LEN;
localparam logic        HAVE_STRINGS          = (VENDORSTR_LEN > 0 || PRODUCTSTR_LEN > 0 || SERIALSTR_LEN > 0);
localparam logic [15:0] ROM_LEN               = (HAVE_STRINGS)? DESC_END_ADDR : DESC_STRLANG_ADDR ;
