`timescale 1ns/1ps
module tb_mini_alu;
    reg [3:0] a, b;
    reg [1:0] op;
    wire [3:0] result;
    wire zero;
    mini_alu dut (.a(a), .b(b), .op(op), .result(result), .zero(zero));
    initial begin
        $dumpfile("mini_alu.vcd");
        $dumpvars(0, tb_mini_alu);
        a=6; b=3; op=0; #10; // add: 9
        op=1; #10;           // subtract: 3
        op=2; #10;           // AND: 2
        op=3; #10;           // XOR: 5
        a=10; b=10; op=1; #10; // zero flag asserted
        a=15; b=2; op=0; #10;  // 4-bit wrap: 1
        $finish;
    end
endmodule
