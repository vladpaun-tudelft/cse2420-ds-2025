module seven_segement_dec (
	input wire V,
	input wire i0,
	input wire i1,
	input wire i2,
	input wire i3,
	output reg [6:0] a
);
always @(*) begin
	a[0] = V &((!i0&i1&!i2&!i3) | (!i0&!i1&!i2&i3));
	a[1] = ~V |((!i0&i1&i2&!i3) | (!i0&i1&!i2&i3));
	a[2] = ~V |((!i0&!i1&i2&!i3));
	a[3] = V & ((!i0&i1&!i2&!i3) | (!i0&!i1&!i2&i3) | (!i0&i1&i2&i3));
	a[4] = V &((!i0&i1&!i2) | (!i1&!i2&i3) | (!i0&i3));
	a[5] = V &((!i0&!i1&i2) | (!i0&!i1&i3) | (!i0&i2&i3));
	a[6] = V &((!i0&i1&i2&i3) | (!i0&!i1&!i2));
	end
endmodule


