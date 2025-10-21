module seven_segement_dec (
	input wire b0,
	input wire b1,
	input wire b2,
	input wire b3,
	output reg [6:0] a
);

// ???
// Start your code here
	always @(*) begin
	a[0] = (!b0&b1&!b2&!b3) | (!b0&!b1&!b2&b3);
	a[1] = (!b0&b1&b2&!b3) | (!b0&b1&!b2&b3);
	a[2] = (!b0&!b1&b2&!b3);
	a[3] = (!b0&b1&!b2&!b3) | (!b0&!b1&!b2&b3) | (!b0&b1&b2&b3);
	a[4] = (!b0&b1&!b2) | (!b1&!b2&b3) | (!b0&b3);
	a[5] = (!b0&!b1&b2) | (!b0&!b1&b3) | (!b0&b2&b3);
	a[6] = (!b0&b1&b2&b3) | (!b0&!b1&!b2);
	end
endmodule
