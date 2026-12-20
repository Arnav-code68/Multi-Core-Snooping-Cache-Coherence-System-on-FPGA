module tb_counter4;

    reg clk;
    reg rst;
    reg en;
    wire [3:0] q;

    counter4 uut (
        .clk(clk),
        .rst(rst),
        .en(en),
        .q(q)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("counter4.vcd");
        $dumpvars(0, tb_counter4);

        clk = 0;
        rst = 1;
        en = 0;

        #10 rst = 0;
        #10 en = 1;
        #60 en = 0;
        #30 en = 1;
        #60 en = 0;
        #20 en = 1;

        #50 $finish;
    end

endmodule
