module gw_gao(
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[5] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[4] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[3] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[2] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[1] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[0] ,
    \usb3_top/cc_orient[1] ,
    \usb3_top/cc_orient[0] ,
    \usb3_top/phy_pipe_rx_start_block ,
    \usb3_top/phy_pipe_rx_valid ,
    \usb3_top/phy_pipe_rx_data_k[3] ,
    \usb3_top/phy_pipe_rx_data_k[2] ,
    \usb3_top/phy_pipe_rx_data_k[1] ,
    \usb3_top/phy_pipe_rx_data_k[0] ,
    \usb3_top/phy_pipe_rx_data[63] ,
    \usb3_top/phy_pipe_rx_data[62] ,
    \usb3_top/phy_pipe_rx_data[61] ,
    \usb3_top/phy_pipe_rx_data[60] ,
    \usb3_top/phy_pipe_rx_data[59] ,
    \usb3_top/phy_pipe_rx_data[58] ,
    \usb3_top/phy_pipe_rx_data[57] ,
    \usb3_top/phy_pipe_rx_data[56] ,
    \usb3_top/phy_pipe_rx_data[55] ,
    \usb3_top/phy_pipe_rx_data[54] ,
    \usb3_top/phy_pipe_rx_data[53] ,
    \usb3_top/phy_pipe_rx_data[52] ,
    \usb3_top/phy_pipe_rx_data[51] ,
    \usb3_top/phy_pipe_rx_data[50] ,
    \usb3_top/phy_pipe_rx_data[49] ,
    \usb3_top/phy_pipe_rx_data[48] ,
    \usb3_top/phy_pipe_rx_data[47] ,
    \usb3_top/phy_pipe_rx_data[46] ,
    \usb3_top/phy_pipe_rx_data[45] ,
    \usb3_top/phy_pipe_rx_data[44] ,
    \usb3_top/phy_pipe_rx_data[43] ,
    \usb3_top/phy_pipe_rx_data[42] ,
    \usb3_top/phy_pipe_rx_data[41] ,
    \usb3_top/phy_pipe_rx_data[40] ,
    \usb3_top/phy_pipe_rx_data[39] ,
    \usb3_top/phy_pipe_rx_data[38] ,
    \usb3_top/phy_pipe_rx_data[37] ,
    \usb3_top/phy_pipe_rx_data[36] ,
    \usb3_top/phy_pipe_rx_data[35] ,
    \usb3_top/phy_pipe_rx_data[34] ,
    \usb3_top/phy_pipe_rx_data[33] ,
    \usb3_top/phy_pipe_rx_data[32] ,
    \usb3_top/phy_pipe_rx_data[31] ,
    \usb3_top/phy_pipe_rx_data[30] ,
    \usb3_top/phy_pipe_rx_data[29] ,
    \usb3_top/phy_pipe_rx_data[28] ,
    \usb3_top/phy_pipe_rx_data[27] ,
    \usb3_top/phy_pipe_rx_data[26] ,
    \usb3_top/phy_pipe_rx_data[25] ,
    \usb3_top/phy_pipe_rx_data[24] ,
    \usb3_top/phy_pipe_rx_data[23] ,
    \usb3_top/phy_pipe_rx_data[22] ,
    \usb3_top/phy_pipe_rx_data[21] ,
    \usb3_top/phy_pipe_rx_data[20] ,
    \usb3_top/phy_pipe_rx_data[19] ,
    \usb3_top/phy_pipe_rx_data[18] ,
    \usb3_top/phy_pipe_rx_data[17] ,
    \usb3_top/phy_pipe_rx_data[16] ,
    \usb3_top/phy_pipe_rx_data[15] ,
    \usb3_top/phy_pipe_rx_data[14] ,
    \usb3_top/phy_pipe_rx_data[13] ,
    \usb3_top/phy_pipe_rx_data[12] ,
    \usb3_top/phy_pipe_rx_data[11] ,
    \usb3_top/phy_pipe_rx_data[10] ,
    \usb3_top/phy_pipe_rx_data[9] ,
    \usb3_top/phy_pipe_rx_data[8] ,
    \usb3_top/phy_pipe_rx_data[7] ,
    \usb3_top/phy_pipe_rx_data[6] ,
    \usb3_top/phy_pipe_rx_data[5] ,
    \usb3_top/phy_pipe_rx_data[4] ,
    \usb3_top/phy_pipe_rx_data[3] ,
    \usb3_top/phy_pipe_rx_data[2] ,
    \usb3_top/phy_pipe_rx_data[1] ,
    \usb3_top/phy_pipe_rx_data[0] ,
    \usb3_top/phy_pipe_rx_sync_head[3] ,
    \usb3_top/phy_pipe_rx_sync_head[2] ,
    \usb3_top/phy_pipe_rx_sync_head[1] ,
    \usb3_top/phy_pipe_rx_sync_head[0] ,
    \usb3_top/phy_pipe_tx_start_block ,
    \usb3_top/phy_pipe_tx_valid ,
    \usb3_top/phy_pipe_tx_data_k[3] ,
    \usb3_top/phy_pipe_tx_data_k[2] ,
    \usb3_top/phy_pipe_tx_data_k[1] ,
    \usb3_top/phy_pipe_tx_data_k[0] ,
    \usb3_top/phy_pipe_tx_data[63] ,
    \usb3_top/phy_pipe_tx_data[62] ,
    \usb3_top/phy_pipe_tx_data[61] ,
    \usb3_top/phy_pipe_tx_data[60] ,
    \usb3_top/phy_pipe_tx_data[59] ,
    \usb3_top/phy_pipe_tx_data[58] ,
    \usb3_top/phy_pipe_tx_data[57] ,
    \usb3_top/phy_pipe_tx_data[56] ,
    \usb3_top/phy_pipe_tx_data[55] ,
    \usb3_top/phy_pipe_tx_data[54] ,
    \usb3_top/phy_pipe_tx_data[53] ,
    \usb3_top/phy_pipe_tx_data[52] ,
    \usb3_top/phy_pipe_tx_data[51] ,
    \usb3_top/phy_pipe_tx_data[50] ,
    \usb3_top/phy_pipe_tx_data[49] ,
    \usb3_top/phy_pipe_tx_data[48] ,
    \usb3_top/phy_pipe_tx_data[47] ,
    \usb3_top/phy_pipe_tx_data[46] ,
    \usb3_top/phy_pipe_tx_data[45] ,
    \usb3_top/phy_pipe_tx_data[44] ,
    \usb3_top/phy_pipe_tx_data[43] ,
    \usb3_top/phy_pipe_tx_data[42] ,
    \usb3_top/phy_pipe_tx_data[41] ,
    \usb3_top/phy_pipe_tx_data[40] ,
    \usb3_top/phy_pipe_tx_data[39] ,
    \usb3_top/phy_pipe_tx_data[38] ,
    \usb3_top/phy_pipe_tx_data[37] ,
    \usb3_top/phy_pipe_tx_data[36] ,
    \usb3_top/phy_pipe_tx_data[35] ,
    \usb3_top/phy_pipe_tx_data[34] ,
    \usb3_top/phy_pipe_tx_data[33] ,
    \usb3_top/phy_pipe_tx_data[32] ,
    \usb3_top/phy_pipe_tx_data[31] ,
    \usb3_top/phy_pipe_tx_data[30] ,
    \usb3_top/phy_pipe_tx_data[29] ,
    \usb3_top/phy_pipe_tx_data[28] ,
    \usb3_top/phy_pipe_tx_data[27] ,
    \usb3_top/phy_pipe_tx_data[26] ,
    \usb3_top/phy_pipe_tx_data[25] ,
    \usb3_top/phy_pipe_tx_data[24] ,
    \usb3_top/phy_pipe_tx_data[23] ,
    \usb3_top/phy_pipe_tx_data[22] ,
    \usb3_top/phy_pipe_tx_data[21] ,
    \usb3_top/phy_pipe_tx_data[20] ,
    \usb3_top/phy_pipe_tx_data[19] ,
    \usb3_top/phy_pipe_tx_data[18] ,
    \usb3_top/phy_pipe_tx_data[17] ,
    \usb3_top/phy_pipe_tx_data[16] ,
    \usb3_top/phy_pipe_tx_data[15] ,
    \usb3_top/phy_pipe_tx_data[14] ,
    \usb3_top/phy_pipe_tx_data[13] ,
    \usb3_top/phy_pipe_tx_data[12] ,
    \usb3_top/phy_pipe_tx_data[11] ,
    \usb3_top/phy_pipe_tx_data[10] ,
    \usb3_top/phy_pipe_tx_data[9] ,
    \usb3_top/phy_pipe_tx_data[8] ,
    \usb3_top/phy_pipe_tx_data[7] ,
    \usb3_top/phy_pipe_tx_data[6] ,
    \usb3_top/phy_pipe_tx_data[5] ,
    \usb3_top/phy_pipe_tx_data[4] ,
    \usb3_top/phy_pipe_tx_data[3] ,
    \usb3_top/phy_pipe_tx_data[2] ,
    \usb3_top/phy_pipe_tx_data[1] ,
    \usb3_top/phy_pipe_tx_data[0] ,
    \usb3_top/phy_pipe_tx_sync_head[3] ,
    \usb3_top/phy_pipe_tx_sync_head[2] ,
    \usb3_top/phy_pipe_tx_sync_head[1] ,
    \usb3_top/phy_pipe_tx_sync_head[0] ,
    \usb3_top/phy_rx_status[2] ,
    \usb3_top/phy_rx_status[1] ,
    \usb3_top/phy_rx_status[0] ,
    \usb3_top/phy_power_down[1] ,
    \usb3_top/phy_power_down[0] ,
    \usb3_top/phy_tx_deemph[11] ,
    \usb3_top/phy_tx_deemph[10] ,
    \usb3_top/phy_tx_deemph[9] ,
    \usb3_top/phy_tx_deemph[8] ,
    \usb3_top/phy_tx_deemph[7] ,
    \usb3_top/phy_tx_deemph[6] ,
    \usb3_top/phy_tx_deemph[5] ,
    \usb3_top/phy_tx_deemph[4] ,
    \usb3_top/phy_tx_deemph[3] ,
    \usb3_top/phy_tx_deemph[2] ,
    \usb3_top/phy_tx_deemph[1] ,
    \usb3_top/phy_tx_deemph[0] ,
    \usb3_top/phy_tx_margin[2] ,
    \usb3_top/phy_tx_margin[1] ,
    \usb3_top/phy_tx_margin[0] ,
    \usb3_top/phy_tx_fifo_wr_num[4] ,
    \usb3_top/phy_tx_fifo_wr_num[3] ,
    \usb3_top/phy_tx_fifo_wr_num[2] ,
    \usb3_top/phy_tx_fifo_wr_num[1] ,
    \usb3_top/phy_tx_fifo_wr_num[0] ,
    \usb3_top/CCSelect ,
    \usb3_top/phy_tx_detrx_lpbk ,
    \usb3_top/phy_tx_elecidle ,
    \usb3_top/phy_rx_elecidle ,
    \usb3_top/phy_phy_status ,
    \usb3_top/phy_pwrpresent ,
    \usb3_top/phy_tx_swing ,
    \usb3_top/phy_rate ,
    \usb3_top/attached ,
    \usb3_top/SerDes_Top_inst/USB3_2_PHY_Top_inst/serdes_astat_i_phy0[5] ,
    \usb3_top/SerDes_Top_inst/USB3_2_PHY_Top_inst/serdes_astat_i_phy1[5] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_active ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[63] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[62] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[61] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[60] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[59] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[58] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[57] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[56] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[55] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[54] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[53] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[52] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[51] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[50] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[49] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[48] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[47] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[46] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[45] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[44] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[43] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[42] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[41] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[40] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[39] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[38] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[37] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[36] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[35] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[34] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[33] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[32] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[31] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[30] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[29] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[28] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[27] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[26] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[25] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[24] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[23] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[22] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[21] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[20] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[19] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[18] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[17] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[16] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[15] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[14] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[13] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[12] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[11] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[10] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[9] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[8] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[7] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[6] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[5] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[4] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[3] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[2] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[1] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[0] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_datak[3] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_datak[2] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_datak[1] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_datak[0] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_active ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[63] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[62] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[61] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[60] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[59] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[58] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[57] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[56] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[55] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[54] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[53] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[52] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[51] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[50] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[49] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[48] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[47] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[46] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[45] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[44] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[43] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[42] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[41] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[40] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[39] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[38] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[37] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[36] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[35] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[34] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[33] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[32] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[31] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[30] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[29] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[28] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[27] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[26] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[25] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[24] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[23] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[22] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[21] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[20] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[19] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[18] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[17] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[16] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[15] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[14] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[13] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[12] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[11] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[10] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[9] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[8] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[7] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[6] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[5] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[4] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[3] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[2] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[1] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[0] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_datak[3] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_datak[2] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_datak[1] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_datak[0] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/ltssm_exit_u0 ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/ltssm_enter_u0 ,
    \usb3_top/SerDes_Top_inst/USB3_2_PHY_Top_inst/Inst_usb3_2_phy/Inst_usb3_1_phy/Inst_upar_csr/state[3] ,
    \usb3_top/SerDes_Top_inst/USB3_2_PHY_Top_inst/Inst_usb3_2_phy/Inst_usb3_1_phy/Inst_upar_csr/state[2] ,
    \usb3_top/SerDes_Top_inst/USB3_2_PHY_Top_inst/Inst_usb3_2_phy/Inst_usb3_1_phy/Inst_upar_csr/state[1] ,
    \usb3_top/SerDes_Top_inst/USB3_2_PHY_Top_inst/Inst_usb3_2_phy/Inst_usb3_1_phy/Inst_upar_csr/state[0] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[7] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[6] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[5] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[4] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[3] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[2] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[1] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[0] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[7] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[6] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[5] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[4] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[3] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[2] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[1] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[0] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[15] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[14] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[13] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[12] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[11] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[10] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[9] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[8] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[7] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[6] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[5] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[4] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[3] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[2] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[1] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[0] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[15] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[14] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[13] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[12] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[11] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[10] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[9] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[8] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[7] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[6] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[5] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[4] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[3] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[2] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[1] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[0] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[15] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[14] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[13] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[12] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[11] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[10] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[9] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[8] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[7] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[6] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[5] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[4] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[3] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[2] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[1] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[0] ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/request_active ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wait_user_commit_request ,
    \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/request_commit ,
    pclk,
    tms_pad_i,
    tck_pad_i,
    tdi_pad_i,
    tdo_pad_o
);

input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[5] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[4] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[3] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[2] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[1] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[0] ;
input \usb3_top/cc_orient[1] ;
input \usb3_top/cc_orient[0] ;
input \usb3_top/phy_pipe_rx_start_block ;
input \usb3_top/phy_pipe_rx_valid ;
input \usb3_top/phy_pipe_rx_data_k[3] ;
input \usb3_top/phy_pipe_rx_data_k[2] ;
input \usb3_top/phy_pipe_rx_data_k[1] ;
input \usb3_top/phy_pipe_rx_data_k[0] ;
input \usb3_top/phy_pipe_rx_data[63] ;
input \usb3_top/phy_pipe_rx_data[62] ;
input \usb3_top/phy_pipe_rx_data[61] ;
input \usb3_top/phy_pipe_rx_data[60] ;
input \usb3_top/phy_pipe_rx_data[59] ;
input \usb3_top/phy_pipe_rx_data[58] ;
input \usb3_top/phy_pipe_rx_data[57] ;
input \usb3_top/phy_pipe_rx_data[56] ;
input \usb3_top/phy_pipe_rx_data[55] ;
input \usb3_top/phy_pipe_rx_data[54] ;
input \usb3_top/phy_pipe_rx_data[53] ;
input \usb3_top/phy_pipe_rx_data[52] ;
input \usb3_top/phy_pipe_rx_data[51] ;
input \usb3_top/phy_pipe_rx_data[50] ;
input \usb3_top/phy_pipe_rx_data[49] ;
input \usb3_top/phy_pipe_rx_data[48] ;
input \usb3_top/phy_pipe_rx_data[47] ;
input \usb3_top/phy_pipe_rx_data[46] ;
input \usb3_top/phy_pipe_rx_data[45] ;
input \usb3_top/phy_pipe_rx_data[44] ;
input \usb3_top/phy_pipe_rx_data[43] ;
input \usb3_top/phy_pipe_rx_data[42] ;
input \usb3_top/phy_pipe_rx_data[41] ;
input \usb3_top/phy_pipe_rx_data[40] ;
input \usb3_top/phy_pipe_rx_data[39] ;
input \usb3_top/phy_pipe_rx_data[38] ;
input \usb3_top/phy_pipe_rx_data[37] ;
input \usb3_top/phy_pipe_rx_data[36] ;
input \usb3_top/phy_pipe_rx_data[35] ;
input \usb3_top/phy_pipe_rx_data[34] ;
input \usb3_top/phy_pipe_rx_data[33] ;
input \usb3_top/phy_pipe_rx_data[32] ;
input \usb3_top/phy_pipe_rx_data[31] ;
input \usb3_top/phy_pipe_rx_data[30] ;
input \usb3_top/phy_pipe_rx_data[29] ;
input \usb3_top/phy_pipe_rx_data[28] ;
input \usb3_top/phy_pipe_rx_data[27] ;
input \usb3_top/phy_pipe_rx_data[26] ;
input \usb3_top/phy_pipe_rx_data[25] ;
input \usb3_top/phy_pipe_rx_data[24] ;
input \usb3_top/phy_pipe_rx_data[23] ;
input \usb3_top/phy_pipe_rx_data[22] ;
input \usb3_top/phy_pipe_rx_data[21] ;
input \usb3_top/phy_pipe_rx_data[20] ;
input \usb3_top/phy_pipe_rx_data[19] ;
input \usb3_top/phy_pipe_rx_data[18] ;
input \usb3_top/phy_pipe_rx_data[17] ;
input \usb3_top/phy_pipe_rx_data[16] ;
input \usb3_top/phy_pipe_rx_data[15] ;
input \usb3_top/phy_pipe_rx_data[14] ;
input \usb3_top/phy_pipe_rx_data[13] ;
input \usb3_top/phy_pipe_rx_data[12] ;
input \usb3_top/phy_pipe_rx_data[11] ;
input \usb3_top/phy_pipe_rx_data[10] ;
input \usb3_top/phy_pipe_rx_data[9] ;
input \usb3_top/phy_pipe_rx_data[8] ;
input \usb3_top/phy_pipe_rx_data[7] ;
input \usb3_top/phy_pipe_rx_data[6] ;
input \usb3_top/phy_pipe_rx_data[5] ;
input \usb3_top/phy_pipe_rx_data[4] ;
input \usb3_top/phy_pipe_rx_data[3] ;
input \usb3_top/phy_pipe_rx_data[2] ;
input \usb3_top/phy_pipe_rx_data[1] ;
input \usb3_top/phy_pipe_rx_data[0] ;
input \usb3_top/phy_pipe_rx_sync_head[3] ;
input \usb3_top/phy_pipe_rx_sync_head[2] ;
input \usb3_top/phy_pipe_rx_sync_head[1] ;
input \usb3_top/phy_pipe_rx_sync_head[0] ;
input \usb3_top/phy_pipe_tx_start_block ;
input \usb3_top/phy_pipe_tx_valid ;
input \usb3_top/phy_pipe_tx_data_k[3] ;
input \usb3_top/phy_pipe_tx_data_k[2] ;
input \usb3_top/phy_pipe_tx_data_k[1] ;
input \usb3_top/phy_pipe_tx_data_k[0] ;
input \usb3_top/phy_pipe_tx_data[63] ;
input \usb3_top/phy_pipe_tx_data[62] ;
input \usb3_top/phy_pipe_tx_data[61] ;
input \usb3_top/phy_pipe_tx_data[60] ;
input \usb3_top/phy_pipe_tx_data[59] ;
input \usb3_top/phy_pipe_tx_data[58] ;
input \usb3_top/phy_pipe_tx_data[57] ;
input \usb3_top/phy_pipe_tx_data[56] ;
input \usb3_top/phy_pipe_tx_data[55] ;
input \usb3_top/phy_pipe_tx_data[54] ;
input \usb3_top/phy_pipe_tx_data[53] ;
input \usb3_top/phy_pipe_tx_data[52] ;
input \usb3_top/phy_pipe_tx_data[51] ;
input \usb3_top/phy_pipe_tx_data[50] ;
input \usb3_top/phy_pipe_tx_data[49] ;
input \usb3_top/phy_pipe_tx_data[48] ;
input \usb3_top/phy_pipe_tx_data[47] ;
input \usb3_top/phy_pipe_tx_data[46] ;
input \usb3_top/phy_pipe_tx_data[45] ;
input \usb3_top/phy_pipe_tx_data[44] ;
input \usb3_top/phy_pipe_tx_data[43] ;
input \usb3_top/phy_pipe_tx_data[42] ;
input \usb3_top/phy_pipe_tx_data[41] ;
input \usb3_top/phy_pipe_tx_data[40] ;
input \usb3_top/phy_pipe_tx_data[39] ;
input \usb3_top/phy_pipe_tx_data[38] ;
input \usb3_top/phy_pipe_tx_data[37] ;
input \usb3_top/phy_pipe_tx_data[36] ;
input \usb3_top/phy_pipe_tx_data[35] ;
input \usb3_top/phy_pipe_tx_data[34] ;
input \usb3_top/phy_pipe_tx_data[33] ;
input \usb3_top/phy_pipe_tx_data[32] ;
input \usb3_top/phy_pipe_tx_data[31] ;
input \usb3_top/phy_pipe_tx_data[30] ;
input \usb3_top/phy_pipe_tx_data[29] ;
input \usb3_top/phy_pipe_tx_data[28] ;
input \usb3_top/phy_pipe_tx_data[27] ;
input \usb3_top/phy_pipe_tx_data[26] ;
input \usb3_top/phy_pipe_tx_data[25] ;
input \usb3_top/phy_pipe_tx_data[24] ;
input \usb3_top/phy_pipe_tx_data[23] ;
input \usb3_top/phy_pipe_tx_data[22] ;
input \usb3_top/phy_pipe_tx_data[21] ;
input \usb3_top/phy_pipe_tx_data[20] ;
input \usb3_top/phy_pipe_tx_data[19] ;
input \usb3_top/phy_pipe_tx_data[18] ;
input \usb3_top/phy_pipe_tx_data[17] ;
input \usb3_top/phy_pipe_tx_data[16] ;
input \usb3_top/phy_pipe_tx_data[15] ;
input \usb3_top/phy_pipe_tx_data[14] ;
input \usb3_top/phy_pipe_tx_data[13] ;
input \usb3_top/phy_pipe_tx_data[12] ;
input \usb3_top/phy_pipe_tx_data[11] ;
input \usb3_top/phy_pipe_tx_data[10] ;
input \usb3_top/phy_pipe_tx_data[9] ;
input \usb3_top/phy_pipe_tx_data[8] ;
input \usb3_top/phy_pipe_tx_data[7] ;
input \usb3_top/phy_pipe_tx_data[6] ;
input \usb3_top/phy_pipe_tx_data[5] ;
input \usb3_top/phy_pipe_tx_data[4] ;
input \usb3_top/phy_pipe_tx_data[3] ;
input \usb3_top/phy_pipe_tx_data[2] ;
input \usb3_top/phy_pipe_tx_data[1] ;
input \usb3_top/phy_pipe_tx_data[0] ;
input \usb3_top/phy_pipe_tx_sync_head[3] ;
input \usb3_top/phy_pipe_tx_sync_head[2] ;
input \usb3_top/phy_pipe_tx_sync_head[1] ;
input \usb3_top/phy_pipe_tx_sync_head[0] ;
input \usb3_top/phy_rx_status[2] ;
input \usb3_top/phy_rx_status[1] ;
input \usb3_top/phy_rx_status[0] ;
input \usb3_top/phy_power_down[1] ;
input \usb3_top/phy_power_down[0] ;
input \usb3_top/phy_tx_deemph[11] ;
input \usb3_top/phy_tx_deemph[10] ;
input \usb3_top/phy_tx_deemph[9] ;
input \usb3_top/phy_tx_deemph[8] ;
input \usb3_top/phy_tx_deemph[7] ;
input \usb3_top/phy_tx_deemph[6] ;
input \usb3_top/phy_tx_deemph[5] ;
input \usb3_top/phy_tx_deemph[4] ;
input \usb3_top/phy_tx_deemph[3] ;
input \usb3_top/phy_tx_deemph[2] ;
input \usb3_top/phy_tx_deemph[1] ;
input \usb3_top/phy_tx_deemph[0] ;
input \usb3_top/phy_tx_margin[2] ;
input \usb3_top/phy_tx_margin[1] ;
input \usb3_top/phy_tx_margin[0] ;
input \usb3_top/phy_tx_fifo_wr_num[4] ;
input \usb3_top/phy_tx_fifo_wr_num[3] ;
input \usb3_top/phy_tx_fifo_wr_num[2] ;
input \usb3_top/phy_tx_fifo_wr_num[1] ;
input \usb3_top/phy_tx_fifo_wr_num[0] ;
input \usb3_top/CCSelect ;
input \usb3_top/phy_tx_detrx_lpbk ;
input \usb3_top/phy_tx_elecidle ;
input \usb3_top/phy_rx_elecidle ;
input \usb3_top/phy_phy_status ;
input \usb3_top/phy_pwrpresent ;
input \usb3_top/phy_tx_swing ;
input \usb3_top/phy_rate ;
input \usb3_top/attached ;
input \usb3_top/SerDes_Top_inst/USB3_2_PHY_Top_inst/serdes_astat_i_phy0[5] ;
input \usb3_top/SerDes_Top_inst/USB3_2_PHY_Top_inst/serdes_astat_i_phy1[5] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_active ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[63] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[62] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[61] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[60] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[59] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[58] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[57] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[56] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[55] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[54] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[53] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[52] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[51] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[50] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[49] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[48] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[47] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[46] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[45] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[44] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[43] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[42] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[41] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[40] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[39] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[38] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[37] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[36] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[35] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[34] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[33] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[32] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[31] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[30] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[29] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[28] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[27] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[26] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[25] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[24] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[23] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[22] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[21] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[20] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[19] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[18] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[17] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[16] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[15] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[14] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[13] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[12] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[11] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[10] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[9] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[8] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[7] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[6] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[5] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[4] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[3] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[2] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[1] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[0] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_datak[3] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_datak[2] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_datak[1] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_datak[0] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_active ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[63] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[62] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[61] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[60] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[59] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[58] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[57] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[56] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[55] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[54] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[53] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[52] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[51] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[50] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[49] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[48] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[47] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[46] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[45] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[44] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[43] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[42] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[41] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[40] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[39] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[38] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[37] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[36] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[35] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[34] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[33] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[32] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[31] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[30] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[29] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[28] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[27] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[26] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[25] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[24] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[23] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[22] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[21] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[20] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[19] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[18] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[17] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[16] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[15] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[14] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[13] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[12] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[11] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[10] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[9] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[8] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[7] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[6] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[5] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[4] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[3] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[2] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[1] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[0] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_datak[3] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_datak[2] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_datak[1] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_datak[0] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/ltssm_exit_u0 ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/ltssm_enter_u0 ;
input \usb3_top/SerDes_Top_inst/USB3_2_PHY_Top_inst/Inst_usb3_2_phy/Inst_usb3_1_phy/Inst_upar_csr/state[3] ;
input \usb3_top/SerDes_Top_inst/USB3_2_PHY_Top_inst/Inst_usb3_2_phy/Inst_usb3_1_phy/Inst_upar_csr/state[2] ;
input \usb3_top/SerDes_Top_inst/USB3_2_PHY_Top_inst/Inst_usb3_2_phy/Inst_usb3_1_phy/Inst_upar_csr/state[1] ;
input \usb3_top/SerDes_Top_inst/USB3_2_PHY_Top_inst/Inst_usb3_2_phy/Inst_usb3_1_phy/Inst_upar_csr/state[0] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[7] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[6] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[5] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[4] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[3] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[2] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[1] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[0] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[7] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[6] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[5] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[4] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[3] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[2] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[1] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[0] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[15] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[14] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[13] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[12] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[11] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[10] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[9] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[8] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[7] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[6] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[5] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[4] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[3] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[2] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[1] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[0] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[15] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[14] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[13] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[12] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[11] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[10] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[9] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[8] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[7] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[6] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[5] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[4] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[3] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[2] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[1] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[0] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[15] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[14] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[13] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[12] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[11] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[10] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[9] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[8] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[7] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[6] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[5] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[4] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[3] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[2] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[1] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[0] ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/request_active ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wait_user_commit_request ;
input \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/request_commit ;
input pclk;
input tms_pad_i;
input tck_pad_i;
input tdi_pad_i;
output tdo_pad_o;

wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[5] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[4] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[3] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[2] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[1] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[0] ;
wire \usb3_top/cc_orient[1] ;
wire \usb3_top/cc_orient[0] ;
wire \usb3_top/phy_pipe_rx_start_block ;
wire \usb3_top/phy_pipe_rx_valid ;
wire \usb3_top/phy_pipe_rx_data_k[3] ;
wire \usb3_top/phy_pipe_rx_data_k[2] ;
wire \usb3_top/phy_pipe_rx_data_k[1] ;
wire \usb3_top/phy_pipe_rx_data_k[0] ;
wire \usb3_top/phy_pipe_rx_data[63] ;
wire \usb3_top/phy_pipe_rx_data[62] ;
wire \usb3_top/phy_pipe_rx_data[61] ;
wire \usb3_top/phy_pipe_rx_data[60] ;
wire \usb3_top/phy_pipe_rx_data[59] ;
wire \usb3_top/phy_pipe_rx_data[58] ;
wire \usb3_top/phy_pipe_rx_data[57] ;
wire \usb3_top/phy_pipe_rx_data[56] ;
wire \usb3_top/phy_pipe_rx_data[55] ;
wire \usb3_top/phy_pipe_rx_data[54] ;
wire \usb3_top/phy_pipe_rx_data[53] ;
wire \usb3_top/phy_pipe_rx_data[52] ;
wire \usb3_top/phy_pipe_rx_data[51] ;
wire \usb3_top/phy_pipe_rx_data[50] ;
wire \usb3_top/phy_pipe_rx_data[49] ;
wire \usb3_top/phy_pipe_rx_data[48] ;
wire \usb3_top/phy_pipe_rx_data[47] ;
wire \usb3_top/phy_pipe_rx_data[46] ;
wire \usb3_top/phy_pipe_rx_data[45] ;
wire \usb3_top/phy_pipe_rx_data[44] ;
wire \usb3_top/phy_pipe_rx_data[43] ;
wire \usb3_top/phy_pipe_rx_data[42] ;
wire \usb3_top/phy_pipe_rx_data[41] ;
wire \usb3_top/phy_pipe_rx_data[40] ;
wire \usb3_top/phy_pipe_rx_data[39] ;
wire \usb3_top/phy_pipe_rx_data[38] ;
wire \usb3_top/phy_pipe_rx_data[37] ;
wire \usb3_top/phy_pipe_rx_data[36] ;
wire \usb3_top/phy_pipe_rx_data[35] ;
wire \usb3_top/phy_pipe_rx_data[34] ;
wire \usb3_top/phy_pipe_rx_data[33] ;
wire \usb3_top/phy_pipe_rx_data[32] ;
wire \usb3_top/phy_pipe_rx_data[31] ;
wire \usb3_top/phy_pipe_rx_data[30] ;
wire \usb3_top/phy_pipe_rx_data[29] ;
wire \usb3_top/phy_pipe_rx_data[28] ;
wire \usb3_top/phy_pipe_rx_data[27] ;
wire \usb3_top/phy_pipe_rx_data[26] ;
wire \usb3_top/phy_pipe_rx_data[25] ;
wire \usb3_top/phy_pipe_rx_data[24] ;
wire \usb3_top/phy_pipe_rx_data[23] ;
wire \usb3_top/phy_pipe_rx_data[22] ;
wire \usb3_top/phy_pipe_rx_data[21] ;
wire \usb3_top/phy_pipe_rx_data[20] ;
wire \usb3_top/phy_pipe_rx_data[19] ;
wire \usb3_top/phy_pipe_rx_data[18] ;
wire \usb3_top/phy_pipe_rx_data[17] ;
wire \usb3_top/phy_pipe_rx_data[16] ;
wire \usb3_top/phy_pipe_rx_data[15] ;
wire \usb3_top/phy_pipe_rx_data[14] ;
wire \usb3_top/phy_pipe_rx_data[13] ;
wire \usb3_top/phy_pipe_rx_data[12] ;
wire \usb3_top/phy_pipe_rx_data[11] ;
wire \usb3_top/phy_pipe_rx_data[10] ;
wire \usb3_top/phy_pipe_rx_data[9] ;
wire \usb3_top/phy_pipe_rx_data[8] ;
wire \usb3_top/phy_pipe_rx_data[7] ;
wire \usb3_top/phy_pipe_rx_data[6] ;
wire \usb3_top/phy_pipe_rx_data[5] ;
wire \usb3_top/phy_pipe_rx_data[4] ;
wire \usb3_top/phy_pipe_rx_data[3] ;
wire \usb3_top/phy_pipe_rx_data[2] ;
wire \usb3_top/phy_pipe_rx_data[1] ;
wire \usb3_top/phy_pipe_rx_data[0] ;
wire \usb3_top/phy_pipe_rx_sync_head[3] ;
wire \usb3_top/phy_pipe_rx_sync_head[2] ;
wire \usb3_top/phy_pipe_rx_sync_head[1] ;
wire \usb3_top/phy_pipe_rx_sync_head[0] ;
wire \usb3_top/phy_pipe_tx_start_block ;
wire \usb3_top/phy_pipe_tx_valid ;
wire \usb3_top/phy_pipe_tx_data_k[3] ;
wire \usb3_top/phy_pipe_tx_data_k[2] ;
wire \usb3_top/phy_pipe_tx_data_k[1] ;
wire \usb3_top/phy_pipe_tx_data_k[0] ;
wire \usb3_top/phy_pipe_tx_data[63] ;
wire \usb3_top/phy_pipe_tx_data[62] ;
wire \usb3_top/phy_pipe_tx_data[61] ;
wire \usb3_top/phy_pipe_tx_data[60] ;
wire \usb3_top/phy_pipe_tx_data[59] ;
wire \usb3_top/phy_pipe_tx_data[58] ;
wire \usb3_top/phy_pipe_tx_data[57] ;
wire \usb3_top/phy_pipe_tx_data[56] ;
wire \usb3_top/phy_pipe_tx_data[55] ;
wire \usb3_top/phy_pipe_tx_data[54] ;
wire \usb3_top/phy_pipe_tx_data[53] ;
wire \usb3_top/phy_pipe_tx_data[52] ;
wire \usb3_top/phy_pipe_tx_data[51] ;
wire \usb3_top/phy_pipe_tx_data[50] ;
wire \usb3_top/phy_pipe_tx_data[49] ;
wire \usb3_top/phy_pipe_tx_data[48] ;
wire \usb3_top/phy_pipe_tx_data[47] ;
wire \usb3_top/phy_pipe_tx_data[46] ;
wire \usb3_top/phy_pipe_tx_data[45] ;
wire \usb3_top/phy_pipe_tx_data[44] ;
wire \usb3_top/phy_pipe_tx_data[43] ;
wire \usb3_top/phy_pipe_tx_data[42] ;
wire \usb3_top/phy_pipe_tx_data[41] ;
wire \usb3_top/phy_pipe_tx_data[40] ;
wire \usb3_top/phy_pipe_tx_data[39] ;
wire \usb3_top/phy_pipe_tx_data[38] ;
wire \usb3_top/phy_pipe_tx_data[37] ;
wire \usb3_top/phy_pipe_tx_data[36] ;
wire \usb3_top/phy_pipe_tx_data[35] ;
wire \usb3_top/phy_pipe_tx_data[34] ;
wire \usb3_top/phy_pipe_tx_data[33] ;
wire \usb3_top/phy_pipe_tx_data[32] ;
wire \usb3_top/phy_pipe_tx_data[31] ;
wire \usb3_top/phy_pipe_tx_data[30] ;
wire \usb3_top/phy_pipe_tx_data[29] ;
wire \usb3_top/phy_pipe_tx_data[28] ;
wire \usb3_top/phy_pipe_tx_data[27] ;
wire \usb3_top/phy_pipe_tx_data[26] ;
wire \usb3_top/phy_pipe_tx_data[25] ;
wire \usb3_top/phy_pipe_tx_data[24] ;
wire \usb3_top/phy_pipe_tx_data[23] ;
wire \usb3_top/phy_pipe_tx_data[22] ;
wire \usb3_top/phy_pipe_tx_data[21] ;
wire \usb3_top/phy_pipe_tx_data[20] ;
wire \usb3_top/phy_pipe_tx_data[19] ;
wire \usb3_top/phy_pipe_tx_data[18] ;
wire \usb3_top/phy_pipe_tx_data[17] ;
wire \usb3_top/phy_pipe_tx_data[16] ;
wire \usb3_top/phy_pipe_tx_data[15] ;
wire \usb3_top/phy_pipe_tx_data[14] ;
wire \usb3_top/phy_pipe_tx_data[13] ;
wire \usb3_top/phy_pipe_tx_data[12] ;
wire \usb3_top/phy_pipe_tx_data[11] ;
wire \usb3_top/phy_pipe_tx_data[10] ;
wire \usb3_top/phy_pipe_tx_data[9] ;
wire \usb3_top/phy_pipe_tx_data[8] ;
wire \usb3_top/phy_pipe_tx_data[7] ;
wire \usb3_top/phy_pipe_tx_data[6] ;
wire \usb3_top/phy_pipe_tx_data[5] ;
wire \usb3_top/phy_pipe_tx_data[4] ;
wire \usb3_top/phy_pipe_tx_data[3] ;
wire \usb3_top/phy_pipe_tx_data[2] ;
wire \usb3_top/phy_pipe_tx_data[1] ;
wire \usb3_top/phy_pipe_tx_data[0] ;
wire \usb3_top/phy_pipe_tx_sync_head[3] ;
wire \usb3_top/phy_pipe_tx_sync_head[2] ;
wire \usb3_top/phy_pipe_tx_sync_head[1] ;
wire \usb3_top/phy_pipe_tx_sync_head[0] ;
wire \usb3_top/phy_rx_status[2] ;
wire \usb3_top/phy_rx_status[1] ;
wire \usb3_top/phy_rx_status[0] ;
wire \usb3_top/phy_power_down[1] ;
wire \usb3_top/phy_power_down[0] ;
wire \usb3_top/phy_tx_deemph[11] ;
wire \usb3_top/phy_tx_deemph[10] ;
wire \usb3_top/phy_tx_deemph[9] ;
wire \usb3_top/phy_tx_deemph[8] ;
wire \usb3_top/phy_tx_deemph[7] ;
wire \usb3_top/phy_tx_deemph[6] ;
wire \usb3_top/phy_tx_deemph[5] ;
wire \usb3_top/phy_tx_deemph[4] ;
wire \usb3_top/phy_tx_deemph[3] ;
wire \usb3_top/phy_tx_deemph[2] ;
wire \usb3_top/phy_tx_deemph[1] ;
wire \usb3_top/phy_tx_deemph[0] ;
wire \usb3_top/phy_tx_margin[2] ;
wire \usb3_top/phy_tx_margin[1] ;
wire \usb3_top/phy_tx_margin[0] ;
wire \usb3_top/phy_tx_fifo_wr_num[4] ;
wire \usb3_top/phy_tx_fifo_wr_num[3] ;
wire \usb3_top/phy_tx_fifo_wr_num[2] ;
wire \usb3_top/phy_tx_fifo_wr_num[1] ;
wire \usb3_top/phy_tx_fifo_wr_num[0] ;
wire \usb3_top/CCSelect ;
wire \usb3_top/phy_tx_detrx_lpbk ;
wire \usb3_top/phy_tx_elecidle ;
wire \usb3_top/phy_rx_elecidle ;
wire \usb3_top/phy_phy_status ;
wire \usb3_top/phy_pwrpresent ;
wire \usb3_top/phy_tx_swing ;
wire \usb3_top/phy_rate ;
wire \usb3_top/attached ;
wire \usb3_top/SerDes_Top_inst/USB3_2_PHY_Top_inst/serdes_astat_i_phy0[5] ;
wire \usb3_top/SerDes_Top_inst/USB3_2_PHY_Top_inst/serdes_astat_i_phy1[5] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_active ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[63] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[62] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[61] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[60] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[59] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[58] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[57] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[56] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[55] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[54] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[53] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[52] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[51] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[50] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[49] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[48] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[47] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[46] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[45] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[44] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[43] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[42] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[41] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[40] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[39] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[38] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[37] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[36] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[35] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[34] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[33] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[32] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[31] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[30] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[29] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[28] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[27] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[26] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[25] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[24] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[23] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[22] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[21] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[20] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[19] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[18] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[17] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[16] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[15] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[14] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[13] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[12] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[11] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[10] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[9] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[8] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[7] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[6] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[5] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[4] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[3] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[2] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[1] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[0] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_datak[3] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_datak[2] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_datak[1] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_datak[0] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_active ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[63] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[62] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[61] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[60] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[59] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[58] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[57] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[56] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[55] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[54] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[53] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[52] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[51] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[50] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[49] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[48] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[47] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[46] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[45] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[44] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[43] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[42] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[41] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[40] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[39] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[38] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[37] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[36] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[35] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[34] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[33] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[32] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[31] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[30] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[29] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[28] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[27] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[26] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[25] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[24] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[23] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[22] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[21] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[20] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[19] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[18] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[17] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[16] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[15] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[14] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[13] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[12] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[11] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[10] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[9] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[8] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[7] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[6] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[5] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[4] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[3] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[2] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[1] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[0] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_datak[3] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_datak[2] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_datak[1] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_datak[0] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/ltssm_exit_u0 ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/ltssm_enter_u0 ;
wire \usb3_top/SerDes_Top_inst/USB3_2_PHY_Top_inst/Inst_usb3_2_phy/Inst_usb3_1_phy/Inst_upar_csr/state[3] ;
wire \usb3_top/SerDes_Top_inst/USB3_2_PHY_Top_inst/Inst_usb3_2_phy/Inst_usb3_1_phy/Inst_upar_csr/state[2] ;
wire \usb3_top/SerDes_Top_inst/USB3_2_PHY_Top_inst/Inst_usb3_2_phy/Inst_usb3_1_phy/Inst_upar_csr/state[1] ;
wire \usb3_top/SerDes_Top_inst/USB3_2_PHY_Top_inst/Inst_usb3_2_phy/Inst_usb3_1_phy/Inst_upar_csr/state[0] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[7] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[6] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[5] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[4] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[3] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[2] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[1] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[0] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[7] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[6] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[5] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[4] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[3] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[2] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[1] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[0] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[15] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[14] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[13] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[12] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[11] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[10] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[9] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[8] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[7] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[6] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[5] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[4] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[3] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[2] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[1] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[0] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[15] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[14] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[13] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[12] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[11] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[10] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[9] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[8] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[7] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[6] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[5] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[4] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[3] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[2] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[1] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[0] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[15] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[14] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[13] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[12] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[11] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[10] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[9] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[8] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[7] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[6] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[5] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[4] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[3] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[2] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[1] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[0] ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/request_active ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wait_user_commit_request ;
wire \usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/request_commit ;
wire pclk;
wire tms_pad_i;
wire tck_pad_i;
wire tdi_pad_i;
wire tdo_pad_o;
wire tms_i_c;
wire tck_i_c;
wire tdi_i_c;
wire tdo_o_c;
wire [9:0] control0;
wire gao_jtag_tck;
wire gao_jtag_reset;
wire run_test_idle_er1;
wire run_test_idle_er2;
wire shift_dr_capture_dr;
wire update_dr;
wire pause_dr;
wire enable_er1;
wire enable_er2;
wire gao_jtag_tdi;
wire tdo_er1;

IBUF tms_ibuf (
    .I(tms_pad_i),
    .O(tms_i_c)
);

IBUF tck_ibuf (
    .I(tck_pad_i),
    .O(tck_i_c)
);

IBUF tdi_ibuf (
    .I(tdi_pad_i),
    .O(tdi_i_c)
);

OBUF tdo_obuf (
    .I(tdo_o_c),
    .O(tdo_pad_o)
);

GW_JTAG  u_gw_jtag(
    .tms_pad_i(tms_i_c),
    .tck_pad_i(tck_i_c),
    .tdi_pad_i(tdi_i_c),
    .tdo_pad_o(tdo_o_c),
    .tck_o(gao_jtag_tck),
    .test_logic_reset_o(gao_jtag_reset),
    .run_test_idle_er1_o(run_test_idle_er1),
    .run_test_idle_er2_o(run_test_idle_er2),
    .shift_dr_capture_dr_o(shift_dr_capture_dr),
    .update_dr_o(update_dr),
    .pause_dr_o(pause_dr),
    .enable_er1_o(enable_er1),
    .enable_er2_o(enable_er2),
    .tdi_o(gao_jtag_tdi),
    .tdo_er1_i(tdo_er1),
    .tdo_er2_i(1'b0)
);

gw_con_top  u_icon_top(
    .tck_i(gao_jtag_tck),
    .tdi_i(gao_jtag_tdi),
    .tdo_o(tdo_er1),
    .rst_i(gao_jtag_reset),
    .control0(control0[9:0]),
    .enable_i(enable_er1),
    .shift_dr_capture_dr_i(shift_dr_capture_dr),
    .update_dr_i(update_dr)
);

ao_top_0  u_la0_top(
    .control(control0[9:0]),
    .trig0_i({\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[5] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[4] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[3] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[2] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[1] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[0] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/ltssm_exit_u0 ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/ltssm_enter_u0 }),
    .trig1_i({\usb3_top/SerDes_Top_inst/USB3_2_PHY_Top_inst/serdes_astat_i_phy0[5] ,\usb3_top/SerDes_Top_inst/USB3_2_PHY_Top_inst/serdes_astat_i_phy1[5] ,\usb3_top/phy_pipe_rx_valid }),
    .trig2_i(\usb3_top/phy_rate ),
    .trig3_i({\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[7] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[6] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[5] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[4] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[3] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[2] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[1] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[0] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[7] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[6] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[5] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[4] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[3] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[2] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[1] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[0] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/request_active }),
    .data_i({\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[5] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[4] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[3] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[2] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[1] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/ltssm_state[0] ,\usb3_top/cc_orient[1] ,\usb3_top/cc_orient[0] ,\usb3_top/phy_pipe_rx_start_block ,\usb3_top/phy_pipe_rx_valid ,\usb3_top/phy_pipe_rx_data_k[3] ,\usb3_top/phy_pipe_rx_data_k[2] ,\usb3_top/phy_pipe_rx_data_k[1] ,\usb3_top/phy_pipe_rx_data_k[0] ,\usb3_top/phy_pipe_rx_data[63] ,\usb3_top/phy_pipe_rx_data[62] ,\usb3_top/phy_pipe_rx_data[61] ,\usb3_top/phy_pipe_rx_data[60] ,\usb3_top/phy_pipe_rx_data[59] ,\usb3_top/phy_pipe_rx_data[58] ,\usb3_top/phy_pipe_rx_data[57] ,\usb3_top/phy_pipe_rx_data[56] ,\usb3_top/phy_pipe_rx_data[55] ,\usb3_top/phy_pipe_rx_data[54] ,\usb3_top/phy_pipe_rx_data[53] ,\usb3_top/phy_pipe_rx_data[52] ,\usb3_top/phy_pipe_rx_data[51] ,\usb3_top/phy_pipe_rx_data[50] ,\usb3_top/phy_pipe_rx_data[49] ,\usb3_top/phy_pipe_rx_data[48] ,\usb3_top/phy_pipe_rx_data[47] ,\usb3_top/phy_pipe_rx_data[46] ,\usb3_top/phy_pipe_rx_data[45] ,\usb3_top/phy_pipe_rx_data[44] ,\usb3_top/phy_pipe_rx_data[43] ,\usb3_top/phy_pipe_rx_data[42] ,\usb3_top/phy_pipe_rx_data[41] ,\usb3_top/phy_pipe_rx_data[40] ,\usb3_top/phy_pipe_rx_data[39] ,\usb3_top/phy_pipe_rx_data[38] ,\usb3_top/phy_pipe_rx_data[37] ,\usb3_top/phy_pipe_rx_data[36] ,\usb3_top/phy_pipe_rx_data[35] ,\usb3_top/phy_pipe_rx_data[34] ,\usb3_top/phy_pipe_rx_data[33] ,\usb3_top/phy_pipe_rx_data[32] ,\usb3_top/phy_pipe_rx_data[31] ,\usb3_top/phy_pipe_rx_data[30] ,\usb3_top/phy_pipe_rx_data[29] ,\usb3_top/phy_pipe_rx_data[28] ,\usb3_top/phy_pipe_rx_data[27] ,\usb3_top/phy_pipe_rx_data[26] ,\usb3_top/phy_pipe_rx_data[25] ,\usb3_top/phy_pipe_rx_data[24] ,\usb3_top/phy_pipe_rx_data[23] ,\usb3_top/phy_pipe_rx_data[22] ,\usb3_top/phy_pipe_rx_data[21] ,\usb3_top/phy_pipe_rx_data[20] ,\usb3_top/phy_pipe_rx_data[19] ,\usb3_top/phy_pipe_rx_data[18] ,\usb3_top/phy_pipe_rx_data[17] ,\usb3_top/phy_pipe_rx_data[16] ,\usb3_top/phy_pipe_rx_data[15] ,\usb3_top/phy_pipe_rx_data[14] ,\usb3_top/phy_pipe_rx_data[13] ,\usb3_top/phy_pipe_rx_data[12] ,\usb3_top/phy_pipe_rx_data[11] ,\usb3_top/phy_pipe_rx_data[10] ,\usb3_top/phy_pipe_rx_data[9] ,\usb3_top/phy_pipe_rx_data[8] ,\usb3_top/phy_pipe_rx_data[7] ,\usb3_top/phy_pipe_rx_data[6] ,\usb3_top/phy_pipe_rx_data[5] ,\usb3_top/phy_pipe_rx_data[4] ,\usb3_top/phy_pipe_rx_data[3] ,\usb3_top/phy_pipe_rx_data[2] ,\usb3_top/phy_pipe_rx_data[1] ,\usb3_top/phy_pipe_rx_data[0] ,\usb3_top/phy_pipe_rx_sync_head[3] ,\usb3_top/phy_pipe_rx_sync_head[2] ,\usb3_top/phy_pipe_rx_sync_head[1] ,\usb3_top/phy_pipe_rx_sync_head[0] ,\usb3_top/phy_pipe_tx_start_block ,\usb3_top/phy_pipe_tx_valid ,\usb3_top/phy_pipe_tx_data_k[3] ,\usb3_top/phy_pipe_tx_data_k[2] ,\usb3_top/phy_pipe_tx_data_k[1] ,\usb3_top/phy_pipe_tx_data_k[0] ,\usb3_top/phy_pipe_tx_data[63] ,\usb3_top/phy_pipe_tx_data[62] ,\usb3_top/phy_pipe_tx_data[61] ,\usb3_top/phy_pipe_tx_data[60] ,\usb3_top/phy_pipe_tx_data[59] ,\usb3_top/phy_pipe_tx_data[58] ,\usb3_top/phy_pipe_tx_data[57] ,\usb3_top/phy_pipe_tx_data[56] ,\usb3_top/phy_pipe_tx_data[55] ,\usb3_top/phy_pipe_tx_data[54] ,\usb3_top/phy_pipe_tx_data[53] ,\usb3_top/phy_pipe_tx_data[52] ,\usb3_top/phy_pipe_tx_data[51] ,\usb3_top/phy_pipe_tx_data[50] ,\usb3_top/phy_pipe_tx_data[49] ,\usb3_top/phy_pipe_tx_data[48] ,\usb3_top/phy_pipe_tx_data[47] ,\usb3_top/phy_pipe_tx_data[46] ,\usb3_top/phy_pipe_tx_data[45] ,\usb3_top/phy_pipe_tx_data[44] ,\usb3_top/phy_pipe_tx_data[43] ,\usb3_top/phy_pipe_tx_data[42] ,\usb3_top/phy_pipe_tx_data[41] ,\usb3_top/phy_pipe_tx_data[40] ,\usb3_top/phy_pipe_tx_data[39] ,\usb3_top/phy_pipe_tx_data[38] ,\usb3_top/phy_pipe_tx_data[37] ,\usb3_top/phy_pipe_tx_data[36] ,\usb3_top/phy_pipe_tx_data[35] ,\usb3_top/phy_pipe_tx_data[34] ,\usb3_top/phy_pipe_tx_data[33] ,\usb3_top/phy_pipe_tx_data[32] ,\usb3_top/phy_pipe_tx_data[31] ,\usb3_top/phy_pipe_tx_data[30] ,\usb3_top/phy_pipe_tx_data[29] ,\usb3_top/phy_pipe_tx_data[28] ,\usb3_top/phy_pipe_tx_data[27] ,\usb3_top/phy_pipe_tx_data[26] ,\usb3_top/phy_pipe_tx_data[25] ,\usb3_top/phy_pipe_tx_data[24] ,\usb3_top/phy_pipe_tx_data[23] ,\usb3_top/phy_pipe_tx_data[22] ,\usb3_top/phy_pipe_tx_data[21] ,\usb3_top/phy_pipe_tx_data[20] ,\usb3_top/phy_pipe_tx_data[19] ,\usb3_top/phy_pipe_tx_data[18] ,\usb3_top/phy_pipe_tx_data[17] ,\usb3_top/phy_pipe_tx_data[16] ,\usb3_top/phy_pipe_tx_data[15] ,\usb3_top/phy_pipe_tx_data[14] ,\usb3_top/phy_pipe_tx_data[13] ,\usb3_top/phy_pipe_tx_data[12] ,\usb3_top/phy_pipe_tx_data[11] ,\usb3_top/phy_pipe_tx_data[10] ,\usb3_top/phy_pipe_tx_data[9] ,\usb3_top/phy_pipe_tx_data[8] ,\usb3_top/phy_pipe_tx_data[7] ,\usb3_top/phy_pipe_tx_data[6] ,\usb3_top/phy_pipe_tx_data[5] ,\usb3_top/phy_pipe_tx_data[4] ,\usb3_top/phy_pipe_tx_data[3] ,\usb3_top/phy_pipe_tx_data[2] ,\usb3_top/phy_pipe_tx_data[1] ,\usb3_top/phy_pipe_tx_data[0] ,\usb3_top/phy_pipe_tx_sync_head[3] ,\usb3_top/phy_pipe_tx_sync_head[2] ,\usb3_top/phy_pipe_tx_sync_head[1] ,\usb3_top/phy_pipe_tx_sync_head[0] ,\usb3_top/phy_rx_status[2] ,\usb3_top/phy_rx_status[1] ,\usb3_top/phy_rx_status[0] ,\usb3_top/phy_power_down[1] ,\usb3_top/phy_power_down[0] ,\usb3_top/phy_tx_deemph[11] ,\usb3_top/phy_tx_deemph[10] ,\usb3_top/phy_tx_deemph[9] ,\usb3_top/phy_tx_deemph[8] ,\usb3_top/phy_tx_deemph[7] ,\usb3_top/phy_tx_deemph[6] ,\usb3_top/phy_tx_deemph[5] ,\usb3_top/phy_tx_deemph[4] ,\usb3_top/phy_tx_deemph[3] ,\usb3_top/phy_tx_deemph[2] ,\usb3_top/phy_tx_deemph[1] ,\usb3_top/phy_tx_deemph[0] ,\usb3_top/phy_tx_margin[2] ,\usb3_top/phy_tx_margin[1] ,\usb3_top/phy_tx_margin[0] ,\usb3_top/phy_tx_fifo_wr_num[4] ,\usb3_top/phy_tx_fifo_wr_num[3] ,\usb3_top/phy_tx_fifo_wr_num[2] ,\usb3_top/phy_tx_fifo_wr_num[1] ,\usb3_top/phy_tx_fifo_wr_num[0] ,\usb3_top/CCSelect ,\usb3_top/phy_tx_detrx_lpbk ,\usb3_top/phy_tx_elecidle ,\usb3_top/phy_rx_elecidle ,\usb3_top/phy_phy_status ,\usb3_top/phy_pwrpresent ,\usb3_top/phy_tx_swing ,\usb3_top/phy_rate ,\usb3_top/attached ,\usb3_top/SerDes_Top_inst/USB3_2_PHY_Top_inst/serdes_astat_i_phy0[5] ,\usb3_top/SerDes_Top_inst/USB3_2_PHY_Top_inst/serdes_astat_i_phy1[5] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_active ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[63] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[62] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[61] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[60] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[59] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[58] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[57] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[56] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[55] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[54] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[53] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[52] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[51] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[50] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[49] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[48] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[47] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[46] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[45] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[44] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[43] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[42] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[41] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[40] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[39] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[38] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[37] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[36] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[35] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[34] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[33] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[32] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[31] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[30] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[29] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[28] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[27] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[26] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[25] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[24] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[23] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[22] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[21] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[20] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[19] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[18] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[17] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[16] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[15] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[14] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[13] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[12] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[11] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[10] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[9] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[8] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[7] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[6] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[5] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[4] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[3] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[2] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[1] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_data[0] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_datak[3] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_datak[2] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_datak[1] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/in_datak[0] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_active ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[63] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[62] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[61] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[60] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[59] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[58] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[57] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[56] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[55] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[54] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[53] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[52] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[51] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[50] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[49] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[48] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[47] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[46] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[45] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[44] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[43] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[42] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[41] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[40] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[39] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[38] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[37] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[36] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[35] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[34] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[33] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[32] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[31] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[30] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[29] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[28] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[27] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[26] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[25] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[24] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[23] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[22] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[21] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[20] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[19] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[18] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[17] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[16] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[15] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[14] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[13] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[12] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[11] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[10] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[9] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[8] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[7] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[6] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[5] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[4] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[3] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[2] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[1] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_data[0] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_datak[3] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_datak[2] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_datak[1] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/outp_datak[0] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/ltssm_exit_u0 ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3l/ltssm_enter_u0 ,\usb3_top/SerDes_Top_inst/USB3_2_PHY_Top_inst/Inst_usb3_2_phy/Inst_usb3_1_phy/Inst_upar_csr/state[3] ,\usb3_top/SerDes_Top_inst/USB3_2_PHY_Top_inst/Inst_usb3_2_phy/Inst_usb3_1_phy/Inst_upar_csr/state[2] ,\usb3_top/SerDes_Top_inst/USB3_2_PHY_Top_inst/Inst_usb3_2_phy/Inst_usb3_1_phy/Inst_upar_csr/state[1] ,\usb3_top/SerDes_Top_inst/USB3_2_PHY_Top_inst/Inst_usb3_2_phy/Inst_usb3_1_phy/Inst_upar_csr/state[0] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[7] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[6] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[5] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[4] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[3] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[2] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[1] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bmRequestType[0] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[7] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[6] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[5] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[4] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[3] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[2] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[1] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/bRequest[0] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[15] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[14] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[13] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[12] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[11] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[10] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[9] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[8] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[7] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[6] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[5] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[4] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[3] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[2] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[1] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wValue[0] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[15] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[14] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[13] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[12] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[11] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[10] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[9] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[8] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[7] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[6] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[5] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[4] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[3] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[2] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[1] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wIndex[0] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[15] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[14] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[13] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[12] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[11] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[10] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[9] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[8] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[7] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[6] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[5] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[4] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[3] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[2] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[1] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wLength[0] ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/request_active ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/wait_user_commit_request ,\usb3_top/USB3_2_Device_Controller_Top_inst/usb3_2_device_controller_inst/iu3r/request_commit }),
    .clk_i(pclk)
);

endmodule
