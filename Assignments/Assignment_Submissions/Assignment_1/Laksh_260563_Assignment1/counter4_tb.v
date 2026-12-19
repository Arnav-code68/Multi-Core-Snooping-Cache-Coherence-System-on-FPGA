`timescale 1ns/1ps

module counter_tb;
    wire [3:0]q;
    reg clk,en,rst;

    counter dut( .q(q), .clk(clk), .en(en), .rst(rst));

    initial clk = 1'b0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("counter4.vcd");
        $dumpvars(0,counter_tb);

        en=1'b1; rst=1'b1; #10;
        en=1'b1; rst=1'b0; #10;
        en=1'b0; rst=1'b0; #10;
        en=1'b1; rst=1'b0; #10;
        en=1'b1; rst=1'b0; #10;
        en=1'b1; rst=1'b1; #10;  
        en=1'b1; rst=1'b0; #10;
        en=1'b0; rst=1'b0; #10;
        en=1'b1; rst=1'b0; #10;
        en=1'b1; rst=1'b0; #10;
        en=1'b1; rst=1'b0; #10;
        en=1'b0; rst=1'b0; #10;
        en=1'b1; rst=1'b0; #10;
        en=1'b1; rst=1'b1; #10;
        en=1'b0; rst=1'b0; #10;
        

        #10;$finish;
    end
endmodule
