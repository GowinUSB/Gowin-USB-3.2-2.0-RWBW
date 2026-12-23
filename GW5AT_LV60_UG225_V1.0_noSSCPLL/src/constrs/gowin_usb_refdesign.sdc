//Copyright (C)2014-2026 GOWIN Semiconductor Corporation.
//All rights reserved.
//File Title: Timing Constraints file
//Tool Version: V1.9.12.04 (64-bit) 
//Created Time: 2026-10-09 09:28:46
create_clock -name clk60 -period 16.667 -waveform {0 8.334} [get_nets {PHY_CLKOUT}]
create_clock -name clk120 -period 8.333 -waveform {0 4.167} [get_nets {usb2_top/u_USB_SoftPHY_Top/usb2_0_softphy/u_usb_20_phy_utmi/u_usb2_0_softphy/u_usb_phy_hs/sclk}]
create_clock -name CLK_IN -period 41.667 -waveform {0 20.834} [get_nets {CLK_IN}]
create_clock -name pclk -period 6.25 -waveform {0 3.125} [get_nets {usb3_top/pclk}]
create_clock -name serdes_rx_clk -period 6.25 -waveform {0 3.125} [get_nets {usb3_top/SerDes_Top_inst/q0_lane0_fabric_rx_clk}]
create_clock -name sys_clk -period 5 -waveform {0 2.5} [get_nets {usb3_top/sys_clk}]
create_clock -name upar_clk -period 16.667 -waveform {0 8.334} [get_nets {usb3_top/SerDes_Top_inst/upar_arbiter_wrap_SerDes_Top_inst_drp_clk_o[0]}]
create_clock -name clk_24M -period 41.667 -waveform {0 20.834} [get_pins {pll/u_pll/PLLA_inst/CLKOUT2}]
set_clock_groups -asynchronous -group [get_clocks {CLK_IN}] -group [get_clocks {clk60}] -group [get_clocks {clk120}] -group [get_clocks {pclk}] -group [get_clocks {serdes_rx_clk}] -group [get_clocks {sys_clk}] -group [get_clocks {upar_clk}] -group [get_clocks {clk_24M}]
