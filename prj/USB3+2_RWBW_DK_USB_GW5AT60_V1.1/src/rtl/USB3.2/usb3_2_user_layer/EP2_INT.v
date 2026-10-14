module EP2_INT
(
	 input wire clk 
	,input wire rst_n
	
   ,input wire 	   host_requests_data_from_endpt  
	
   // ep2 IN  
   ,output  reg        transfer_in_mem_wr              
   ,output  reg [7:0]  transfer_in_mem_wr_mask       
   ,output  reg [13:0] transfer_in_mem_wr_addr       	
   ,output  reg [63:0] transfer_in_mem_wr_data       		 	
   ,output  reg        transfer_in_mem_commit        		
   ,output  reg [16:0] transfer_in_mem_commit_len    	
   ,input   wire       transfer_in_mem_ready         
   ,input   wire       transfer_in_done  
   ,input   wire       transfer_in_mem_empty
   
);

localparam ST_W             = 2    ;
localparam ST_IDLE          = 2'd0 ;
localparam ST_PAYLOAD_WR    = 2'd1 ;
localparam ST_PAYLOAD_CMT   = 2'd2 ;
reg  [ST_W - 1 : 0 ] state ; 
reg [15:0] rd_pt ;

localparam PAYLOAD_LEN = 16'd10 ;
localparam SERIAL_STATE = 8'h20 ;

wire  [63:0] SerialState_noti [0:1] ;
wire  [63:0] payload_data ;

always @ ( posedge clk or negedge rst_n ) begin
   if (!rst_n) begin
      state <= ST_IDLE ;
   end
   else begin
      case ( state ) 
      ST_IDLE:begin
         if ( transfer_in_mem_ready && host_requests_data_from_endpt && transfer_in_mem_empty ) begin
            state <=  ST_PAYLOAD_WR  ;
            rd_pt <= 0 ;
         end
         else begin
            state <= state ;
            rd_pt <= 0 ;
         end
      end
      ST_PAYLOAD_WR: begin
         if ( rd_pt + 1 >= PAYLOAD_LEN[15:3] + (|PAYLOAD_LEN[2:0]) ) begin
            state <= ST_PAYLOAD_CMT ;
            rd_pt <= 0 ; 
         end
         else begin
            state <= state ;
            rd_pt <= rd_pt + 1 ;         
         end
      end
      ST_PAYLOAD_CMT: begin
         state <= ST_IDLE ;
         rd_pt <= 0 ;
      end
      default:;
      endcase 
   end
end



assign SerialState_noti [0] = {16'd2,16'b0,16'b0,SERIAL_STATE,8'b10100001} ;
assign SerialState_noti [1] = {16'd0,16'd0} ;

assign payload_data = SerialState_noti [rd_pt] ;


always @ ( posedge clk or negedge rst_n ) begin
   if (!rst_n) begin
      transfer_in_mem_wr           <= 0 ;       
      transfer_in_mem_wr_mask      <= 0 ; 
      transfer_in_mem_wr_addr      <= 0 ; 	
      transfer_in_mem_wr_data      <= 0 ; 		 	
      transfer_in_mem_commit       <= 0 ; 		
      transfer_in_mem_commit_len   <= 0 ;      
   end
   else if ( state == ST_PAYLOAD_WR ) begin
      transfer_in_mem_wr           <= 1 ;       
      transfer_in_mem_wr_mask      <= 0 ; 
      transfer_in_mem_wr_addr      <= rd_pt ; 	
      transfer_in_mem_wr_data      <= payload_data ; 		 	
      transfer_in_mem_commit       <= 0 ; 		
      transfer_in_mem_commit_len   <= 0 ;     
   end
   else if ( state == ST_PAYLOAD_CMT ) begin
      transfer_in_mem_wr           <= 0 ;       
      transfer_in_mem_wr_mask      <= 0 ; 
      transfer_in_mem_wr_addr      <= 0 ; 	
      transfer_in_mem_wr_data      <= 0 ; 		 	
      transfer_in_mem_commit       <= 1 ; 		
      transfer_in_mem_commit_len   <= PAYLOAD_LEN ;    
   end
   else begin
      transfer_in_mem_wr           <= 0 ;       
      transfer_in_mem_wr_mask      <= 0 ; 
      transfer_in_mem_wr_addr      <= 0 ; 	
      transfer_in_mem_wr_data      <= 0 ; 		 	
      transfer_in_mem_commit       <= 0 ; 		
      transfer_in_mem_commit_len   <= 0 ;     
   end
end


endmodule
