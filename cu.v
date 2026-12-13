module control_unit (
    input clk,
    input reset,
    output [3:0] count,
    output [15:0] control
);

    counter_4bit C1(clk, reset, count);

    decoder_4x16 D1(count, control);

endmodule
