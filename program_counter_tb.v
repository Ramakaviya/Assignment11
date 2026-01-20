`timescale 1ns/1ps

module program_counter_tb;

    reg clk;
    reg rst;
    reg pc_test;
    reg [31:0] pc_target;
    wire [31:0] pc;

    program_counter uut (
        .clk(clk),
        .rst(rst),
        .pc_test(pc_test),
        .pc_target(pc_target),
        .pc(pc)
    );

    always #5 clk = ~clk;

    initial begin
        // Initialize inputs
        clk = 0;
        rst = 1;
        pc_test = 0;
        pc_target = 0;

        // Apply reset
        #10 rst = 0;

        // Normal counting
        #40;

        // Jump to target address
        pc_test = 1;
        pc_target = 32'd100;
        #10;

        // Back to normal counting
        pc_test = 0;
        #40;

        // Another jump
        pc_test = 1;
        pc_target = 32'd200;
        #10;

        pc_test = 0;
        #30;

        $stop;
    end

endmodule
