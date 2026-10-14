`timescale 1ns/1ps


import MSOS20_pkg::*;

//===========================================
module USB_EP0_ctrl 
(
     input                  PHY_CLKOUT         //clock
    ,input                  RESET              //reset
    //USB Interface     
    ,input                  I_USB_SETUP        
    ,input  [3:0]           I_USB_ENDPT_SEL    
    ,input                  I_USB_RXPKTVAL              
    ,input                  I_USB_RXACT        
    ,input                  I_USB_RXVAL        
    ,input  [7:0]           I_USB_RXDAT        
    ,input                  I_USB_TXACT        
    ,input                  I_USB_TXPOP        

    ,input  [7:0]           I_INTERFACE_ALTER  
    ,output [7:0]           O_INTERFACE_ALTER  
    ,input  [7:0]           I_INTERFACE_SEL    
    ,input                  I_INTERFACE_UPDATE 
    //EP0 DATA
    ,output                 endpt0_send_0      
    ,output        [7:0]    endpt0_dat_0     
    ,output reg    [11:0]   usb_txdat_len_o
// CDC Control
// DFU Control  
// UMS Control
    //nothing
);


typedef struct packed {
    logic [15:0] wLength;
    logic [15:0] wIndex;
    logic [15:0] wValue;
    logic [ 7:0] bRequest;
    logic [ 7:0] bmRequestType;
} usb_setup_pkt_t;

typedef enum logic [4:0] {
    CMD_IDLE,
//UAC
    CMD_SET_SAM_FREQ,
    CMD_GET_SAM_FREQ,
    CMD_GET_SAM_FREQ_RANGE, 
    CMD_SET_MUTE,
    CMD_GET_MUTE,
    CMD_SET_VOL,
    CMD_GET_VOL_CUR,
    CMD_GET_VOL_MAX,
    CMD_GET_VOL_MIN,
    CMD_GET_VOL_RES,
    CMD_GET_VOL_RANGE, 
    CMD_GET_CLK_VALID,
    CMD_GET_VAL_ALT_SET,
// UMS
    CMD_UMS_GET_MAX_LUN, //14
// CDC
    CMD_CDC_GET_LINE_CODING,
    CMD_CDC_SET_LINE_CODING,
    // CMD_CDD_SET_CONTROL_LINE_STATE  
// DFU
    CMD_GET_MS_OS20_DES,
    CMD_DFU_DETACH,
    CMD_DFU_DNLOAD,
    CMD_DFU_GETSTATUS, //19
    CMD_DFU_CLRSTATUS
} uac_cmd_e;

// ============================================================================
// UMS, CDC, DFU Local Params
// ============================================================================
localparam ENDPT_UART_CONFIG     = 4'h0;
localparam ENDPT_UMS_CONFIG      = 4'h0;

localparam CDC_INTERFACE_NUM     = 8'h00;

localparam GET_REQ               = 8'hA1;
localparam SET_REQ               = 8'h21;

// UMS
localparam GET_MAX_LUN           = 8'hfe;
// CDC
localparam SET_LINE_CODING       = 8'h20;
localparam GET_LINE_CODING       = 8'h21;

//MSOS20
localparam logic [APP_LEN_OS20_DES*8-1:0] APP_OS20_DES = build_app_os20_des();
//==============================================================
//======USB Signals
wire        setup_active     = I_USB_SETUP;
wire [ 3:0] endpt_sel        = I_USB_ENDPT_SEL;
wire        usb_rxact        = I_USB_RXACT;
wire        usb_rxval        = I_USB_RXVAL;
wire [ 7:0] usb_rxdat        = I_USB_RXDAT;
wire        usb_txact        = I_USB_TXACT;
wire        usb_txpop        = I_USB_TXPOP;


reg  [7:0]  interface0_alter , interface1_alter , interface2_alter ;
reg         audio_rx_reset   , audio_tx_reset   ;
//==============================================================
//======USB Setup
reg     [ 7:0]  stage;
reg     [15:0]  sub_stage;  // 8bit仅256
reg     [ 8:0]  sub2_stage; // For DFU 512B payload
logic           endpt0_send;
logic   [ 7:0]  endpt0_dat;
usb_setup_pkt_t setup_pkt;
uac_cmd_e       active_cmd;
logic [47:0]    route_word;
// 拼接顺序：[RequestType 8] + [Request 8]  + [wValue 16] + [wIndex 16]
assign route_word = {setup_pkt.bmRequestType, setup_pkt.bRequest, setup_pkt.wValue , setup_pkt.wIndex};

//==============================================================
//====== CDC Parameters
reg [31:0]  s_dte1_rate;
reg [7:0]   s_char1_format;
reg [7:0]   s_parity1_type;
reg [7:0]   s_data1_bits;
//==============================================================

//-------------------------------------------------------------
//Comment:USB Control Endpoint0
//-------------------------------------------------------------
always_ff @(posedge PHY_CLKOUT or posedge RESET) begin
    if (RESET) begin
        stage           <= 8'd0;
        sub_stage       <= 8'd0;
        sub2_stage      <= 8'd0;
        active_cmd      <= CMD_IDLE;
        setup_pkt       <= '0;
        endpt0_send     <= 1'b0;
        usb_txdat_len_o <= 12'd0;
//CDC
        s_dte1_rate     <= 32'd115200;
        s_char1_format  <= 8'd0;
        s_parity1_type  <= 8'd0;
        s_data1_bits    <= 8'd8;
//DFU
    end 
    else begin
        // ============================================
        // 阶段 1: Setup 包解析 
        // ============================================
        if (setup_active) begin
            if (usb_rxval) begin
                case (stage)
                    8'd0: begin setup_pkt.bmRequestType <= usb_rxdat; stage <= stage + 8'd1; active_cmd <= CMD_IDLE; end
                    8'd1: begin setup_pkt.bRequest      <= usb_rxdat; stage <= stage + 8'd1; end
                    8'd2: begin setup_pkt.wValue[7:0]   <= usb_rxdat; stage <= stage + 8'd1; end
                    8'd3: begin setup_pkt.wValue[15:8]  <= usb_rxdat; stage <= stage + 8'd1; end
                    8'd4: begin setup_pkt.wIndex[7:0]   <= usb_rxdat; stage <= stage + 8'd1; end
                    8'd5: begin setup_pkt.wIndex[15:8]  <= usb_rxdat; stage <= stage + 8'd1; end
                    8'd6: begin setup_pkt.wLength[7:0]  <= usb_rxdat; stage <= stage + 8'd1; end
                    8'd7: begin 
                        setup_pkt.wLength[15:8] <= usb_rxdat; 
                        stage                   <= stage + 1; 
                        sub_stage               <= 8'd0; 
                        sub2_stage              <= 8'd0; 
                        endpt0_send             <= 1'b0;

                        casez (route_word)
                    // ----------------------------------------------------------------
                    // CDC 请求
                    // ----------------------------------------------------------------
                            {GET_REQ     ,GET_LINE_CODING,  16'b?                    ,   {8'h00, CDC_INTERFACE_NUM} }    : active_cmd <= CMD_CDC_GET_LINE_CODING; // usb_txdat_len_o <= 12'd7;
                            {SET_REQ     ,SET_LINE_CODING,  16'b?                    ,   {8'h00, CDC_INTERFACE_NUM} }    : active_cmd <= CMD_CDC_SET_LINE_CODING;
                    // ----------------------------------------------------------------
                    // MSOS 请求 (接口号使用 8'b? 通配，或指定 {8'h00, INTERFACE_NUM})
                    // ----------------------------------------------------------------
                            {GET_VENDOR  , VENDOR_CODE   , 16'b?    , {8'h00, GET_DESCRIPTOR_SET}   }               : active_cmd <= CMD_GET_MS_OS20_DES;
                            default: active_cmd <= CMD_IDLE;
                        endcase
                    end
                endcase
            end 
        end
        // ============================================
        // 阶段 2: 数据传输阶段 (Data Phase)
        // ============================================
        else if (active_cmd != CMD_IDLE) begin
//================================================== 2.1 主机读取数据 (IN 请求, GET_xxx) ============================================================//
            if (setup_pkt.bmRequestType[7] == 1'b1) begin
                if (usb_txact && (endpt_sel == 4'd0)) begin
                    if (usb_txpop) begin
                        if (sub_stage + 1'b1 >= setup_pkt.wLength) begin
                            sub_stage   <= 8'd0;
                            active_cmd  <= CMD_IDLE;
                            endpt0_send <= 1'b0;
                        end 
                        else begin
                            sub_stage  <= sub_stage + 1'b1;
                            if (((sub_stage + 1'b1) & 8'h3F) == 8'd0) begin
                                endpt0_send <= 1'b0;
                            end
                        end
                    end
                    else begin
                        if (active_cmd != CMD_IDLE) begin
                            endpt0_send <= 1'b1;
                        end
                    end
                end
                else begin
                    endpt0_send     <= 1'b0;
                end
            end
//================================================== 2.2 主机写入数据 (OUT 请求, SET_xxx) ============================================================//
            else begin
                if (usb_rxact && usb_rxval && (endpt_sel == 4'd0)) begin
                    case (active_cmd)
            //=========CDC==========
                        CMD_CDC_SET_LINE_CODING: begin
                            case (sub_stage)
                                8'd0: s_dte1_rate[7:0]   <= usb_rxdat;
                                8'd1: s_dte1_rate[15:8]  <= usb_rxdat;
                                8'd2: s_dte1_rate[23:16] <= usb_rxdat;
                                8'd3: s_dte1_rate[31:24] <= usb_rxdat;
                                8'd4: s_char1_format     <= usb_rxdat;
                                8'd5: s_parity1_type     <= usb_rxdat;
                                8'd6: begin
                                    s_data1_bits <= usb_rxdat;
                                    active_cmd   <= CMD_IDLE;
                                    sub_stage    <= 8'd0;
                                end
                                default: ;
                            endcase
                            if (active_cmd != CMD_IDLE) sub_stage <= sub_stage + 8'd1;
                        end
            //=========DFU=========

                        default: begin 
                            active_cmd <= CMD_IDLE;
                            sub_stage  <= 8'd0;
                        end
                    endcase
                end
            end
        end

        // ============================================
        // 阶段 3:空闲状态保护 && DFU 预处理部分
        // ============================================
        else begin
            stage     <= 8'd0;
            sub_stage <= 8'd0;
        end

    end
end

// ========================================  端点0的数据输出（GET_xxx） =======================================
always_comb begin
    endpt0_dat = 8'h00;
    if ((active_cmd != CMD_IDLE) && (setup_pkt.bmRequestType[7] == 1'b1)) begin
        case (active_cmd)
            CMD_GET_MS_OS20_DES: begin
                    endpt0_dat = os20_des_byte(sub_stage) ; 
            end
//====  CDC Output
            CMD_CDC_GET_LINE_CODING: begin
                case (sub_stage)
                    8'd0: endpt0_dat = s_dte1_rate[7:0];
                    8'd1: endpt0_dat = s_dte1_rate[15:8];
                    8'd2: endpt0_dat = s_dte1_rate[23:16];
                    8'd3: endpt0_dat = s_dte1_rate[31:24];
                    8'd4: endpt0_dat = s_char1_format;
                    8'd5: endpt0_dat = s_parity1_type;
                    8'd6: endpt0_dat = s_data1_bits;
                    default: endpt0_dat = 8'd0;
                endcase
            end

            default: endpt0_dat = 8'h00;
        endcase
    end
end

//==============================================================
//======Interface Setting ( UAC )
assign O_INTERFACE_ALTER = (I_INTERFACE_SEL == 0) ? interface0_alter :
                           (I_INTERFACE_SEL == 1) ? interface1_alter :
                           (I_INTERFACE_SEL == 2) ? interface2_alter : 8'd0;
always@(posedge PHY_CLKOUT, posedge RESET) begin
    if (RESET) begin
        interface0_alter <= 'd0;
        interface1_alter <= 'd0;
        interface2_alter <= 'd0;
    end
    else begin
        if (I_INTERFACE_UPDATE) begin
            if (I_INTERFACE_SEL == 0) begin
                interface0_alter <= I_INTERFACE_ALTER;
            end
            else if (I_INTERFACE_SEL == 1) begin
                interface1_alter <= I_INTERFACE_ALTER;
            end
            else if (I_INTERFACE_SEL == 2) begin
                interface2_alter <= I_INTERFACE_ALTER;
            end
        end
    end
end
//==========================================================
//-------------------------------------------------------------
//Comment:In/Out Interface
//-------------------------------------------------------------
assign endpt0_send_0         = endpt0_send;
assign endpt0_dat_0          = endpt0_dat ; 


endmodule
//===========================================

