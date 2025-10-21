module bcd2segm (
	input logic [3:0] bcd_in,
	output logic [6:0] segm_out
);
    	always @(*) begin
        	case (bcd_in)
            		4'b0000:  segm_out = 7'b1000000;
            		4'b0001:  segm_out = 7'b1111001;
            		4'b0010:  segm_out = 7'b0100100;
            		4'b0011:  segm_out = 7'b0110000;
            		4'b0100:  segm_out = 7'b0011001;
            		4'b0101:  segm_out = 7'b0010010;
            		4'b0110:  segm_out = 7'b0000010;
            		4'b0111:  segm_out = 7'b1111000;
            		4'b1000:  segm_out = 7'b0000000;
            		4'b1001:  segm_out = 7'b0010000;
            		default:  segm_out = 7'b1111111; 
        	endcase
    	end

endmodule
