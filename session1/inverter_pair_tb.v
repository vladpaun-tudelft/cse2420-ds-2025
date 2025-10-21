module inverter_pair_tb;
	reg xt;
	wire yt;

	reg x_beh_t;
	wire y_beh_t;
	
	inverter_pair i1 (
		.x(xt),
		.y(yt)
	);

	inverter_pair_beh i2 (
		.x(x_beh_t),
		.y(y_beh_t)
	);

	initial begin
		xt = 0; x_beh_t = 0;
		
		#50 xt <= 1; x_beh_t <= 1;
		#50 xt <= 0; x_beh_t <= 0;
	end
endmodule
