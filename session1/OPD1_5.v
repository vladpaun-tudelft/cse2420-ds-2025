module inv (
	input wire a,
	output wire y
);
	assign y = ~a;
endmodule

module nand2 (
	input wire a,
	input wire b,
	output wire y
);
	assign y =~(a & b);
endmodule

module nand4 (
	input wire a,
	input wire b,
	input wire c,
	input wire d,
	output wire y
);
	assign y = ~(a & b & c & d);
endmodule

module xor_2 (
    	input  a,
    	input  b,
    	output reg y
);
    	always @(*) begin
        	if (a == b) begin
            		#10 y = 0;
        	end else begin
            		#10 y = 1;
        	end
    	end
endmodule

module opd1_5 (
	input wire a,
	input wire b,
	input wire c,
	output wire x,
	output wire y
);
// Declare the signals

	wire x_ab;
	xor_2 u_x1 (.a(a), .b(b), .y(x_ab));
	xor_2 u_x2 (.a(x_ab), .b(c), .y(x));
	
	wire nAB, nBC, nAC;
	nand2 u_ab (.a(a), .b(b), .y(nAB));
	nand2 u_bc (.a(b), .b(c), .y(nBC));
	nand2 u_ac (.a(a), .b(c), .y(nAC));
	
	nand4 u_y (.a(nAB), .b(nBC), .c(nAC), .d(1'b1), .y(y));

endmodule

module opd1_5_tb;

    reg at, bt, ct;
    wire xt, yt;

    opd1_5 dut (
        .a(at),
        .b(bt),
        .c(ct),
        .x(xt),
        .y(yt)
    );

   initial begin
        at = 0; bt = 0; ct = 0;
	
	#50 ct <= 1;
	#50 ct <= 0; bt <= 1;
	#50 ct <= 1;
	#50 ct <= 0; bt <= 0; at <= 1;
	#50 ct <= 1;
	#50 ct <= 0; bt <= 1;
	#50 ct <= 1;
	#50 ct <= 0; bt <= 0; at <= 0;
	
    end
endmodule
