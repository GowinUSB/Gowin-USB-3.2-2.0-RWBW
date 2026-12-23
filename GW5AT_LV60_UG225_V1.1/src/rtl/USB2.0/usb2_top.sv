`timescale 1ns/1ps

module Top_usb2(

     input      PHY_CLKOUT
    ,input      fclk_960M

    ,input      pll_locked
    ,input      usb2_reset_n

    ,input      usb_dxp_i     
    ,input      usb_dxn_i     
    ,output     usb_dxp_o     
    ,output     usb_dxn_o     
    ,input      usb_rxdp_i    
    ,input      usb_rxdn_i    
    ,output     usb_pullup_en_o
    ,inout      usb_term_dp_io 
    ,inout      usb_term_dn_io

    ,output     LED                 //  Once RESET is successful, LED will remain lit.
);
wire [1:0]  PHY_XCVRSELECT      ;
wire        PHY_TERMSELECT      ;
wire [1:0]  PHY_OPMODE          ;
wire [1:0]  PHY_LINESTATE       ;
wire        PHY_TXVALID         ;
wire        PHY_TXREADY         ;
wire        PHY_RXVALID         ;
wire        PHY_RXACTIVE        ;
wire        PHY_RXERROR         ;
wire [7:0]  PHY_DATAIN          ;
wire [7:0]  PHY_DATAOUT         ;
wire        PHY_CLKOUT          ;
wire [15:0] DESCROM_RADDR       ;
wire [ 7:0] DESC_INDEX          ;
wire [ 7:0] DESC_TYPE           ;
wire [ 7:0] DESCROM_RDAT        ;
wire [15:0] DESC_DEV_ADDR       ;
wire [15:0] DESC_DEV_LEN        ;
wire [15:0] DESC_QUAL_ADDR      ;
wire [15:0] DESC_QUAL_LEN       ;
wire [15:0] DESC_FSCFG_ADDR     ;
wire [15:0] DESC_FSCFG_LEN      ;
wire [15:0] DESC_HSCFG_ADDR     ;
wire [15:0] DESC_HSCFG_LEN      ;
wire [15:0] DESC_OSCFG_ADDR     ;
wire [15:0] DESC_HIDRPT_ADDR    ;
wire [15:0] DESC_HIDRPT_LEN     ;
wire [15:0] DESC_BOS_ADDR       ;
wire [15:0] DESC_BOS_LEN        ;
wire [15:0] DESC_STRLANG_ADDR   ;
wire [15:0] DESC_STRVENDOR_ADDR ;
wire [15:0] DESC_STRVENDOR_LEN  ;
wire [15:0] DESC_STRPRODUCT_ADDR;
wire [15:0] DESC_STRPRODUCT_LEN ;
wire [15:0] DESC_STRSERIAL_ADDR ;
wire [15:0] DESC_STRSERIAL_LEN  ;
wire        DESCROM_HAVE_STRINGS;

wire        RESET;                  //Global Reset

wire [7:0]  usb_txdat;
wire [11:0] usb_txdat_len;
wire        usb_txcork;
wire        usb_txpop;
wire        usb_txact;
wire [7:0]  usb_rxdat;
wire        usb_rxval;
wire        usb_rxpktval;
wire        usb_rxact;
wire        usb_rxrdy;
wire [3:0]  usb_endpt_sel;

wire        setup_active;
wire        endpt0_send;
wire [7:0]  endpt0_dat;
wire        pll_locked;
reg  [31:0] reset_cnt;


wire [7:0]  interface_alter_r;
wire [7:0]  interface_alter;
wire [7:0]  interface_sel;
wire        interface_update;
      
wire        fclk_960M;         

wire        usb_busreset;      // 设备控制器 usbrst_o
wire        usb_highspeed;     // 设备控制器 highspeed_o
wire        usb_suspend;       // 设备控制器 suspend_o
wire        usb_online;        // 设备控制器 online_o
wire        usb_txval;         // = endpt0_send
wire        usb_txpktfin;      // 设备控制器 txpktfin_o
wire        usb_sof;           // 设备控制器 sof_o
wire        PHY_RESET;         // 设备控制器 utmi_reset_o -> SoftPHY rst_i


//========================================================================================================================================================================================================================================================================
// Overall Structure Description
//1) PLL  
//      Gowin_PLL_usb                   Generate 60MHz operating clock + 480MHz sampling clock
//2) USB IP
//      USB_Device_Controller_Top       USB_DEVICE_CTR IP 
//      USB2_0_SoftPHY_Top              USB Softphy IP
//3) USB EP0 config
//      usb_desc                        Device Descriptor (UAC2.0 HS)
//      USB_EP0_ctrl                    EP0 Specific Class Requirements and Some Parameter Processing (sample/mute/bits)
//                                      (Includes DFU Data Processing)
//4) USB ep top
//      usb_ep_top                      EP1~15 Data Processing
//===================================================================================================================================================================================
// 1) PLL   
//    Generate the clocks needed for subsequent operations, where the 60MHz and 960MHz USB portions must be retained.
//====================================================================================================================================================================================
// Gowin_PLL pll(
//     .lock   (pll_locked), //output lock
//     .clkout0(PHY_CLKOUT), //output clkout0
//     .clkout1(fclk_960M ), //output clkout1
//     .clkin  (CLK_IN    ), //input clkin
//     .mdclk  (CLK_IN    ) //input clkin
// );

assign RESET = (~pll_locked)||(reset_cnt <= 32'd60000)|| (~usb2_reset_n) ;
always@(posedge PHY_CLKOUT, negedge pll_locked) begin
    if (!pll_locked) begin
        reset_cnt <= 32'd0;
    end
    else begin
        if (reset_cnt <= 32'd60000) begin
            reset_cnt <= reset_cnt + 1'd1;
        end
    end
end
assign LED = !RESET;
//=================================================END 1)==============================================================================================================================




//===================================================================================================================================================================================
// 2) USB Device Controller IP  
//   Inherent USB port IP module 
//====================================================================================================================================================================================
USB_Device_Controller_Top u_usb_device_controller_top (
     .clk_i                 (PHY_CLKOUT          )
    ,.reset_i               (RESET               )
    ,.usbrst_o              (usb_busreset        )
    ,.highspeed_o           (usb_highspeed       )
    ,.suspend_o             (usb_suspend         )
    ,.online_o              (usb_online          )
    ,.txdat_i               (usb_txdat           )
    ,.txval_i               (usb_txval           )
    ,.txdat_len_i           (usb_txdat_len       )
    ,.txcork_i              (usb_txcork          )
    ,.txiso_pid_i           (4'b0011             )
    ,.txpop_o               (usb_txpop           )
    ,.txact_o               (usb_txact           )
    ,.txpktfin_o            (usb_txpktfin        )
    ,.rxdat_o               (usb_rxdat           )
    ,.rxval_o               (usb_rxval           )
    ,.rxact_o               (usb_rxact           )
    ,.rxrdy_i               (usb_rxrdy           )
    ,.rxpktval_o            (usb_rxpktval        )
    ,.setup_o               (setup_active        )
    ,.endpt_o               (usb_endpt_sel       )
    ,.sof_o                 (usb_sof             )
    ,.inf_alter_i           (interface_alter_r   )
    ,.inf_alter_o           (interface_alter     )
    ,.inf_sel_o             (interface_sel       )
    ,.inf_set_o             (interface_update    )
    ,.descrom_rdata_i       (DESCROM_RDAT        )
    ,.descrom_raddr_o       (DESCROM_RADDR       )
    ,.desc_index_o          (DESC_INDEX          )
    ,.desc_type_o           (DESC_TYPE           )
    ,.desc_dev_addr_i       (DESC_DEV_ADDR       )
    ,.desc_dev_len_i        (DESC_DEV_LEN        )
    ,.desc_qual_addr_i      (DESC_QUAL_ADDR      )
    ,.desc_qual_len_i       (DESC_QUAL_LEN       )
    ,.desc_fscfg_addr_i     (DESC_FSCFG_ADDR     )
    ,.desc_fscfg_len_i      (DESC_FSCFG_LEN      )
    ,.desc_hscfg_addr_i     (DESC_HSCFG_ADDR     )
    ,.desc_hscfg_len_i      (DESC_HSCFG_LEN      )
    ,.desc_oscfg_addr_i     (DESC_OSCFG_ADDR     )
    ,.desc_hidrpt_addr_i    (DESC_HIDRPT_ADDR    )//DESC_HIDRPT_ADDR
    ,.desc_hidrpt_len_i     (DESC_HIDRPT_LEN     )//DESC_HIDRPT_LEN
    ,.desc_bos_addr_i       (DESC_BOS_ADDR       )//DESC_BOS_ADDR
    ,.desc_bos_len_i        (DESC_BOS_LEN        )//DESC_BOS_LEN
    ,.desc_strlang_addr_i   (DESC_STRLANG_ADDR   )
    ,.desc_strvendor_addr_i (DESC_STRVENDOR_ADDR )
    ,.desc_strvendor_len_i  (DESC_STRVENDOR_LEN  )
    ,.desc_strproduct_addr_i(DESC_STRPRODUCT_ADDR)
    ,.desc_strproduct_len_i (DESC_STRPRODUCT_LEN )
    ,.desc_strserial_addr_i (DESC_STRSERIAL_ADDR )
    ,.desc_strserial_len_i  (DESC_STRSERIAL_LEN  )
    ,.desc_have_strings_i   (DESCROM_HAVE_STRINGS)
    
    ,.utmi_dataout_o        (PHY_DATAOUT       )
    ,.utmi_txvalid_o        (PHY_TXVALID       )
    ,.utmi_txready_i        (PHY_TXREADY       )
    ,.utmi_datain_i         (PHY_DATAIN        )
    ,.utmi_rxactive_i       (PHY_RXACTIVE      )
    ,.utmi_rxvalid_i        (PHY_RXVALID       )
    ,.utmi_rxerror_i        (PHY_RXERROR       )
    ,.utmi_linestate_i      (PHY_LINESTATE     )
    ,.utmi_opmode_o         (PHY_OPMODE        )
    ,.utmi_xcvrselect_o     (PHY_XCVRSELECT    )
    ,.utmi_termselect_o     (PHY_TERMSELECT    )
    ,.utmi_reset_o          (PHY_RESET         )
);
//==============================================================
//======USB SoftPHY
USB2_0_SoftPHY_Top u_USB_SoftPHY_Top
(
     .clk_i            (PHY_CLKOUT     )
    ,.rst_i            (PHY_RESET      )
    ,.fclk_i           (fclk_960M      )
    ,.pll_locked_i     (pll_locked     )
    ,.utmi_data_out_i  (PHY_DATAOUT    )
    ,.utmi_txvalid_i   (PHY_TXVALID    )

    ,.utmi_op_mode_i   (PHY_OPMODE     )
    ,.utmi_xcvrselect_i(PHY_XCVRSELECT )
    ,.utmi_termselect_i(PHY_TERMSELECT )

    ,.utmi_data_in_o   (PHY_DATAIN     )
    ,.utmi_txready_o   (PHY_TXREADY    )
    ,.utmi_rxvalid_o   (PHY_RXVALID    )
    ,.utmi_rxactive_o  (PHY_RXACTIVE   )
    ,.utmi_rxerror_o   (PHY_RXERROR    )
    ,.utmi_linestate_o (PHY_LINESTATE  )
    //,.usb_dxp_io       (usb_dxp_io     )
    //,.usb_dxn_io       (usb_dxn_io     )
    ,.usb_dxp_o        (usb_dxp_o      )
    ,.usb_dxn_o        (usb_dxn_o      )
    ,.usb_dxp_i        (usb_dxp_i      )
    ,.usb_dxn_i        (usb_dxn_i      )
    ,.usb_rxdp_i       (usb_rxdp_i     )
    ,.usb_rxdn_i       (usb_rxdn_i     )
    ,.usb_pullup_en_o  (usb_pullup_en_o)
    ,.usb_term_dp_io   (usb_term_dp_io )
    ,.usb_term_dn_io   (usb_term_dn_io )
);
//=================================================END 2)==============================================================================================================================





//===================================================================================================================================================================================
// 3) USB EP0 config 
//      usb_desc                        Device Descriptor (UAC2.0 HS)
//      uac_ctrl                        EP0 Specific Class Requirements and Some Parameter Processing (sample/mute/bits)
//                                      (Includes DFU Data Processing)
//====================================================================================================================================================================================
usb_desc
#(
     .VENDORID    (16'h33AA)
    ,.PRODUCTID   (16'h2001)
    ,.VERSIONBCD  (16'h0100)
)
u_usb_desc (
     .CLK                    (PHY_CLKOUT          )
    ,.RESET                  (RESET               )
    ,.i_descrom_raddr        (DESCROM_RADDR       )
    ,.o_descrom_rdat         (DESCROM_RDAT        )
    ,.i_desc_index_o         (DESC_INDEX          )
    ,.i_desc_type_o          (DESC_TYPE           ) 

    ,.o_desc_dev_addr        (DESC_DEV_ADDR       )
    ,.o_desc_dev_len         (DESC_DEV_LEN        )
    ,.o_desc_qual_addr       (DESC_QUAL_ADDR      )
    ,.o_desc_qual_len        (DESC_QUAL_LEN       )
    ,.o_desc_fscfg_addr      (DESC_FSCFG_ADDR     )
    ,.o_desc_fscfg_len       (DESC_FSCFG_LEN      )
    ,.o_desc_hscfg_addr      (DESC_HSCFG_ADDR     )
    ,.o_desc_hscfg_len       (DESC_HSCFG_LEN      )
    ,.o_desc_oscfg_addr      (DESC_OSCFG_ADDR     )

    ,.o_desc_hidrpt_addr     (DESC_HIDRPT_ADDR    )
    ,.o_desc_hidrpt_len      (DESC_HIDRPT_LEN     )
    ,.o_desc_bos_addr        (DESC_BOS_ADDR       )
    ,.o_desc_bos_len         (DESC_BOS_LEN        )

    ,.o_desc_strlang_addr    (DESC_STRLANG_ADDR   )
    ,.o_desc_strvendor_addr  (DESC_STRVENDOR_ADDR )
    ,.o_desc_strvendor_len   (DESC_STRVENDOR_LEN  )
    ,.o_desc_strproduct_addr (DESC_STRPRODUCT_ADDR)
    ,.o_desc_strproduct_len  (DESC_STRPRODUCT_LEN )
    ,.o_desc_strserial_addr  (DESC_STRSERIAL_ADDR )
    ,.o_desc_strserial_len   (DESC_STRSERIAL_LEN  )
    ,.o_descrom_have_strings (DESCROM_HAVE_STRINGS)
);


//==============================================================
//======EP0 Controller
USB_EP0_ctrl #(
)
USB_EP0_ctrl_inst
( 
     .PHY_CLKOUT            (PHY_CLKOUT         )//clock
    ,.RESET                 (RESET              )//reset

    ,.I_USB_SETUP           (setup_active       )
    ,.I_USB_ENDPT_SEL       (usb_endpt_sel      )
    ,.I_USB_RXPKTVAL        (usb_rxpktval       )
    ,.I_USB_RXACT           (usb_rxact          )
    ,.I_USB_RXVAL           (usb_rxval          )
    ,.I_USB_RXDAT           (usb_rxdat          )
    ,.I_USB_TXACT           (usb_txact          )
    ,.I_USB_TXPOP           (usb_txpop          )

    ,.I_INTERFACE_ALTER     (interface_alter    )
    ,.O_INTERFACE_ALTER     (interface_alter_r  )
    ,.I_INTERFACE_SEL       (interface_sel      )
    ,.I_INTERFACE_UPDATE    (interface_update   )
//==================================================
    ,.endpt0_send_0         (endpt0_send    )   
    ,.endpt0_dat_0          (endpt0_dat     )   
);
//=================================================END 3)==============================================================================================================================


//===================================================================================================================================================================================
// 4) USB EP1-15 process 
// EP1~15 Data Processing
// There are three data processing modes: 1. Pingpong-RAM based(UMS); 2. Unlimited length FIFO read/write(CDC/HID) 3. Length-limited FIFO read/write(UAC)
//====================================================================================================================================================================================
wire            ep_usb_txcork   ;
wire            ep_usb_rxrdy    ;
wire [11:0]     ep_usb_txlen    ;
wire [ 7:0]     ep_usb_txdat    ;
wire            audio_rx_full   ;

logic           ep1_tx_dval;
logic [7:0]     ep1_tx_data;
logic           ep1_rx_dval;
logic [7:0]     ep1_rx_data;
logic           ep2_tx_dval;
logic [7:0]     ep2_tx_data;
logic           ep2_tx_afull;
logic           ep2_rx_dval;
logic [7:0]     ep2_rx_data;



// ---------------------------------------------------------------------------
//  端点接口信号数组

//  等效于 include/interface_usb.sv 里 modport ep 的定义。
// ---------------------------------------------------------------------------
// RAM 接口（UMS 模式）
wire        ep_mem_out_transfer_out_mem_has_data [15:1];
wire [10:0] ep_mem_out_transfer_out_mem_len      [15:1];
wire [7:0]  ep_mem_out_transfer_out_mem_rd_data  [15:1];
wire [9:0]  ep_mem_out_transfer_out_mem_rd_addr  [15:1];
wire        ep_mem_out_transfer_out_mem_clr      [15:1];

wire        ep_mem_in_transfer_in_mem_wr           [15:1];
wire [15:0] ep_mem_in_transfer_in_mem_wr_addr      [15:1];
wire [7:0]  ep_mem_in_transfer_in_mem_wr_data      [15:1];
wire        ep_mem_in_transfer_in_mem_commit       [15:1];
wire [15:0] ep_mem_in_transfer_in_mem_commit_len   [15:1];
wire        ep_mem_in_transfer_in_mem_ready        [15:1];
wire        ep_mem_in_transfer_in_done             [15:1];

// FIFO 接口（CDC / UAC 模式）
wire        ep_fifo_out_i_rx_clk  [15:1];
wire        ep_fifo_out_i_rx_rdy  [15:1];
wire        ep_fifo_out_o_rx_dval [15:1];
wire [7:0]  ep_fifo_out_o_rx_data [15:1];

wire        ep_fifo_in_i_tx_clk   [15:1];
wire [11:0] ep_fifo_in_i_tx_max   [15:1];
wire [11:0] ep_fifo_in_i_tx_nor   [15:1];
wire [11:0] ep_fifo_in_i_tx_min   [15:1];
wire        ep_fifo_in_i_tx_dval  [15:1];
wire [7:0]  ep_fifo_in_i_tx_data  [15:1];
wire        ep_fifo_in_o_tx_full    [15:1];
wire        ep_fifo_in_o_tx_alfull  [15:1];
wire        ep_fifo_in_o_tx_alempty [15:1];

// 每个端点一组独立参数（定义见 usb_ep_top.sv）
// .EP_OUT_MODE ( '{ 1:2 , 2:2, default:0 } )
// 未列出的端点 EP3..EP15 保持模式 0 = DISABLE
usb_ep_top #(
        // 0:DISABLE, 1:UMS(RAM), 2:CDC(FIFO), 3:UAC(Audio)
        //（对应 '{ 1:2 , 2:2, default:0 }）
        .EP1_OUT_MODE_CFG ( 2 ),
        .EP2_OUT_MODE_CFG ( 2 ),
        .EP1_IN_MODE_CFG  ( 2 ),
        .EP2_IN_MODE_CFG  ( 2 ),

        // .EP_UAC_INTF ( '{ default:0 } )；只有模式 3 的端点会用到它，
        .EP1_UAC_INTF_CFG ( 0 ),
        .EP2_UAC_INTF_CFG ( 0 )
    ) u_usb_ep_top (
        .i_clk              (PHY_CLKOUT         ), 
        .i_reset            (usb_busreset       ), 
        .i_usb_endpt        (usb_endpt_sel      ),

        .i_usb_rxact        (usb_rxact          ),
        .i_usb_rxval        (usb_rxval          ),
        .i_usb_rxpktval     (usb_rxpktval       ),
        .i_usb_rxdat        (usb_rxdat          ),
        .o_usb_rxrdy        (ep_usb_rxrdy       ),

        .i_usb_txact        (usb_txact          ),
        .o_usb_txcork       (ep_usb_txcork      ),
        .i_usb_txpop        (usb_txpop          ),
        .i_usb_txpktfin     (usb_txpktfin       ),
        .i_interface_sel    (interface_sel      ),
        .i_interface_alter  (interface_alter_r  ),
        .o_usb_txdat        (ep_usb_txdat       ),
        .o_usb_txlen        (ep_usb_txlen       ),

        //=======================
        //UMS
        .ep_mem_out_transfer_out_mem_has_data (ep_mem_out_transfer_out_mem_has_data),
        .ep_mem_out_transfer_out_mem_len      (ep_mem_out_transfer_out_mem_len     ),
        .ep_mem_out_transfer_out_mem_rd_data  (ep_mem_out_transfer_out_mem_rd_data ),
        .ep_mem_out_transfer_out_mem_rd_addr  (ep_mem_out_transfer_out_mem_rd_addr ),
        .ep_mem_out_transfer_out_mem_clr      (ep_mem_out_transfer_out_mem_clr     ),

        .ep_mem_in_transfer_in_mem_wr          (ep_mem_in_transfer_in_mem_wr         ),
        .ep_mem_in_transfer_in_mem_wr_addr     (ep_mem_in_transfer_in_mem_wr_addr    ),
        .ep_mem_in_transfer_in_mem_wr_data     (ep_mem_in_transfer_in_mem_wr_data    ),
        .ep_mem_in_transfer_in_mem_commit      (ep_mem_in_transfer_in_mem_commit     ),
        .ep_mem_in_transfer_in_mem_commit_len  (ep_mem_in_transfer_in_mem_commit_len ),
        .ep_mem_in_transfer_in_mem_ready       (ep_mem_in_transfer_in_mem_ready      ),
        .ep_mem_in_transfer_in_done            (ep_mem_in_transfer_in_done           ),

        //OTHER
        .ep_fifo_out_i_rx_clk  (ep_fifo_out_i_rx_clk ),
        .ep_fifo_out_i_rx_rdy  (ep_fifo_out_i_rx_rdy ),
        .ep_fifo_out_o_rx_dval (ep_fifo_out_o_rx_dval),
        .ep_fifo_out_o_rx_data (ep_fifo_out_o_rx_data),

        .ep_fifo_in_i_tx_clk     (ep_fifo_in_i_tx_clk    ),
        .ep_fifo_in_i_tx_max     (ep_fifo_in_i_tx_max    ),
        .ep_fifo_in_i_tx_nor     (ep_fifo_in_i_tx_nor    ),
        .ep_fifo_in_i_tx_min     (ep_fifo_in_i_tx_min    ),
        .ep_fifo_in_i_tx_dval    (ep_fifo_in_i_tx_dval   ),
        .ep_fifo_in_i_tx_data    (ep_fifo_in_i_tx_data   ),
        .ep_fifo_in_o_tx_full    (ep_fifo_in_o_tx_full   ),
        .ep_fifo_in_o_tx_alfull  (ep_fifo_in_o_tx_alfull ),
        .ep_fifo_in_o_tx_alempty (ep_fifo_in_o_tx_alempty)
    );

// ---------------------------------------------------------
    // ---------------------------------------------------------
    // EP1: CDC OUT + IN (Bulk TRANS) loopback
    // ---------------------------------------------------------
    //EP1 OUT
    assign ep_fifo_out_i_rx_clk[1]   =   PHY_CLKOUT;
    assign ep_fifo_out_i_rx_rdy[1]   =   1'b1;
    assign ep1_rx_dval              =   ep_fifo_out_o_rx_dval[1]; 
    assign ep1_rx_data              =   ep_fifo_out_o_rx_data[1]; 
    //EP1 IN        
    assign ep_fifo_in_i_tx_clk[1]    =   PHY_CLKOUT;
    assign ep_fifo_in_i_tx_max[1]    =   12'd512;
    assign ep_fifo_in_i_tx_dval[1]   =   ep1_tx_dval;
    assign ep_fifo_in_i_tx_data[1]   =   ep1_tx_data[7:0];

    // ---------------------------------------------------------
    // EP2: CDC OUT + IN (Bulk TRANS) speed test
    // ---------------------------------------------------------
    //EP2 OUT
    assign ep_fifo_out_i_rx_clk[2]   =   PHY_CLKOUT;
    assign ep_fifo_out_i_rx_rdy[2]   =   1'b1;
    assign ep2_rx_dval              =   ep_fifo_out_o_rx_dval[2]; 
    assign ep2_rx_data              =   ep_fifo_out_o_rx_data[2]; 
    //EP2 IN        
    assign ep_fifo_in_i_tx_clk[2]    =   PHY_CLKOUT;
    assign ep_fifo_in_i_tx_max[2]    =   12'd512;
    assign ep_fifo_in_i_tx_dval[2]   =   ep2_tx_dval;
    assign ep_fifo_in_i_tx_data[2]   =   ep2_tx_data[7:0];
    //assign ep_fifo_in_o_tx_alfull[2] =   ep2_tx_afull;
// ---------------------------------------------------------

//=================================================END 4)==============================================================================================================================


always @(posedge PHY_CLKOUT or posedge RESET) begin
    if (RESET) begin
        ep1_tx_dval     <= 0;
        ep1_tx_data     <= 0;
    end 
    else begin
        ep1_tx_dval     <= ep1_rx_dval;
        ep1_tx_data     <= ep1_rx_data;
    end
end

always@(posedge PHY_CLKOUT, posedge RESET) begin
    if (RESET) begin
        ep2_tx_data <= 'd0;
        ep2_tx_dval <= 'd0;
    end
    else begin
        if (ep2_tx_afull) begin
            ep2_tx_data <= ep2_tx_data;
            ep2_tx_dval <= 1'b0;
        end
        else begin
            ep2_tx_data <= ep2_tx_data + 1'b1;
            ep2_tx_dval <= 1'b1;
        end
    end
end

//===================================================================================================================================================================================
//5) CDC data 
//==============================================================


//=================================================END 5)==============================================================================================================================
//==============================================================
//======Tx Cork
// Distribution of USB EP signals
assign usb_txval        =   endpt0_send ;
assign usb_txdat        =   (usb_endpt_sel == 0) ? endpt0_dat : 
                            ep_usb_txdat;

assign usb_rxrdy        =   ep_usb_rxrdy    ;
assign usb_txcork       =   ep_usb_txcork   ;
assign usb_txdat_len    =   (usb_endpt_sel == 4'd0 ) ?  12'h8 :
                            ep_usb_txlen    ;

endmodule
