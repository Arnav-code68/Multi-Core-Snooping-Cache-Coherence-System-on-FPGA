`timescale 1ns/1ps
module tb_counter4;
    reg clk, rst, en;
    wire [3:0] q;

    counter4 dut (.clk(clk), .rst(rst), .en(en), .q(q));
    initial clk = 1'b0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("counter4.vcd");
        $dumpvars(0, tb_counter4);
        rst = 1'b1; en = 1'b0;
        repeat (2) @(negedge clk);
        rst = 1'b0; en = 1'b1;
        repeat (5) @(negedge clk);
        en = 1'b0;
        repeat (3) @(negedge clk);
        en = 1'b1;
        repeat (12) @(negedge clk); // covers 15 -> 0 rollover
        rst = 1'b1;
        repeat (1) @(negedge clk);
        rst = 1'b0; en = 1'b1;
        repeat (2) @(negedge clk);
        $finish;
    end
endmodule
