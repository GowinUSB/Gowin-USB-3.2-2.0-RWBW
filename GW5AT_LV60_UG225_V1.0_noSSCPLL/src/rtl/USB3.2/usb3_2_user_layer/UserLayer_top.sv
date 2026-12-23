module UserLayer_top 
(

	 input wire pclk 
	,input wire phy_resetn
	
	,input wire 	   warm_or_hot_reset				
	,input wire 	   host_requests_data_from_endpt[0:15]   
	,input wire		   itp_received
	

	// requests
	,input wire			   request_active 	
	,input wire	[7:0]	   bmRequestType	
	,input wire	[7:0]	   bRequest		
	,input wire	[15:0]	wValue			
	,input wire	[15:0]	wIndex			
	,input wire	[15:0]	wLength	
	,input wire				wait_user_commit_request
	,output  wire        request_commit     

	//IN  
   ,output  wire        transfer_in_mem_wr          [0:15]    
   ,output  wire [7:0]  transfer_in_mem_wr_mask     [0:15]  
   ,output  wire [13:0] transfer_in_mem_wr_addr     [0:15]  	
   ,output  wire [63:0] transfer_in_mem_wr_data     [0:15]  		 	
   ,output  wire        transfer_in_mem_commit      [0:15]  		
   ,output  wire [16:0] transfer_in_mem_commit_len  [0:15]  	
   ,input   wire        transfer_in_mem_ready       [0:15]  
   ,input   wire        transfer_in_done            [0:15]
   ,input   wire        transfer_in_mem_empty       [0:15]

	//OUT	
	
   ,input   wire        transfer_out_mem_has_data   [0:15]    
   ,input   wire [16:0] transfer_out_mem_len        [0:15] 
   ,output  wire [13:0] transfer_out_mem_rd_addr    [0:15] 
   ,input   wire [63:0] transfer_out_mem_rd_data    [0:15] 
   ,output  wire        transfer_out_mem_clr        [0:15]   
 



);

wire 	 [7:0] 		current_config_value 		;
wire	 			   set_interface				;
wire	 [15:0]		set_interface_num           ;
wire	 [15:0]  	set_interface_alt_setting   ;



ControlTransfer ControlTransfer_inst
(
	.clk 	(pclk)
	,.rst_n (phy_resetn)

	// requests
	,.request_active 	         (request_active	       )	
	,.bmRequestType	         (bmRequestType           )
	,.bRequest		            (bRequest		          )
	,.wValue			            (wValue			          )
	,.wIndex			            (wIndex			          )
	,.wLength	               (wLength	                )
	,.wait_user_commit_request (wait_user_commit_request)
	,.request_commit           (request_commit          )  

	// ep0 IN  
   ,.transfer_in_mem_wr                (transfer_in_mem_wr        [0]) //output          
   ,.transfer_in_mem_wr_mask           (transfer_in_mem_wr_mask   [0]) //output  [7:0]  
   ,.transfer_in_mem_wr_addr       	   (transfer_in_mem_wr_addr   [0]) //output  [13:0] 
   ,.transfer_in_mem_wr_data       		(transfer_in_mem_wr_data   [0]) //output  [63:0]  	
   ,.transfer_in_mem_commit        		(transfer_in_mem_commit    [0]) //output         
   ,.transfer_in_mem_commit_len    	   (transfer_in_mem_commit_len[0]) //output  [15:0] 
   ,.transfer_in_mem_ready             (transfer_in_mem_ready     [0]) //input          
   ,.transfer_in_done                  (transfer_in_done          [0]) //input          
   
	// ep0 OUT	
   ,.transfer_out_mem_has_data         (transfer_out_mem_has_data [0]) //input             
   ,.transfer_out_mem_len              (transfer_out_mem_len      [0]) //input    [15:0] 
   ,.transfer_out_mem_rd_addr          (transfer_out_mem_rd_addr  [0]) //output   [13:0] 
   ,.transfer_out_mem_rd_data          (transfer_out_mem_rd_data  [0]) //input    [63:0] 
   ,.transfer_out_mem_clr              (transfer_out_mem_clr      [0]) //output          

	,.current_config_value 		   (current_config_value      )
	,.set_interface				   (set_interface			      )
	,.set_interface_num           (set_interface_num         )
	,.set_interface_alt_setting   (set_interface_alt_setting )
		
	
	
);

EP1_loopback EP1_loopback_inst
(
      
	 .clk          (pclk) //input 
	,.rst_n        (phy_resetn) //input 
   
	// ep1 IN  
   ,.transfer_in_mem_wr           (transfer_in_mem_wr        [1]) //output                
   ,.transfer_in_mem_wr_mask      (transfer_in_mem_wr_mask   [1]) //output  [7:0]   
   ,.transfer_in_mem_wr_addr      (transfer_in_mem_wr_addr   [1]) //output  [13:0]  	
   ,.transfer_in_mem_wr_data      (transfer_in_mem_wr_data   [1]) //output  [31:0]  		 	
   ,.transfer_in_mem_commit       (transfer_in_mem_commit    [1]) //output          		
   ,.transfer_in_mem_commit_len   (transfer_in_mem_commit_len[1]) //output  [15:0]  	
   ,.transfer_in_mem_ready        (transfer_in_mem_ready     [1]) //input           
   ,.transfer_in_done             (transfer_in_done          [1]) //input          
   
	// ep1 OUT	
   ,.transfer_out_mem_has_data    (transfer_out_mem_has_data[1]) //input              
   ,.transfer_out_mem_len         (transfer_out_mem_len     [1]) //input   [15:0] 
   ,.transfer_out_mem_rd_addr     (transfer_out_mem_rd_addr [1]) //output  [13:0] 
   ,.transfer_out_mem_rd_data     (transfer_out_mem_rd_data [1]) //input   [31:0] 
   ,.transfer_out_mem_clr         (transfer_out_mem_clr     [1]) //output         


);

/* EP2_INT EP2_INT_inst
(
	 .clk       (pclk) //input  
	,.rst_n     (phy_resetn) //input  
	
   ,.host_requests_data_from_endpt (host_requests_data_from_endpt[2]) //input 	   
	
   // ep2 IN  
   ,.transfer_in_mem_wr             (transfer_in_mem_wr        [2]) //output                 
   ,.transfer_in_mem_wr_mask        (transfer_in_mem_wr_mask   [2]) //output  [3:0]  
   ,.transfer_in_mem_wr_addr       	(transfer_in_mem_wr_addr   [2]) //output  [13:0] 
   ,.transfer_in_mem_wr_data       	(transfer_in_mem_wr_data   [2]) //output  [31:0] 	 	
   ,.transfer_in_mem_commit        	(transfer_in_mem_commit    [2]) //output         	
   ,.transfer_in_mem_commit_len    	(transfer_in_mem_commit_len[2]) //output  [15:0] 
   ,.transfer_in_mem_ready          (transfer_in_mem_ready     [2]) //input          
   ,.transfer_in_done               (transfer_in_done          [2]) //input          
   ,.transfer_in_mem_empty          (transfer_in_mem_empty     [2]) //input          
   
);
 */
 EP2_speed EP2_speed_inst
(
    .clk                          (pclk                         ) //input
   ,.rst_n                        (phy_resetn                   ) //input
    // ep2 IN  
   ,.transfer_in_mem_wr           (transfer_in_mem_wr        [2]) //output
   ,.transfer_in_mem_wr_mask      (transfer_in_mem_wr_mask   [2]) //output  [3:0]
   ,.transfer_in_mem_wr_addr      (transfer_in_mem_wr_addr   [2]) //output  [13:0]
   ,.transfer_in_mem_wr_data      (transfer_in_mem_wr_data   [2]) //output  [31:0]
   ,.transfer_in_mem_commit       (transfer_in_mem_commit    [2]) //output
   ,.transfer_in_mem_commit_len   (transfer_in_mem_commit_len[2]) //output  [15:0]
   ,.transfer_in_mem_ready        (transfer_in_mem_ready     [2]) //input
   ,.transfer_in_done             (transfer_in_done          [2]) //input
    // ep2 OUT
   ,.transfer_out_mem_has_data    (transfer_out_mem_has_data[2]) //input
   ,.transfer_out_mem_len         (transfer_out_mem_len     [2]) //input   [15:0]
   ,.transfer_out_mem_rd_addr     (transfer_out_mem_rd_addr [2]) //output  [13:0]
   ,.transfer_out_mem_rd_data     (transfer_out_mem_rd_data [2]) //input   [31:0]
   ,.transfer_out_mem_clr         (transfer_out_mem_clr     [2]) //output
); 




endmodule