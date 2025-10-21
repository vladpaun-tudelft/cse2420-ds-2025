// Extended full adder
module ex_fadder(
    input  a, b, sel, ci,
    output sum, co
);
    wire nb;
    wire s1;
    
    // Inverter for b
    inv lbl0 (.a(b), .y(nb));
    // assign #5 nb = ~b;
    
    // 2:1 MUX for selecting between b and ~b
    mux21 lbl1 (.a(b), .b(nb), .sel(sel), .y(s1));
    //assign #10 s1 = (sel) ? nb : b;
    
    // Full adder operation
    fadder lbl2 (.a(a), .b(s1), .ci(ci), .sum(sum), .co(co));
    
endmodule

// Eight bit adder
// 2's complement 8-bit adder/substractor
// A, B input operands
// f = 0 compute C = A+B
// f = 1 compute C = A-B
// o overflow flag
// z zero flag
// the sign flag is C(7)! 

module eight_bitadder(
    input [7:0] A,
    input [7:0] B,
    input f,
    inout [7:0] C,
    output o, z
);
    wire [7:0] CO;

    ex_fadder lbl1 (.a(A[0]), .b(B[0]), .sel(f), .ci(f), .sum(C[0]), .co(CO[0]));
    ex_fadder lbl2 (.a(A[1]), .b(B[1]), .sel(f), .ci(CO[0]), .sum(C[1]), .co(CO[1]));
    ex_fadder lbl3 (.a(A[2]), .b(B[2]), .sel(f), .ci(CO[1]), .sum(C[2]), .co(CO[2]));
    ex_fadder lbl4 (.a(A[3]), .b(B[3]), .sel(f), .ci(CO[2]), .sum(C[3]), .co(CO[3]));
    ex_fadder lbl5 (.a(A[4]), .b(B[4]), .sel(f), .ci(CO[3]), .sum(C[4]), .co(CO[4]));
    ex_fadder lbl6 (.a(A[5]), .b(B[5]), .sel(f), .ci(CO[4]), .sum(C[5]), .co(CO[5]));
    ex_fadder lbl7 (.a(A[6]), .b(B[6]), .sel(f), .ci(CO[5]), .sum(C[6]), .co(CO[6]));
    ex_fadder lbl8 (.a(A[7]), .b(B[7]), .sel(f), .ci(CO[6]), .sum(C[7]), .co(CO[7]));

    wire least_4;
    or_4 lbl9 (.a(C[0]), .b(C[1]), .c(C[2]), .d(C[3]), .y(least_4));
    wire all_8;
    or_5 lbl10 (.a(least_4), .b(C[4]), .c(C[5]), .d(C[6]), .e(C[7]), .y(all_8));

    inv lbl11 (.a(all_8), .y(z));

    xor_2 lbl12 (.a(CO[6]), .b(CO[7]), .y(o));
   
 
   

endmodule

// Add comp
// A, B, C input operands (8-bit 2's complement!)
// compute D = A - (B + C)
// gz = 1 if D > 0
// o overflow flag

module add_comp(
    input [7:0] A,
    input [7:0] B,
    input [7:0] C,
    output gz, o
);
    wire [7:0] BplusC;
    wire overflow1;
    wire zero1;

    eight_bitadder lbl1 (.A(B), .B(C), .f(1'b0), .C(BplusC), .o(overflow1), .z(zero1));
    
    wire [7:0] DminusBplusC;
    wire overflow2;
    wire zero2;

    eight_bitadder lbl2 (.A(A), .B(BplusC), .f(1'b1), .C(DminusBplusC), .o(overflow2), .z(zero2));

    or_2 lbl3 (.a(overflow1), .b(overflow2), .y(o));

    wire nsign, nz;
    inv   inv_sign (.a(DminusBplusC[7]), .y(nsign));
    inv   inv_zero (.a(zero2),           .y(nz));
    and_2 and_gz   (.a(nsign), .b(nz),   .y(gz));

	
	
endmodule

// Airco_comp
// Tin-(Tref+Td)
// Tref-(Tin+td)

module airco_comp(
    input [7:0] Tin,
    input [7:0] Tref,
    input [7:0] Td,
    output c0, c1
);

    wire gz1, gz2, o1, o2;

    add_comp add1 (.A(Tin), .B(Tref), .C(Td), .gz(gz1), .o(o1));
    add_comp add2(.A(Tref), .B(Tin), .C(Td), .gz(gz2), .o(o2));

    or_2 or1 (.a(gz1), .b(gz2), .y(c0));
    assign c1 = gz1;

    
    
endmodule

