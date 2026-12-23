
`timescale 1ns/1ps

// Digital Controller - Task 01: Specify Logic
// Assumption: reset is synchronous and active-high.
// Output is registered on each rising edge.

module digital_controller (
    input  wire clk,
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output reg  output_y
);

    always @(posedge clk) begin
        if (reset)
            output_y <= 1'b0;
        else
            output_y <= enable & input_a & input_b;
    end

endmodule

