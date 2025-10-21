module encoder_decoder_tb;
	reg i0_t, i1_t, i2_t, i3_t;
	wire x0_t, x1_t, x2_t, x3_t, x4_t;
	wire x0_out, x1_out, x2_out, x3_out, valid;

  	encoder encoder (
    		.i0(i0_t),
    		.i1(i1_t),
    		.i2(i2_t),
    		.i3(i3_t),
    		.x0(x0_t),
    		.x1(x1_t),
    		.x2(x2_t),
    		.x3(x3_t),
    		.x4(x4_t)
  	);
  	decoder decoder (
    		.i0(x0_t),
    		.i1(x1_t),
    		.i2(x2_t),
    		.i3(x3_t),
    		.i4(x4_t),
    		.x0(x0_out),
    		.x1(x1_out),
    		.x2(x2_out),
    		.x3(x3_out),
    		.V(valid)
  	);

	initial begin
		i0_t = 0; i1_t = 0; i2_t = 0; i3_t = 0;

		#50 i3_t <= 1;
		#50 i3_t <= 0; i2_t <= 1;
		#50 i3_t <= 1;
		#50 i3_t <= 0; i2_t <= 0; i1_t <= 1;
		#50 i3_t <= 1;
		#50 i3_t <= 0; i2_t <= 1;
		#50 i3_t <= 1;
		#50 i3_t <= 0; i2_t <= 0; i1_t <= 0; i0_t <= 1;
		#50 i3_t <= 1;
		#50 i3_t <= 0; i2_t <= 1;
		#50 i3_t <= 1;
		#50 i3_t <= 0; i2_t <= 0; i1_t <= 1;
		#50 i3_t <= 1;
		#50 i3_t <= 0; i2_t <= 1;
		#50 i3_t <= 1;
		#50 i3_t <= 0; i2_t <= 0; i1_t <= 0; i0_t <= 0;
	end
endmodule

