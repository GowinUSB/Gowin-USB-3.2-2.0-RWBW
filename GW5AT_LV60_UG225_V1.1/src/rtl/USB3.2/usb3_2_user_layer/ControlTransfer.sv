`timescale 1ns/1ns
`include "descriptors/USB3_2_desc_RWBW_params.vh"
module ControlTransfer 
(
	 input   logic 	      clk 
	,input   logic          rst_n

	// requests
	,input   logic			   request_active 	
	,input   logic	[7:0]	   bmRequestType	
	,input   logic	[7:0]	   bRequest		
	,input   logic	[15:0]	wValue			
	,input   logic	[15:0]	wIndex			
	,input   logic	[15:0]	wLength	
	,input   logic				wait_user_commit_request
	,output  logic          request_commit  
	   
	// ep0 IN  
   ,output  logic          transfer_in_mem_wr              
   ,output  logic [7:0]    transfer_in_mem_wr_mask       
   ,output  logic [13:0]   transfer_in_mem_wr_addr       	
   ,output  logic [63:0]   transfer_in_mem_wr_data       		 	
   ,output  logic          transfer_in_mem_commit        		
   ,output  logic [16:0]   transfer_in_mem_commit_len    	
   ,input   logic          transfer_in_mem_ready         
   ,input   logic          transfer_in_done            
   
	// ep0 OUT	
   ,input   logic          transfer_out_mem_has_data    
   ,input   logic [16:0]   transfer_out_mem_len        
   ,output  logic [13:0]   transfer_out_mem_rd_addr    
   ,input   logic [63:0]   transfer_out_mem_rd_data    
   ,output  logic          transfer_out_mem_clr        
 
	,output logic  [7:0]    current_config_value
	,output logic  		   set_interface
	,output logic  [15:0]   set_interface_num 
	,output logic  [15:0]   set_interface_alt_setting
)/*synthesis syn_ramstyle="block_ram"*/;

localparam ST_W                     =  4     ;
localparam ST_IDLE                  =  4'd0  ;
localparam ST_SETUP_STAGE           =  4'd1  ;
localparam ST_DATA_IN_STAGE         =  4'd2  ;
localparam ST_DATA_IN_STAGE_PREP    =  4'd3  ;
localparam ST_DATA_IN_STAGE_LEN_CAL =  4'd4  ;
localparam ST_DATA_IN_STAGE_COMMIT  =  4'd5  ;
localparam ST_DATA_OUT_STAGE        =  4'd6  ;
localparam ST_DATA_OUT_STAGE_PREP   =  4'd7  ;
localparam ST_DATA_OUT_STAGE_COMMIT =  4'd8  ;
localparam ST_CMT_REQ               =  4'd9  ;
logic [ST_W-1:0] state ;


localparam DIR_HOST_TO_DEVICE = 1'b0 ;
localparam DIR_DEVICE_TO_HOST = 1'b1 ;

localparam TYPE_STANDARD = 2'd0 ;
localparam TYPE_CLASS    = 2'd1 ;
localparam TYPE_VENDOR   = 2'd2 ;

localparam RECIPIENT_DEVICE 	= 5'd0 ;
localparam RECIPIENT_INTF	 	= 5'd1 ;
localparam RECIPIENT_ENDPT	   = 5'd2 ;

localparam GET_STATUS            = 8'd0  ;
localparam STANDARD_STATUS       = 8'h00 ;
localparam PTM_STATUS            = 8'h01 ;

localparam CLEAR_FEATURE            = 8'd1  ;
localparam SET_FEATURE              = 8'd3  ;
localparam ENDPOINT_HALT_FS         = 16'd0 ;
localparam FUNCTION_SUSPEND_FS      = 16'd0 ; 
localparam DEVICE_REMOTE_WAKEUP_FS  = 16'd1 ;
localparam TEST_MODE_FS             = 16'd2 ;
localparam b_hnp_enable_FS          = 16'd3 ;
localparam a_hnp_support_FS         = 16'd4 ;
localparam a_alt_hnp_support_FS     = 16'd5 ;
localparam WUSB_DEVICE_FS           = 16'd6 ;
localparam U1_ENABLE_FS             = 16'd48;
localparam U2_ENABLE_FS             = 16'd49;
localparam LTM_ENABLE_FS            = 16'd50;
localparam B3_NTF_HOST_REL_FS       = 16'd51;
localparam B3_RSP_ENABLE_FS         = 16'd52;
localparam LDM_ENABLE_FS            = 16'd53;

localparam SET_ADDRESS           = 8'd5  ;

localparam GET_DESCRIPTOR                                                  = 8'd6   ;
localparam DEVICE_DESCRIPTOR_TYPE                                          = 8'd1   ;
localparam CONFIGURATION_DESCRIPTOR_TYPE                                   = 8'd2   ;
localparam STRING_DESCRIPTOR_TYPE                                          = 8'd3   ;
localparam INTERFACE_DESCRIPTOR_TYPE                                       = 8'd4   ;
localparam ENDPOINT_DESCRIPTOR_TYPE                                        = 8'd5   ;
localparam INTERFACE_POWER_DESCRIPTOR_TYPE                                 = 8'd8   ;
localparam OTG_DESCRIPTOR_TYPE                                             = 8'd9   ;
localparam DEBUG_DESCRIPTOR_TYPE                                           = 8'd10  ;
localparam INTERFACE_ASSOCIATION_DESCRIPTOR_TYPE                           = 8'd11  ;
localparam BOS_DESCRIPTOR_TYPE                                             = 8'd15  ;
localparam DEVICE_CAPABILITY_DESCRIPTOR_TYPE                               = 8'd16  ;
localparam SUPERSPEED_USB_ENDPOINT_COMPANION_DESCRIPTOR_TYPE               = 8'd48  ;
localparam SUPERSPEEDPLUS_ISOCHRONOUS_ENDPOINT_COMPANION_DESCRIPTOR_TYPE   = 8'd49  ;

localparam SET_DESCRIPTOR        = 8'd7  ;
localparam GET_CONFIGURATION     = 8'd8  ;
localparam SET_CONFIGURATION     = 8'd9  ;
localparam GET_INTERFACE         = 8'd10 ;
localparam SET_INTERFACE         = 8'd11 ;
localparam SYNCH_FRAME           = 8'd12 ;
localparam SET_ENCRYPTION        = 8'd13 ;
localparam GET_ENCRYPTION        = 8'd14 ;
localparam SET_HANDSHAKE         = 8'd15 ;
localparam GET_HANDSHAKE         = 8'd16 ;
localparam SET_CONNECTION        = 8'd17 ;
localparam SET_SECURITY_DATA     = 8'd18 ;
localparam GET_SECURITY_DATA     = 8'd19 ;
localparam SET_WUSB_DATA         = 8'd20 ;
localparam LOOPBACK_DATA_WRITE   = 8'd21 ;
localparam LOOPBACK_DATA_READ    = 8'd22 ;
localparam SET_INTERFACE_DS      = 8'd23 ;
localparam SET_SEL               = 8'd48 ;
localparam SET_ISOCH_DELAY       = 8'd49 ;


localparam [7:0] SET_LINE_CODING = 8'h20 ;
localparam [7:0] GET_LINE_CODING = 8'h21 ;
localparam [7:0] SET_CTRL_LINE_STATE = 8'h22 ;

localparam [7:0] GET_COM_ID_0 = 8'h00 ;
localparam [7:0] GET_COM_ID_1 = 8'h01 ;

localparam BYTE = 8'b0 ;

typedef struct packed {
    logic [ 7:0] bmRequestType;
    logic [ 7:0] bRequest;
    logic [15:0] wValue;
    logic [15:0] wIndex;
    logic [15:0] wLength;
} usb_setup_pkt_t;

usb_setup_pkt_t setup_pkt_latch;

logic [47:0] route_word;
// 拼接顺序：[RequestType 8] + [Request 8]  + [wValue 16] + [wIndex 16]
assign route_word = {setup_pkt_latch.bmRequestType, setup_pkt_latch.bRequest, setup_pkt_latch.wValue , setup_pkt_latch.wIndex};



typedef enum logic [4:0] {
    CMD_IDLE
//=================== 标准类 =======================
   ,CMD_STD_GET_STATUS              // bRequest = 0x00  
   ,CMD_STD_CLEAR_FEATURE           // bRequest = 0x01
   ,CMD_STD_SET_FEATURE             // bRequest = 0x03
   ,CMD_STD_GET_DESC                // bRequest = 0x06
   ,CMD_STD_GET_CFG                 // bRequest = 0x08
   ,CMD_STD_SET_CFG                 // bRequest = 0x09
   ,CMD_STD_GET_INTF                // bRequest = 0x0A
   ,CMD_STD_SET_INTF                // bRequest = 0x0B
//usb3.0
   ,CMD_STD_SET_SEL                 // bRequest = 0x30
   ,CMD_STD_SET_ISOCH_DELAY         // bRequest = 0x31
//=================== 特定类 ======================
// Vendor Class
   ,CMD_VENDOR_GET_COM_ID
//UAC
   ,CMD_SET_SAM_FREQ
   ,CMD_GET_SAM_FREQ
   ,CMD_GET_SAM_FREQ_RANGE
   ,CMD_SET_MUTE
   ,CMD_GET_MUTE
   ,CMD_SET_VOL
   ,CMD_GET_VOL_CUR
   ,CMD_GET_VOL_MAX
   ,CMD_GET_VOL_MIN
   ,CMD_GET_VOL_RES
   ,CMD_GET_VOL_RANGE 
   ,CMD_GET_CLK_VALID
   ,CMD_GET_VAL_ALT_SET
// UMS
   ,CMD_UMS_GET_MAX_LUN 
// CDC
   ,CMD_CDC_GET_LINE_CODING
   ,CMD_CDC_SET_LINE_CODING
// DFU
   ,CMD_DFU_DETACH
   ,CMD_DFU_DNLOAD
   ,CMD_DFU_GETSTATUS //30
   ,CMD_DFU_CLRSTATUS //31
} active_cmd_e;


//========================================================================================================================================================================================================================================================================
// Overall Structure Description
//1) SETUP解析  
//2) 数据状态机（保留）
//3) 内部寄存 （标准+特定）
//4) 外部通信 （标准+特定）


logic [15:0] transfer_len ;
logic [15:0] transfer_in_len_cnt ;
logic [15:0] transfer_out_len_cnt ;
logic data_in_stage_end ;
logic data_out_stage_end ;
logic        transfer_out_mem_rd ;

logic [15:0] transfer_out_mem_len_latch ;

logic [15:0] transfer_len_mux_out ;

logic            transfer_out_data_val ;
logic [63:0]     transfer_out_data ;
logic [15-2:0]   transfer_out_data_pt ;

logic [7:0]  U1SEL ;
logic [7:0]  U1PEL ;
logic [15:0] U2SEL ;
logic [15:0] U2PEL ;

logic [15:0] Delay ;

logic u1_enable ;
logic u2_enable ;
logic remoke_wakeup ;
logic LTM_enable ;

logic self_powered = 1 ; 
logic function_remote_wakeup = 0 ; 
logic function_remote_wakeup_capable = 0 ;
logic [15:0] LDM_Link_Delay = 0 ;
logic LDM_enable = 0 ;
logic LDM_valid = 0 ;

logic [63:0] device_standard_status       ;
logic [63:0] interface_standard_status    ;
logic [63:0] endpoint_standard_status     ;
logic [63:0] endpoint_PTM_status          ; 
logic [7:0] configuration_value ;

logic [63:0] transfer_in_data_mux ;
logic [13:0] transfer_in_data_mux_rd_addr ;

logic Halt = 0 ;

integer i ;

//===================================================================================================================================================================================
// 1) SETUP解析   
//    解析外部IO输入，输出长度 + CMD
//====================================================================================================================================================================================
active_cmd_e active_cmd;
// logic        route_req_valid; // 标志该请求是否受支持,保留，似乎实际无用
logic [15:0] route_req_len;   // 查表得出的传输长度
// SETUP 命令解析
always_comb begin
   // default
   active_cmd           =    CMD_IDLE ;  

      unique casez (route_word)
//====================================== [标准请求] =============================================//
            //Get Descriptor  80 06 XX
            //备注：modelsim 似乎不支持 16'b?的写法
            {8'b1000_00??, GET_DESCRIPTOR, 16'h????, 16'h????} :                             active_cmd      = CMD_STD_GET_DESC;
            // Get Status (支持 Device, Interface, Endpoint)
            {8'b1000_00??, GET_STATUS, {8'h00, STANDARD_STATUS}, 16'h????} :                 active_cmd    = CMD_STD_GET_STATUS; 
            {8'b1000_00??, GET_STATUS, {8'h00, PTM_STATUS},      16'h????} :                 active_cmd    = CMD_STD_GET_STATUS; 

            //Set / Clear Feature (U1, U2, Wakeup, LTM)
            // Set Feature (device)
            {8'b0000_0000, SET_FEATURE, U1_ENABLE_FS,            16'h????},
            {8'b0000_0000, SET_FEATURE, U2_ENABLE_FS,            16'h????},
            {8'b0000_0000, SET_FEATURE, DEVICE_REMOTE_WAKEUP_FS, 16'h????},
            {8'b0000_0000, SET_FEATURE, LTM_ENABLE_FS,           16'h????} :                 active_cmd = CMD_STD_SET_FEATURE; 
            // Clear Feature (device)
            {8'b0000_0000, CLEAR_FEATURE, U1_ENABLE_FS,            16'h????},
            {8'b0000_0000, CLEAR_FEATURE, U2_ENABLE_FS,            16'h????},
            {8'b0000_0000, CLEAR_FEATURE, DEVICE_REMOTE_WAKEUP_FS, 16'h????},
            {8'b0000_0000, CLEAR_FEATURE, LTM_ENABLE_FS,           16'h????} :              active_cmd = CMD_STD_CLEAR_FEATURE; 
            //后续可以考虑加入 endpoint 以及 interface 的 SET/CLEAR FEATURE? 

            // Configuration (Get / Set)
            {8'b1000_0000, GET_CONFIGURATION, 16'h????, 16'h????} :                          active_cmd      = CMD_STD_GET_CFG;
            {8'b0000_0000, SET_CONFIGURATION, 16'h????, 16'h????} :                          active_cmd      = CMD_STD_SET_CFG;

            // Interface (Get / Set)
            {8'b1000_0001, GET_INTERFACE, 16'h????, 16'h????} :                              active_cmd      = CMD_STD_GET_INTF;

            {8'b0000_0001, SET_INTERFACE, 16'h????, 16'h????} :                              active_cmd      = CMD_STD_SET_INTF;

            // Set SEL
            {8'b0000_0000, SET_SEL, 16'h????, 16'h????} :                                    active_cmd      = CMD_STD_SET_SEL;

            // Set Isochronous Delay
            {8'b0000_0000, SET_ISOCH_DELAY, 16'h????, 16'h????} :                            active_cmd      = CMD_STD_SET_ISOCH_DELAY;


//====================================== [特定类请求] =============================================//
   // 处理 Windows 的获取 Compat ID 厂商请求
            {8'b1100_00??, GET_COM_ID_1, 16'h????, 16'h????} : active_cmd = CMD_VENDOR_GET_COM_ID;

   // ----------------------------------------------------------------
   // CDC 请求
   // ----------------------------------------------------------------
            // Get / Set Line Coding
            {8'hA1, GET_LINE_CODING, 16'h????, 16'h????} :                                   active_cmd      = CMD_CDC_GET_LINE_CODING;

            {8'h21, SET_LINE_CODING, 16'h????, 16'h????} :                                   active_cmd      = CMD_CDC_SET_LINE_CODING;


            default: begin
                active_cmd      = CMD_IDLE;
            end
      endcase
   // end
end

//拆分上下两者，目的是将 长度判断 与 48bit拼接字 隔离 ，优化时序

always_comb begin
   // 传输长度大部分时候都等效于 wLength
   // 除了 一堆描述符/UAC/UVC/DFU均存在特殊短包机制
   route_req_len = setup_pkt_latch.wLength;  
//====================================== [标准请求] =============================================//
   unique case (active_cmd)
      CMD_STD_GET_STATUS:      route_req_len = (setup_pkt_latch.wValue[7:0] == STANDARD_STATUS) ? 16'd2 : 16'd4;
      CMD_STD_GET_DESC: begin
         case (setup_pkt_latch.wValue[15:8])
            DEVICE_DESCRIPTOR_TYPE:        route_req_len = `DESCR_USB3_DEVICE_LEN;
            CONFIGURATION_DESCRIPTOR_TYPE: route_req_len = `DESCR_USB3_CONFIG_LEN;
            BOS_DESCRIPTOR_TYPE:           route_req_len = `DESCR_USB3_BOS_LEN;
            STRING_DESCRIPTOR_TYPE: begin
               case (setup_pkt_latch.wValue[7:0])
                  0: route_req_len = `DESCR_USB3_STR0_LEN;
                  1: route_req_len = `DESCR_USB3_STR1_LEN;
                  2: route_req_len = `DESCR_USB3_STR2_LEN;
                  // 3: route_req_len = `DESCR_USB3_STR3_LEN;
                  // 4: route_req_len = `DESCR_USB3_STR4_LEN;
                  // 5: route_req_len = `DESCR_USB3_STR5_LEN;
                  // 6: route_req_len = `DESCR_USB3_STR6_LEN;
                  238: route_req_len = `DESCR_USB3_MSFT_LEN;  
                  default: route_req_len = `DESCR_USB3_STR0_LEN; 
               endcase
            end
            default: ; 
         endcase
      end
      CMD_STD_GET_CFG:         route_req_len = 16'd1;
      CMD_STD_GET_INTF:        route_req_len = 16'd1;
//====================================== [特定类请求] =============================================//
   // Vendor Class 厂商自定义
      CMD_VENDOR_GET_COM_ID:   route_req_len = `DESCR_USB3_compatibleID_LEN;
   // ----------------------------------------------------------------
   // CDC 请求
   // ----------------------------------------------------------------
      CMD_CDC_GET_LINE_CODING: route_req_len = 16'd7;
      default: ; 
   endcase
end



//===================================================================================================================================================================================
// 2) 数据状态机（保留） 
//    原代码相关部分，尽量不做处理
//====================================================================================================================================================================================
always_ff @ ( posedge clk or negedge rst_n ) begin
   if ( !rst_n ) begin
      state <= ST_IDLE ;
      
      setup_pkt_latch.bmRequestType	<=  0 ; 
      setup_pkt_latch.bRequest		<=  0 ;
      setup_pkt_latch.wValue			<=  0 ;
      setup_pkt_latch.wIndex			<=  0 ;
      setup_pkt_latch.wLength	      <=  0 ;
               
      transfer_len                  <= 0 ;
         
      transfer_in_mem_wr            <= 0 ;
      transfer_in_mem_wr_mask       <= 0 ;
      transfer_in_mem_wr_addr       <= 0 ;
      transfer_in_mem_wr_data       <= 0 ;
      transfer_in_mem_commit        <= 0 ;
      transfer_in_mem_commit_len    <= 0 ;
      
      transfer_out_mem_rd           <= 0 ;
      transfer_out_mem_rd_addr      <= 0 ;
      transfer_out_mem_clr          <= 0 ;   

      request_commit <= 0 ;     
      
            
   end
   else begin
      case ( state ) 
      ST_IDLE:begin
         state                         <= ( request_active ) ?  ST_SETUP_STAGE : state ;
      if (request_active) begin
         setup_pkt_latch.bmRequestType <= bmRequestType;
         setup_pkt_latch.bRequest      <= bRequest;
         setup_pkt_latch.wValue        <= wValue;
         setup_pkt_latch.wIndex        <= wIndex;
         setup_pkt_latch.wLength       <= wLength;
      end 
      else begin
         setup_pkt_latch <= '0;
      end

         transfer_len                  <= 0 ;
            
         transfer_in_mem_wr            <= 0 ;
         transfer_in_mem_wr_mask       <= 0 ;
         transfer_in_mem_wr_addr       <= 0 ;
         transfer_in_mem_wr_data       <= 0 ;
         transfer_in_mem_commit        <= 0 ;
         transfer_in_mem_commit_len    <= 0 ;
         
         transfer_out_mem_rd           <= 0 ;
         transfer_out_mem_rd_addr      <= 0 ;
         transfer_out_mem_clr          <= 0 ;   

         request_commit <= 0 ;  
       
      end            

      ST_SETUP_STAGE: begin
         // if (route_req_valid) begin
         if ( active_cmd != CMD_IDLE ) begin
            request_commit <= 1;
            transfer_len   <= route_req_len; 
            state          <= ST_CMT_REQ;
         end 
         else begin
            // 遇到不支持的请求 (STALL?)
            request_commit <= 0;
            transfer_len   <= 0;
            state          <= ST_IDLE; 
         end
      end
      ST_CMT_REQ :begin
         request_commit <= 0 ;
         if ( !request_commit ) begin
            state <= ST_IDLE ;
         end
         else begin       
            state <= ( setup_pkt_latch.wLength != 0 && setup_pkt_latch.bmRequestType[7] == DIR_HOST_TO_DEVICE ) ? ST_DATA_OUT_STAGE_PREP    : 
                     ( setup_pkt_latch.wLength != 0 && setup_pkt_latch.bmRequestType[7] == DIR_DEVICE_TO_HOST ) ? ST_DATA_IN_STAGE_LEN_CAL  : 
                     ST_IDLE ;
         end
      end

   // ST_CMT_REQ :begin
   //       request_commit <= 0 ;
   //       if ( !request_commit ) begin
   //          state <= ST_IDLE ;
   //       end
   //       else begin       
   //          if ( setup_pkt_latch.wLength == 0 ) begin
   //             state <= ST_IDLE ;
   //             // 手动发 0 长度 IN 包作为状态应答
   //             // transfer_in_mem_commit <= 1; 
   //             // transfer_in_mem_commit_len <= 0;
   //          end
   //          else if ( setup_pkt_latch.bmRequestType[7] == DIR_HOST_TO_DEVICE ) begin
   //             state <= ST_DATA_OUT_STAGE_PREP ;
   //          end 
   //          else begin
   //             state <= ST_DATA_IN_STAGE_LEN_CAL ;
   //          end
   //       end
   //    end


      ST_DATA_IN_STAGE_LEN_CAL:begin
         state <= ST_DATA_IN_STAGE_PREP ;
      end
      ST_DATA_IN_STAGE_PREP:begin
         state <= ST_DATA_IN_STAGE ;
      end
      ST_DATA_IN_STAGE:begin
         state <= ( data_in_stage_end ) ? ST_DATA_IN_STAGE_COMMIT : state ;
         
      
         transfer_in_mem_wr            <= 1 ;
         transfer_in_mem_wr_mask       <= 0 ;
         transfer_in_mem_wr_addr       <= ( transfer_in_mem_wr ) ? transfer_in_mem_wr_addr + 1 : transfer_in_mem_wr_addr ;
         transfer_in_mem_wr_data       <= transfer_in_data_mux        ;
         transfer_in_mem_commit        <= 0 ;
         transfer_in_mem_commit_len    <= 0 ;   
         
      end
      ST_DATA_IN_STAGE_COMMIT:begin
         state <= ST_IDLE ;
         
         transfer_in_mem_wr            <= 0 ;
         transfer_in_mem_wr_mask       <= 0 ;
         transfer_in_mem_wr_addr       <= 0 ;
         transfer_in_mem_wr_data       <= 0 ;
         transfer_in_mem_commit        <= 1 ;
         transfer_in_mem_commit_len    <= transfer_len_mux_out ;
         
      end
      ST_DATA_OUT_STAGE_PREP:begin
         if ( transfer_out_mem_has_data ) begin
            state <= ST_DATA_OUT_STAGE ;         
         end
      end
      ST_DATA_OUT_STAGE: begin
         state <= ( transfer_out_mem_has_data && data_out_stage_end ) ? ST_DATA_OUT_STAGE_COMMIT : state ;
         
         transfer_out_mem_rd           <= ( transfer_out_mem_has_data ) ? 1                            :  transfer_out_mem_rd ;
         transfer_out_mem_rd_addr      <= ( transfer_out_mem_has_data ) ? transfer_out_mem_rd_addr + 1 :  transfer_out_mem_rd_addr ;
         transfer_out_mem_clr          <= 0 ;           
               
      end
      ST_DATA_OUT_STAGE_COMMIT: begin
         state <= ST_IDLE ;
         
         transfer_out_mem_rd           <= 0 ;
         transfer_out_mem_rd_addr      <= 0 ;
         transfer_out_mem_clr          <= 1 ;       

         // transfer_in_mem_commit_len    <= 0 ;   
         // transfer_in_mem_commit        <= 0 ;  
   //乆乆乆 针对SET_SAM 等含数据 0长度
      //    if ( active_cmd == CMD_SET_SAM /* 或者其他特定命令 */ ) begin
      //       transfer_in_mem_commit        <= 1 ; 
      //    end 
      //    else begin
      //       transfer_in_mem_commit        <= 0 ;  
      //    end
      end

      default:;
      endcase 
   end
end


//=================  状态机长度结算 + 结束标志  =============================
always_ff @ ( posedge clk or negedge rst_n ) begin
   if (!rst_n) begin
      transfer_in_len_cnt <= 0 ;
   end
   else if ( state == ST_DATA_IN_STAGE ) begin
      transfer_in_len_cnt <= transfer_in_len_cnt + 8 ;
   end
   else begin
      transfer_in_len_cnt <= 0 ;
   end
end

always_ff @ ( posedge clk or negedge rst_n ) begin
   if (!rst_n) begin
      transfer_out_len_cnt <= 0 ;
   end
   else if ( state == ST_DATA_OUT_STAGE  && transfer_out_mem_has_data ) begin
      transfer_out_len_cnt <= transfer_out_len_cnt + 8 ;
   end
   else begin
      transfer_out_len_cnt <= 0 ;
   end
end


always_ff @ ( posedge clk or negedge rst_n ) begin
   if (!rst_n) begin
      data_in_stage_end <= 0 ;
   end
   else if ( transfer_len_mux_out[15:3] == 0 ) begin
      data_in_stage_end <= 1 ;
   end
   else if ( state == ST_DATA_IN_STAGE && transfer_in_len_cnt + 8 + 8 >= transfer_len_mux_out ) begin
      data_in_stage_end <= 1 ;
   end
   else begin
      data_in_stage_end <= 0 ;
   end
end


always_ff @ ( posedge clk or negedge rst_n ) begin
   if (!rst_n) begin
      transfer_out_mem_len_latch <= 0 ;
   end
   else if ( state == ST_DATA_OUT_STAGE_PREP ) begin
      transfer_out_mem_len_latch <= transfer_out_mem_len ;
   end
end

always_ff @ ( posedge clk or negedge rst_n ) begin
   if (!rst_n) begin
      data_out_stage_end <= 0 ;
   end
   else if ( transfer_out_mem_has_data && !(|transfer_out_mem_len_latch[15:3]) ) begin
      data_out_stage_end <= 1 ;
   end
   else if ( transfer_out_mem_has_data && transfer_out_len_cnt + 8 >= transfer_out_mem_len_latch ) begin
      data_out_stage_end <= 1 ;
   end
   else begin
      data_out_stage_end <= 0 ;
   end
end
 

// Limit IN transfer length 
//assign transfer_len_mux_out = ( transfer_len < setup_pkt_latch.wLength ) ? transfer_len : setup_pkt_latch.wLength ;
always_ff @ ( posedge clk or negedge rst_n ) begin
   if (!rst_n) begin
      transfer_len_mux_out <= 0 ;
   end
   else begin
      transfer_len_mux_out <= ( transfer_len < setup_pkt_latch.wLength ) ? transfer_len : setup_pkt_latch.wLength ;
   end
end

// passing through data and its index of data_stage of OUT transfer 
always_ff @ ( posedge clk or negedge rst_n ) begin
   if (!rst_n) begin
      transfer_out_data_val <= 0 ;
      transfer_out_data     <= 0 ;
   end
   else if ( transfer_out_mem_rd ) begin
      transfer_out_data_val <= 1 ;
      transfer_out_data     <= transfer_out_mem_rd_data ;
   end
   else begin
      transfer_out_data_val <= 0 ;
      transfer_out_data     <= 0 ; 
   end
end

always_ff @ ( posedge clk or negedge rst_n ) begin
   if (!rst_n) begin
      transfer_out_data_pt <= 0 ;
   end
   else if ( transfer_out_data_val ) begin
      transfer_out_data_pt <= transfer_out_data_pt + 1 ;
   end
   else begin
      transfer_out_data_pt <= 0 ;
   end
end



//===================================================================================================================================================================================
// 数据处理部分
// 主机 OUT 数据 →   active_cmd == XXX && state == ST_SETUP_STAGE (存疑)
// 主机 IN  数据 →   active_cmd == XXX && transfer_out_data_val  
//===================================================================================================================================================================================
//===================================================================================================================================================================================
// 3) 内部寄存 (标准+特定) 
//    用于寄存 标准协议下 特性标志，
//            特定协议下 配置数据。
//====================================================================================================================================================================================


//====================================== [标准请求] =============================================//
// 0x01 GET_STATUS request response
assign device_standard_status    = { {7{BYTE}}, 3'b0, LTM_enable, u2_enable, u1_enable, remoke_wakeup, self_powered };              // Get Status request response
assign interface_standard_status = { {7{BYTE}}, 6'b0, function_remote_wakeup, function_remote_wakeup_capable };                     
assign endpoint_standard_status  = { {7{BYTE}}, 7'b0, Halt };                                                                       
assign endpoint_PTM_status       = { {4{BYTE}}, LDM_Link_Delay[15:8], LDM_Link_Delay[7:0], BYTE, 6'b0, LDM_valid, LDM_enable };     

// 0x01 Clear Feature request 
// 0x03 Set Feature request 
always_ff @ ( posedge clk or negedge rst_n ) begin
   if (!rst_n) begin
      u1_enable      <= 0 ;
      u2_enable      <= 0 ;
      remoke_wakeup  <= 0 ;
      LTM_enable     <= 0 ;
   end
   else if (state == ST_SETUP_STAGE ) begin
      if (active_cmd == CMD_STD_CLEAR_FEATURE) begin
         u1_enable       <= (setup_pkt_latch.wValue == U1_ENABLE_FS)              ? 0 : u1_enable;
         u2_enable       <= (setup_pkt_latch.wValue == U2_ENABLE_FS)              ? 0 : u2_enable;
         remoke_wakeup   <= (setup_pkt_latch.wValue == DEVICE_REMOTE_WAKEUP_FS)   ? 0 : remoke_wakeup;
         LTM_enable      <= (setup_pkt_latch.wValue == LTM_ENABLE_FS)             ? 0 : LTM_enable;      
      end
      else if (active_cmd == CMD_STD_SET_FEATURE) begin
         u1_enable       <= (setup_pkt_latch.wValue == U1_ENABLE_FS)              ? 1 : u1_enable;
         u2_enable       <= (setup_pkt_latch.wValue == U2_ENABLE_FS)              ? 1 : u2_enable;
         remoke_wakeup   <= (setup_pkt_latch.wValue == DEVICE_REMOTE_WAKEUP_FS)   ? 1 : remoke_wakeup;
         LTM_enable      <= (setup_pkt_latch.wValue == LTM_ENABLE_FS)             ? 1 : LTM_enable;      
      end
   end
end   

// 0x06 Get Descriptor request response
(* syn_ramstyle = "block_ram" *) logic [63:0] desc_rom [0:127]; // 根据实际总长度调整深度，改这个的时候留意下面rom_flat_addr的位数
initial begin
    $readmemh("./descriptors/USB3_2_desc_RWBW.dat", desc_rom);
end
logic [13:0] desc_base_addr;
always_ff @ (posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        desc_base_addr <= 0;
    end 
    else if (state == ST_SETUP_STAGE) begin
        if ( active_cmd == CMD_STD_GET_DESC ) begin
            case (setup_pkt_latch.wValue[15:8])
                DEVICE_DESCRIPTOR_TYPE:        desc_base_addr <= DEVICE_DESC_BASE;
                CONFIGURATION_DESCRIPTOR_TYPE: desc_base_addr <= CONFIG_DESC_BASE;
                BOS_DESCRIPTOR_TYPE:           desc_base_addr <= BOS_DESC_BASE;
                STRING_DESCRIPTOR_TYPE: begin
                    case (setup_pkt_latch.wValue[7:0])
                        0: desc_base_addr <= STR0_DESC_BASE;
                        1: desc_base_addr <= STR1_DESC_BASE;
                        2: desc_base_addr <= STR2_DESC_BASE;     
                        // 3: desc_base_addr <= STR3_DESC_BASE;          
                        // 4: desc_base_addr <= STR4_DESC_BASE;          
                        // 5: desc_base_addr <= STR5_DESC_BASE;          
                        // 6: desc_base_addr <= STR6_DESC_BASE;   
                        238: desc_base_addr <= STRMSFT_DESC_BASE;   
                        default: desc_base_addr <= STR0_DESC_BASE;     
                    endcase
                end
            endcase
        end
        else if (setup_pkt_latch.bmRequestType[6:5] == TYPE_VENDOR && (setup_pkt_latch.bRequest == GET_COM_ID_1)) begin
            desc_base_addr <= COMPAT_ID_DESC_BASE; 
        end
    end
end

// 0x08 Get Configuration request (直接赋值，可以改成assign)
// 0x09 Set Configuration request 
always_ff @ ( posedge clk or negedge rst_n ) begin
   if (!rst_n) begin
      configuration_value <= 0 ;
   end
   else if (  state == ST_SETUP_STAGE && active_cmd == CMD_STD_SET_CFG  ) begin
      configuration_value <= setup_pkt_latch.wValue[7:0] ;
   end   
end

// 0x0A Get Interface request 
// 0x0B Set Interface request
parameter   INTERFACE_NUM  =  3  ;
logic [7:0]  interface_alternate_setting     [0:INTERFACE_NUM-1];
always_ff @ ( posedge clk or negedge rst_n ) begin
   if (!rst_n) begin
      for (i = 0; i < INTERFACE_NUM; i = i + 1) begin
         interface_alternate_setting[i] <= 0 ;
      end
      set_interface                 <= 0 ;
      set_interface_num             <= 0 ;
      set_interface_alt_setting     <= 0 ;
   end
   else if (  state == ST_SETUP_STAGE && active_cmd == CMD_STD_SET_INTF ) begin
      if (setup_pkt_latch.wIndex < INTERFACE_NUM) begin
         interface_alternate_setting[setup_pkt_latch.wIndex] <= setup_pkt_latch.wValue[7:0] ;
      end
      set_interface                 <= 1 ;
      set_interface_num             <= setup_pkt_latch.wIndex ;
      set_interface_alt_setting     <= setup_pkt_latch.wValue  ;    
   end
   else begin
      set_interface                 <= 0 ;
   end
end

// 0x30 Set SEL request 
always_ff @ ( posedge clk or negedge rst_n ) begin
   if (!rst_n) begin
      U1SEL <= 0 ;
      U1PEL <= 0 ;
      U2SEL <= 0 ;
      U2PEL <= 0 ;
   end
   else if ( transfer_out_data_val && active_cmd == CMD_STD_SET_SEL) begin
      case ( transfer_out_data_pt ) 
      0: begin
         {U2PEL,U2SEL,U1PEL,U1SEL} <= transfer_out_data[(6*8-1)-:6*8] ;      
      end
      default:;
      endcase 
   end
end

// 0x31 Set Isochronous Delay request
always_ff @ ( posedge clk or negedge rst_n ) begin
   if (!rst_n) begin
      Delay <= 0 ;
   end
   else if ( state == ST_SETUP_STAGE && active_cmd == CMD_STD_SET_ISOCH_DELAY) begin
      Delay <= setup_pkt_latch.wValue ;
   end
end

//==================================== [特定类请求] ============================================//
   // ----------------------------------------------------------------
   // CDC 请求
   // ----------------------------------------------------------------
// Set Line Coding request 
logic [31:0] baud_rate;
logic [7:0] stop_bit;
logic [7:0] parity_type;
logic [7:0] data_bit;
always_ff @ ( posedge clk or negedge rst_n ) begin
   if ( !rst_n ) begin
      baud_rate   <= 32'd115200 ;
		stop_bit    <= 8'd0 ;
		parity_type <= 8'd0 ;
      data_bit    <= 8'd8 ;
   end
   else if ( transfer_out_data_val && active_cmd == CMD_CDC_SET_LINE_CODING ) begin
      case ( transfer_out_data_pt ) 
      0: begin
        {data_bit,parity_type,stop_bit,baud_rate}  <= transfer_out_data [(7*8-1)-:(7*8)]; 
      end
      default:;
      endcase       
   end
end


//===================================================================================================================================================================================
// 4) 外部通信 / IN 数据反馈 (标准+特定)
//    ST_DATA_IN_STAGE 状态时，将内部寄存数据输出到外部，供主机读取
//    260908 修改框架，确保能被综合成BRAM结构
//====================================================================================================================================================================================
// Mux transfer in data 
always_ff @ ( posedge clk or negedge rst_n ) begin
   if ( !rst_n ) begin
      transfer_in_data_mux_rd_addr <= 0 ;
   end 
   else begin
      transfer_in_data_mux_rd_addr <= ( state == ST_DATA_IN_STAGE || state ==  ST_DATA_IN_STAGE_PREP ) ? transfer_in_data_mux_rd_addr + 1 : 0 ; 
   end
end


// =====================================================================
//固定.dat部分，使用BRAM结构优化时序
// =====================================================================
wire  [8:0]    rom_flat_addr = desc_base_addr[8:0] + transfer_in_data_mux_rd_addr[8:0];

logic [63:0]   desc_rom_data_q;

always_ff @(posedge clk) begin
   //  desc_rom_data_q <= desc_rom[desc_base_addr + transfer_in_data_mux_rd_addr];
    desc_rom_data_q <= desc_rom[rom_flat_addr];
end




// 非固定数组部分
logic [63:0] transfer_in_other_data_q;
always_ff @ ( posedge clk ) begin
   case ( active_cmd ) 
//====================================== [标准请求] =============================================//
      CMD_STD_GET_STATUS: begin
         if (setup_pkt_latch.bmRequestType[4:0] == RECIPIENT_DEVICE) 
            transfer_in_other_data_q <= device_standard_status;
         else if (setup_pkt_latch.bmRequestType[4:0] == RECIPIENT_INTF) 
            transfer_in_other_data_q <= interface_standard_status;
         else if (setup_pkt_latch.wValue[7:0] == PTM_STATUS) 
            transfer_in_other_data_q <= endpoint_PTM_status;
         else 
            transfer_in_other_data_q <= endpoint_standard_status;
      end

// 描述符与厂商自定义 (依赖读地址递增)
      CMD_STD_GET_DESC, 
      CMD_VENDOR_GET_COM_ID: begin
         // transfer_in_other_data_q <= desc_rom[desc_base_addr + transfer_in_data_mux_rd_addr];
         transfer_in_other_data_q <= '0;
      end
      
      CMD_STD_GET_CFG: begin
         transfer_in_other_data_q <= { {7{BYTE}}, configuration_value };
      end

      CMD_STD_GET_INTF: begin
         if (setup_pkt_latch.wIndex < INTERFACE_NUM) 
            transfer_in_other_data_q <= { {7{BYTE}}, interface_alternate_setting[setup_pkt_latch.wIndex] };
         else 
            transfer_in_other_data_q <= 0;
      end

//260831  旧代码此处addr应改为wINdex，否则无论get interface N 都是指向 0
//transfer_in_other_data_q <= interface_alternate_setting_mem [setup_pkt_latch.wIndex] ;
//====================================== [特定类请求] =============================================//
   // ----------------------------------------------------------------
   // CDC 请求
   // ----------------------------------------------------------------
      CMD_CDC_GET_LINE_CODING: begin
         transfer_in_other_data_q <= {BYTE, data_bit, parity_type, stop_bit, baud_rate};
      end

      CMD_GET_VAL_ALT_SET: begin
         transfer_in_other_data_q <= { {7{BYTE}}, 8'h00 }; 
      end

      default : transfer_in_other_data_q <= 0 ;  
   endcase 
end

assign transfer_in_data_mux = (active_cmd == CMD_STD_GET_DESC || active_cmd == CMD_VENDOR_GET_COM_ID) 
                              ? desc_rom_data_q 
                              : transfer_in_other_data_q;


//======================= OTHER ==============================================
assign current_config_value = configuration_value ;



//==============================================================
//======Interface Setting ( UAC )
reg  [7:0]  interface0_alter , interface1_alter , interface2_alter ;
always_ff @ ( posedge clk or negedge rst_n ) begin
    if (!rst_n) begin
        interface0_alter <= 'd0;
        interface1_alter <= 'd0;
        interface2_alter <= 'd0;
    end
    else begin
        if (set_interface) begin
            if (set_interface_num == 0) begin
                interface0_alter <= interface_alternate_setting[0];
            end
            else if (set_interface_num == 1) begin
                interface1_alter <= interface_alternate_setting[1];
            end
            else if (set_interface_num == 2) begin
                interface2_alter <= interface_alternate_setting[2];
            end
        end
    end
end



endmodule 



