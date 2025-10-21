module reaction (
    input logic start, 
    input logic stop,
    input logic clk,
    output logic led,
    output logic [6:0] seg0, 
    output logic [6:0] seg1
);

    logic cntr_rst;
    logic ena;
    logic [3:0] bcd0; 
    logic [3:0] bcd1;
    logic delay_rst; 
    logic delay_rdy;
    logic start_inv;
    logic stop_inv;

    assign start_inv = ~start;
    assign stop_inv = ~stop;
    assign led = ~ena;
	

    bcd_teller lbl1 (
        .clk(clk),
        .res(cntr_rst),
        .ena(ena),
        .bcd0(bcd0),
        .bcd1(bcd1)
    );

    bcd2segm lbl2 (
        .bcd_in(bcd0),
        .segm_out(seg0)
    );

    bcd2segm lbl3 (
        .bcd_in(bcd1),
        .segm_out(seg1)
    );

    delay_cntr lbl4 (
        .clk(clk),
        .reset(delay_rst),
        .delay_done(delay_rdy)
    );

    reaction_fsm lbl5 (
        .clk(clk),
        .start(start_inv),
        .stop(stop_inv),
        .delay_rdy(delay_rdy),
        .delay_rst(delay_rst),
        .done(ena),
        .cntr_rst(cntr_rst)
    );

endmodule

