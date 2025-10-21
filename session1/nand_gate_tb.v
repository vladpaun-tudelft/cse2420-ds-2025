module nand_gate_tb;

    reg at;
    reg bt;
    wire yt;

    nand_gate dut (
        .a(at),
        .b(bt),
        .y(yt)
    );

    initial begin
        at = 0; bt = 0;

        #50 at <= 1;
	#50 at <= 0; bt <= 1;
	#50 at <= 1;
	#50 at <= 0; bt <= 0;
    end

endmodule
