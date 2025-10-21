// nand gate component
module nand_gate (
	input a, b, 
	output y
);
    assign y = ~(a & b);
endmodule

// sr latch component
module sr_latch (
    input S, R,
    output Q, Q_not
);
    wire sig1, sig2;
	
    nand_gate nand1 (.a(S), .b(sig1), .y(sig2));
    nand_gate nand2 (.a(R), .b(sig2), .y(sig1));

    assign Q = sig2;
    assign Q_not = sig1;
endmodule

// sr latch testbench component
module sr_latch_tb;
    reg S, R;
    wire Q, Q_not;

    // Instantiate sr_latch
    sr_latch sr1 (.S(S), .R(R), .Q(Q), .Q_not(Q_not));

    initial begin
        // Initialize inputs
        S = 0;
        R = 0;

        #50; S <= 1;
        #50; S <= 0; R <= 1;
        #50; S <= 1;
        #50; S <= 0; R <= 0;
    end
endmodule
