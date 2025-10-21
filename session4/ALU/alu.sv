module ALU (
	input logic signed [7:0] A, B,               
	input logic [3:0] sel,
    	output logic zero, 
    	output logic oflw,
	output logic signed [7:0] result
);
	parameter [3:0] no_op = 4'b0000;
	parameter [3:0] AandB = 4'b0001;
	parameter [3:0] AxorB = 4'b0010;
	parameter [3:0] AnorB = 4'b0100;
	parameter [3:0] AaddB = 4'b1000;
	parameter [3:0] AxnorB = 4'b1001;
	parameter [3:0] AsubB = 4'b1010;

	logic [7:0] t_result;
	
    	function det_zero;
		input [7:0] inval;
        	begin
            		if (inval == 8'b00000000) begin
                		 det_zero = 1;
            		end else begin
                		 det_zero = 0;
        		end
		end
    	endfunction

    	always @(*) begin
        	case (sel)
            		no_op: begin
                		t_result = 8'b00000000;
                		oflw = 0;
                		zero = det_zero(t_result);
            		end
            		AandB: begin
                		t_result = A & B;
                		oflw = 0;
                		zero = det_zero(t_result);
            		end
            		AxorB: begin
                		t_result = A ^ B;
                		oflw = 0;
                		zero= det_zero(t_result);
            		end
            		AnorB: begin
                		t_result = ~(A | B);
                		oflw = 0;
                		zero = det_zero(t_result);
            		end
            		AaddB: begin
				 t_result =   (A) +   (B); // This is signed(A) + signed(B)
				if ((A[7] ^ B[7] == 0) && (t_result[7] != A[7])) 
					oflw = 1;
				 else 
					oflw = 0;
				
                		zero = det_zero(t_result);
            		end
            		default: begin
                		t_result = 8'bXXXXXXXX;
                		oflw = 1'bx;
                		zero= 1'bx;
            		end
        	endcase
    	end
   	assign result = t_result;
endmodule
