module reaction_fsm (
    	input logic clk,
    	input logic start,
    	input logic stop,
    	input logic delay_rdy,
    	output logic delay_rst,
    	output logic done,
    	output logic cntr_rst
);

    	parameter INIT = 2'b00;
    	parameter COUNT = 2'b01;
    	parameter HALT = 2'b10;

	logic [0:1] state, new_state;

    	always @(posedge clk) begin
        	 state <= new_state;
    	end

	always @(*) begin
        	case (state)
   			INIT: begin
                		 cntr_rst <= 1;
        			 delay_rst <= 0;
        			 done <= 0;
                		if (delay_rdy) begin
                    			 new_state <= COUNT;
                		end else begin
                    			 new_state <= INIT;
                		end
            		end

            		COUNT: begin
        			 delay_rst <= 0;
        			 cntr_rst <= 0;
                		 done <= 1;
                		if (stop) begin
                    			 new_state <= HALT;
               			end else begin
                    			 new_state <= COUNT;
                		end
            		end

            		HALT: begin
        			 done <= 0;
        			 cntr_rst <= 0;
                		 delay_rst <= 1;
                		if (start) begin
                    			 new_state <= INIT;
                		end else begin
                    			 new_state <= HALT;
                		end
            		end
        	endcase
    	end
endmodule

