`timescale 1ns/1ps
module tb_digital_controller;
    reg clk = 1'b0;
    reg reset, enable, input_a, input_b;
    wire output_y;

    digital_controller dut (
        .clk(clk), .reset(reset), .enable(enable),
        .input_a(input_a), .input_b(input_b), .output_y(output_y)
    );

    always #5 clk = ~clk;

    task apply_and_check;
        input r, e, a, b, expected;
        begin
            @(negedge clk);
            reset = r; enable = e; input_a = a; input_b = b;
            @(posedge clk);
            #1;
            if (output_y !== expected) begin
                $display("FAIL reset=%b enable=%b a=%b b=%b expected=%b observed=%b",
                         r, e, a, b, expected, output_y);
                $stop;
            end else begin
                $display("PASS reset=%b enable=%b a=%b b=%b output=%b",
                         r, e, a, b, output_y);
            end
        end
    endtask

    initial begin
        apply_and_check(0,0,0,0,0);
        apply_and_check(0,1,1,1,1);
        apply_and_check(1,1,1,1,0);
        apply_and_check(0,1,1,0,0);
        $display("All directed testbench cases passed.");
        $finish;
    end
endmodule
