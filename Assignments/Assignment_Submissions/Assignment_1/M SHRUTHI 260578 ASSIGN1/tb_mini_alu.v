`timescale 1ns/1ps
module tb_mini_alu;
    reg [3:0] a;
    reg [3:0] b;
    reg [1:0] op;
    wire [3:0] result;
    wire zero;

    mini_alu uut (
        .a(a),
        .b(b),
        .op(op),
        .result(result),
        .zero(zero)
    );

    initial begin
        $dumpfile("alu_wave.vcd");
        $dumpvars(0, tb_mini_alu);

        a = 4'd6; b = 4'd3;
        op = 2'b00; #10;
        op = 2'b01; #10;
        op = 2'b10; #10;
        op = 2'b11; #10;

        a = 4'd10; b = 4'd10;
        op = 2'b01; #10;
        op = 2'b11; #10;

        a = 4'd15; b = 4'd2;
        op = 2'b00; #10;
        op = 2'b10; #10;

        $finish;
    end
endmodule
