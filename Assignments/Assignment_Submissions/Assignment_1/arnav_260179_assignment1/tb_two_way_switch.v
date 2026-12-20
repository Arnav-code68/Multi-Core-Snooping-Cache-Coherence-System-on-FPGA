`timescale 1ns/1ps
module tb_two_way_switch;
    reg sw1, sw2;
    wire light;
    two_way_switch dut (.sw1(sw1), .sw2(sw2), .light(light));
    initial begin
        $dumpfile("two_way_switch.vcd");
        $dumpvars(0, tb_two_way_switch);
        sw1=0; sw2=0; #10;
        sw1=0; sw2=1; #10;
        sw1=1; sw2=1; #10;
        sw1=1; sw2=0; #10;
        $finish;
    end
endmodule
