module tb_counter4;
reg clk;
reg rst;
reg en;
wire [3:0]q;

counter4 inst (clk,rst,en,q);

    always begin

            clk = 0; #5;
            clk = 1; #5;
        end

    initial begin

        $dumpfile("counter4_wave.vcd");
        $dumpvars(0, tb_counter4);

        en = 1; #5;
        rst = 1 ; #10;
        rst = 0 ; #10;
        en = 0 ; #10;
        en = 1 ; #10;
        en = 0 ; #10;
        en = 1 ; #10;
        en = 0 ; rst = 1; #10;
        en = 1 ; rst = 0; #310;
        $finish;
    end
endmodule

    
