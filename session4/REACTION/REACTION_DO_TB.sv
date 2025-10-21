`timescale 1ms/1ms

module reaction_do_tb;
   	logic start;
	logic stop;
    	logic clk;
    	logic led;
    	logic [6:0] seg0;
    	logic [6:0] seg1;

    	reaction uut (
        	.start(start),
        	.stop(stop),
        	.clk(clk),
        	.led(led),
        	.seg0(seg0),
        	.seg1(seg1)
    	);

        always #5 clk = ~clk;

    	initial begin
		clk = 0;
        	start = 1;
        	stop = 1;
    	end
endmodule

