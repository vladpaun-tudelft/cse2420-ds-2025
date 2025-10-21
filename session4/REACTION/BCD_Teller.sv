module bcd_teller (
    	input logic clk, 
    	input logic res,
    	input logic ena,
        output logic [3:0] bcd0, 
        output logic [3:0] bcd1
);
        logic [3:0] tbcd0;
        logic [3:0] tbcd1;

    	always @(posedge clk or posedge res) begin
        	if (res) begin
            		tbcd0 <= 4'b0000;
            		tbcd1 <= 4'b0000;
        	end else if (ena) begin
            		if (tbcd0 == 4'b1001) begin
                		tbcd0 <= 4'b0000;
                		if (tbcd1 == 4'b1001) 
                    			tbcd1 <= 4'b0000;
                		 else 
                    		   tbcd1 <= tbcd1 + 1;
                		
            		end else 
                		      tbcd0 <= tbcd0 + 1;
            		
        	end
    	end
    	always @(*) begin
        	 bcd0 <= tbcd0;
        	 bcd1 <= tbcd1;
    	end
endmodule
