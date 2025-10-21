module detector(
    input wire clk,
    input wire reset,
    input wire data_in,
    output reg data_out
);

    reg [1:0] state;
    reg [1:0] new_state;

    parameter [1:0] st0 = 2'b00;
    parameter [1:0] st1 = 2'b01;
    parameter [1:0] st2 = 2'b10;
    parameter [1:0] st3 = 2'b11;

    always @(posedge clk) begin
        if (reset) begin
            state <= st0;
        end else begin
            state <= new_state;
        end
    end

    always @(state or data_in) begin
        case (state)
            st0: begin
                data_out = 0;

                if (data_in == 0)
                    new_state = st1;
                else 
                    new_state = st0;
            end
      
            st1: begin
	            data_out = 0;

                if (data_in == 0)
                    new_state = st2;
                else 
                    new_state = st0;
            end

            st2: begin
                data_out = 0;

                if (data_in == 0)
                    new_state = st3;
                else 
                    new_state = st0;
            end

            st3: begin
                if (data_in == 1) begin
                    data_out = 1;
                    new_state = st0;
                end else begin
                    data_out = 0;
                    new_state = st3;
                end
            end
        endcase
    end
endmodule

module detector_tb;

    reg clock;
    reg reset;
    reg data;
    wire result;

    parameter t1 = 10;
    parameter t2 = 2 * t1;
	parameter input_data = 64'b0000000100100011010001010110011110001001101010111100110111101111;

    integer i;

    // Instantiate the detector module
    detector uut (
        .clk(clock),
        .reset(reset),
        .data_in(data),
        .data_out(result)
    );

    // Clock generation
    initial begin
        clock = 0;
        forever #t1 clock = ~clock;
    end

    // Apply the reset signal
    initial begin
        reset = 1'b1;
        #t2 reset = 1'b0;
    end

    // Apply the input data
	initial begin
        for (i = 64; i >= 0; i = i - 1) begin
            #t2; data = input_data[i];
        end
    end

endmodule
