module inverter(
	input a,
	output b
);
	assign #10 b = ~a;
endmodule

module inverter_pair (
	input wire x,
	output wire y
);
	wire connect;
	inverter inv1 (
		.a(x),
		.b(connect)
	);
	inverter inv2 (
		.a(connect),
		.b(y)
	);
endmodule

module inverter_pair_beh (
	input wire x,
	output wire y
);
	assign y = ~(~x);
endmodule