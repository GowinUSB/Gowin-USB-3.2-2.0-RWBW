module usb2_3_top(
   // Input ports
     input       CLK_IN
    // ,input       RESET_N
    ,input       usb_dxp_i
    ,input       usb_dxn_i
    ,input       usb_rxdp_i
    ,input       usb_rxdn_i
    // ================= 系统全局信号 =================
    ,input       sys_clk_p          // USB3.0差分时钟+ (K5)
    ,input       sys_clk_n          // USB3.0差分时钟- (J5)
    
    // Output ports
    ,output      LED
    ,output      usb_dxp_o
    ,output      usb_dxn_o
    ,output      usb_pullup_en_o
    ,output      usb_pwr_en_o
    // Inout ports
    ,inout       usb_term_dp_io
    ,inout       usb_term_dn_io

    // ================= USB3.0超速接口 =============
    ,output      clk_200M_P         // 200MHz时钟+ (L9)
    ,output      clk_200M_N         // 200MHz时钟- (K8)
    // ================= USB3.0超速接口 =============
    ,inout       FUSB302B_scl
    ,inout       FUSB302B_sda
	,input       FUSB302B_int_n
);

assign usb_pwr_en_o = 1'b0;


Gowin_PLL pll(
    .lock   (pll_locked ), //output lock
    .clkout0(PHY_CLKOUT ), //output 60M
    .clkout1(fclk_960M  ), //output 960M
    .clkout2(fclk_24M   ), //output 24M
    .clkin  (CLK_IN     ), //input clkin
    .mdclk  (CLK_IN     ) //input clkin
);


reg usb2_rst_sync_1;
reg usb2_rst_sync_2;

always @(posedge PHY_CLKOUT ) begin
    usb2_rst_sync_1 <= fallback_to_usb2;
    usb2_rst_sync_2 <= usb2_rst_sync_1;
end

wire usb2_reset_n = usb2_rst_sync_2;

Top_usb2 usb2_top(
     .PHY_CLKOUT        ( PHY_CLKOUT      )
    ,.fclk_960M         ( fclk_960M       )

    ,.usb2_reset_n      ( usb2_reset_n    )
    ,.pll_locked        ( pll_locked      )

    ,.usb_dxp_i         ( usb_dxp_i       )
    ,.usb_dxn_i         ( usb_dxn_i       )
    ,.usb_dxp_o         ( usb_dxp_o       )
    ,.usb_dxn_o         ( usb_dxn_o       )
    ,.usb_rxdp_i        ( usb_rxdp_i      )
    ,.usb_rxdn_i        ( usb_rxdn_i      )
    ,.usb_pullup_en_o   ( usb_pullup_en_o )
    ,.usb_term_dp_io    ( usb_term_dp_io  )
    ,.usb_term_dn_io    ( usb_term_dn_io  )

    ,.LED               (              )  //  Once RESET is successful, LED will remain lit.
);

wire            pclk/* synthesis syn_keep = 1 */;

Top_usb3 usb3_top
(
     .fclk          (fclk_24M       )
	,.sys_clk_n     (sys_clk_n      )
	,.sys_clk_p     (sys_clk_p      )
	,.clk_200M_P    (clk_200M_P     )
	,.clk_200M_N    (clk_200M_N     )
	,.pclk          (pclk           )
	,.led1		    (LED            )

	,.scl           (FUSB302B_scl   )
	,.sda           (FUSB302B_sda   )
	,.fusb_int_n	(FUSB302B_int_n )
);

logic fallback_to_usb2;






assign fallback_to_usb2 =   usb3_top.USB3_2_Device_Controller_Top_inst.usb3_2_device_controller_inst.
                            fallback_to_usb2;

endmodule