// dff component
module dff (
    input wire clk, 
    input wire d, 
    input wire reset,
    output reg q, 
    output reg q_not
);

    always @(negedge clk or reset) begin
        if (reset) begin
            q = 0;
            q_not = 1;
        end else begin
            q <= d;
				q_not <= ~d;
        end
    end

endmodule

// dff testbench component
module dff_tb;
    reg clk, d, reset; 
    wire q, q_not;

    dff dff1 (.clk(clk), .d(d), .reset(reset), .q(q), .q_not(q_not));

    initial begin
        // initialize the signals
        clk = 0;
        reset = 1;
        d = 0;

        #25 reset <= 0;
        #30 d <= 1;
        #40 d <= 0;
end

    // clock generation
    always #10 clk <= ~clk;

endmodule