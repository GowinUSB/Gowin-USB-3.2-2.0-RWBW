`timescale 1ns/1ps


// `define BRAM_MODE

// ---------------------------------------------------------------------------
// 仿真时描述符 ROM 的加载路径。
//
//  $readmemh 是相对 *仿真器当前工作目录* 解析的，不是相对本文件，所以用裸文件名
//  时整张表会静默保持未初始化（只有一行 warning，很容易漏掉）。ModelSim 的
//  tb.log 里就出现过：
//      Failed to open readmem file "USB2.1_desc_BULK_2OUT2IN.hex"
//      ... usb_descriptor.sv(54)
//
//  综合工具（GowinSynthesis）不会定义 SIM_DESC_HEX，因此综合流程完全不受影响，
//  仍然使用原来的裸文件名；仿真流程可以在编译选项里覆盖它：
//      iverilog  -DSIM_DESC_HEX='"../../../project/src/rtl/usb_des/USB2.1_desc_BULK_2OUT2IN.hex"'
//  或者最简单：把 .hex 拷到仿真运行目录。
// ---------------------------------------------------------------------------
`ifndef SIM_DESC_HEX
    `define SIM_DESC_HEX "USB2_desc_RWBW_desc.hex"
`endif

module usb_desc #(
    parameter logic [15:0] VENDORID       = 16'h33AA,
    parameter logic [15:0] PRODUCTID      = 16'h2001,
    parameter logic [15:0] VERSIONBCD     = 16'h0100
)
(
    input  wire          CLK,
    input  wire          RESET,

    input  wire  [15:0]  i_descrom_raddr,
    output logic [ 7:0]  o_descrom_rdat,
    input  wire  [ 7:0]  i_desc_index_o,
    input  wire  [ 7:0]  i_desc_type_o,
    
    output logic [15:0]  o_desc_dev_addr,
    output logic [15:0]  o_desc_dev_len,
    output logic [15:0]  o_desc_qual_addr,
    output logic [15:0]  o_desc_qual_len,
    output logic [15:0]  o_desc_fscfg_addr,
    output logic [15:0]  o_desc_fscfg_len,
    output logic [15:0]  o_desc_hscfg_addr,
    output logic [15:0]  o_desc_hscfg_len,
    output logic [15:0]  o_desc_oscfg_addr,

    output logic [15:0]  o_desc_hidrpt_addr,
    output logic [15:0]  o_desc_hidrpt_len,
    output logic [15:0]  o_desc_bos_addr,
    output logic [15:0]  o_desc_bos_len,

    output logic [15:0]  o_desc_strlang_addr,
    output logic [15:0]  o_desc_strvendor_addr,
    output logic [15:0]  o_desc_strvendor_len,
    output logic [15:0]  o_desc_strproduct_addr,
    output logic [15:0]  o_desc_strproduct_len,
    output logic [15:0]  o_desc_strserial_addr,
    output logic [15:0]  o_desc_strserial_len,
    output logic         o_descrom_have_strings
);

    // =========================================================================
    // 1. 参数头文件（主要为地址）
    // =========================================================================
    `include "USB2_desc_RWBW_desc_params.vh"

    // =========================================================================
    // 2. 描述符ROM 
    // =========================================================================
    logic [7:0] descrom [0 : ROM_LEN-1];

    initial begin
        $readmemh(`SIM_DESC_HEX, descrom);

        // 自检：$readmemh 失败只给一行 warning，后面整张表都是 X，很难定位。
        // 综合会忽略 $display，所以留着不影响综合。
        // 字节 0 是设备描述符的 bLength（本表为 0x12）。
        if (descrom[0] === 8'hxx)
            $display("*** ERROR: usb_desc: descriptor ROM NOT loaded from %s", `SIM_DESC_HEX);
        else if (descrom[0] !== 8'h12)
            $display("*** WARNING: usb_desc: descriptor ROM byte0=%h (expected 12)", descrom[0]);
    end

    // =========================================================================
    // 3. 数据读取
    // =========================================================================
`ifdef BRAM_MODE
    // BRAM方案。USB_device_ctr IP 需勾选 RAM Mode 模式
    logic [7:0]  rom_data_raw;
    logic [15:0] raddr_reg;

    always_ff @(posedge CLK) begin
        rom_data_raw <= descrom[i_descrom_raddr];
        raddr_reg    <= i_descrom_raddr; // 锁存当前读取地址用于后续拦截逻辑
    end
`else
    // LUT方案。USB_device_ctr IP 不勾选 RAM Mode 模式
    logic [7:0] rom_data_raw;
    // 当地址 i_descrom_raddr 变化时，rom_data_raw 会在 "同一周期" 内立刻变化
    assign rom_data_raw = descrom[i_descrom_raddr];
`endif

    // =========================================================================
    // 4. 地址拦截
    // =========================================================================
    always_comb begin
`ifdef BRAM_MODE
        case (raddr_reg)
`else
        case (i_descrom_raddr)
`endif
            16'd8:   o_descrom_rdat = VENDORID[7:0];     // idVendor L
            16'd9:   o_descrom_rdat = VENDORID[15:8];    // idVendor H
            16'd10:  o_descrom_rdat = PRODUCTID[7:0];    // idProduct L
            16'd11:  o_descrom_rdat = PRODUCTID[15:8];   // idProduct H
            16'd12:  o_descrom_rdat = VERSIONBCD[7:0];   // bcdDevice L
            16'd13:  o_descrom_rdat = VERSIONBCD[15:8];  // bcdDevice H

            default: o_descrom_rdat = rom_data_raw;      //
        endcase
    end

    // =========================================================================
    // 5. IO输出
    // =========================================================================
    assign o_desc_dev_addr        = DESC_DEV_ADDR; 
    assign o_desc_dev_len         = DESC_DEV_LEN;

    assign o_desc_qual_addr       = DESC_QUAL_ADDR;
    assign o_desc_qual_len        = DESC_QUAL_LEN;

    assign o_desc_fscfg_addr      = DESC_FSCFG_ADDR;
    assign o_desc_fscfg_len       = DESC_FSCFG_LEN;

    assign o_desc_hscfg_addr      = DESC_HSCFG_ADDR;
    assign o_desc_hscfg_len       = DESC_HSCFG_LEN;
    assign o_desc_oscfg_addr      = DESC_OSCFG_ADDR;

    assign o_desc_hidrpt_addr     = DESC_HIDRPT_ADDR;
    assign o_desc_hidrpt_len      = DESC_HIDRPT_LEN;
    assign o_desc_bos_addr        = DESC_BOS_ADDR;
    assign o_desc_bos_len         = DESC_BOS_LEN;

    assign o_desc_strlang_addr    = DESC_STRLANG_ADDR;
    assign o_desc_strvendor_addr  = DESC_STRVENDOR_ADDR;
    assign o_desc_strvendor_len   = DESC_STRVENDOR_LEN;
    assign o_desc_strproduct_addr = DESC_STRPRODUCT_ADDR;
    assign o_desc_strproduct_len  = DESC_STRPRODUCT_LEN;
    assign o_descrom_have_strings = HAVE_STRINGS;

    // =========================================================================
    // 6. 字符串
    // =========================================================================
    // i_desc_index_o
    always_comb begin
        case (i_desc_index_o)
            8'd3: begin
                o_desc_strserial_addr = DESC_STRSERIAL_ADDR;
                o_desc_strserial_len  = DESC_STRSERIAL_LEN;
            end
            8'd4: begin
                o_desc_strserial_addr = DESC_STR4_ADDR;
                o_desc_strserial_len  = DESC_STR4_LEN;
            end
            8'd5: begin
                o_desc_strserial_addr = DESC_STR5_ADDR;
                o_desc_strserial_len  = DESC_STR5_LEN;
            end
            8'd6: begin
                o_desc_strserial_addr = DESC_STR6_ADDR;
                o_desc_strserial_len  = DESC_STR6_LEN;
            end
            default: begin
                o_desc_strserial_addr = DESC_STR6_ADDR;
                o_desc_strserial_len  = DESC_STR6_LEN;
            end
        endcase
    end

endmodule