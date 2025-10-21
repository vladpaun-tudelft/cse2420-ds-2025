module delay_cntr (
   	input logic clk,
    	input logic reset,
    	output logic delay_done
);

      logic [8:0] cnt;

    	always @(posedge clk or posedge reset) begin
        	if (reset) 
            		 cnt <= 9'd0;
        	 else if (cnt == 9'd511) 
            		  cnt <= 9'd0;
        	 else 
            		 cnt <= cnt + 1;
			end
		always_comb begin	
        	 if (cnt >= 9'd256) 
            		 delay_done <= 1;
        	 else 
            		 delay_done <= 0;
       end
endmodule
