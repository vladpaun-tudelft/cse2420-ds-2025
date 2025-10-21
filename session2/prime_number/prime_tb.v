module prime_tb;
	reg b0t;
	reg b1t;
	reg b2t;
	reg b3t;
	wire prime_out;
	
	prime dut (
		.b0(b0t),
		.b1(b1t),
		.b2(b2t),
		.b3(b3t),
		.prime_out(prime_out)
	);

	initial begin
		b0t = 0; b1t = 0; b2t = 0; b3t = 0;
	
		#50 b3t <= 1;
		#50 b3t <= 0; b2t <= 1;
		#50 b3t <= 1;
		#50 b3t <= 0; b2t <= 0; b1t <= 1;
		#50 b3t <= 1;
		#50 b3t <= 0; b2t <= 1;
		#50 b3t <= 1;
		#50 b3t <= 0; b2t <= 0; b1t <= 0; b0t <= 1;
		#50 b3t <= 1;
		#50 b3t <= 0; b2t <= 1;
		#50 b3t <= 1;
		#50 b3t <= 0; b2t <= 0; b1t <= 1;
		#50 b3t <= 1;
		#50 b3t <= 0; b2t <= 1;
		#50 b3t <= 1;
		#50;b3t <= 0; b2t <= 0; b1t <= 0; b0t <= 0;
	end
endmodule
