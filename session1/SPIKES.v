module nand2 (
	input wire a1,
	input wire a2,
	output wire z
);
	assign #1 z = ~(a1 & a2);
endmodule

module spikes (
	input wire a,
	input wire b,
	output wire w,
	output wire x,
	output wire y,
	output wire z
);
    wire w1, x1, y1;

    nand2 nand1 (
        .a1(a),
        .a2(b),
        .z(w1)
    );

    nand2 nand2 (
        .a1(a),
        .a2(w1),
        .z(x1)
    );

    nand2 nand3 (
        .a1(w1),
        .a2(b),
        .z(y1)
    );

    nand2 nand4 (
        .a1(x1),
        .a2(y1),
        .z(z)
    );

    assign w = w1;
    assign x = x1;
    assign y = y1;

endmodule

module spikes_tb;

    reg at, bt;
    wire wt, xt, yt, zt;


    spikes dut (
        .a(at),
        .b(bt),
        .w(wt),
        .x(xt),
        .y(yt),
        .z(zt)
    );

    initial begin
        at = 0; bt = 0;

	#20 at <= 1;
	#50 bt <= 1;
	#50 at <= 0;
	#50 bt <= 0;
	#50 bt <= 1;
	#50 at <= 1;
	#50 bt <= 0;
	#50 at <= 0;
    end
endmodule
