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
	assign y = ~(a & b);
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

module opd1_4 (
    	input wire A,
    	input wire B,
    	input wire C,
    	input wire D,
    	output wire y
);
// Declare the signals
	wire nB, nBD, nC, nInter;
	
	inv invD (.a(C), .y(nC));
	nand2 nandBD (.a(B), .b(D), .y(nBD));
	nand4 nandInter (.a(1'b1), .b(A), .c(D), .d(nC), .y(nInter));
	nand2 nandFin (.a(nInter), .b(nBD), .y(y));
	
endmodule

module opd1_4_beh (
		input wire A,
		input wire B,
		input wire C,
		input wire D,
		output wire y
);
	assign y = ~((~A) & (~(B & C)) & (~D));
endmodule

module opd1_4_tb;

	reg at, bt, ct, dt;
    	wire yt;

    	opd1_4 dut (
        	.A(at),
        	.B(bt),
        	.C(ct),
        	.D(dt),
        	.y(yt)
    	);

    	initial begin
        	at = 0; bt = 0; ct = 0; dt = 0;
	
		#50 dt <= 1;
		#50 dt <= 0; ct <= 1;
		#50 dt <= 1;
		#50 dt <= 0; ct <= 0; bt <= 1;
		#50 dt <= 1;
		#50 dt <= 0; ct <= 1;
		#50 dt <= 1;
		#50 dt <= 0; ct <= 0; bt <= 0; at <= 1;
		#50 dt <= 1;
		#50 dt <= 0; ct <= 1;
		#50 dt <= 1;
		#50 dt <= 0; ct <= 0; bt <= 1;
		#50 dt <= 1;
		#50 dt <= 0; ct <= 1;
		#50 dt <= 1;
		#50 dt <= 0; ct <= 0; bt <= 0; at <= 0;
	
    	end
endmodule
