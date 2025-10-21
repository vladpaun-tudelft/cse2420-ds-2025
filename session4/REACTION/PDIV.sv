module pdiv (
   	input logic clk,
    	output logic p100hz
);

   logic [19:0] nbr;
	
    	always @(posedge clk) begin
		 nbr <= nbr + 1;
        	if (nbr < 20'd250000) 
            		 p100hz <= 0;
       		 else if (nbr >= 20'd500000)begin 
            		 nbr <= 20'd0;
            		 p100hz <= 0;
				 end
        	         else begin
            		 p100hz <= 1;
        	         end
        	   end
		
endmodule

