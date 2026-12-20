`timescale 1ns/1ps

module tb_counter4;
    reg        clk;
    reg        rst;
    reg        en;
    wire [3:0] q;

    counter4 dut (
        .clk(clk),
        .rst(rst),
        .en (en),
        .q  (q)
    );

    // 1. Clock generation (10 ns period -> posedge every 10 ns)
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    // 2. VCD waveform dump
    initial begin
        $dumpfile("counter4.vcd");
        $dumpvars(0, tb_counter4);
    end

    // 3. Stimulus: assert rst, deassert rst, toggle en over multiple cycles
    initial begin
        $monitor("t=%0t ns | rst=%b en=%b | q=%0d (4'h%h)", $time, rst, en, q, q);

        // Assert reset initially
        rst = 1'b1;
        en  = 1'b0;
        repeat (2) @(posedge clk);

        // Deassert reset, enable counting for 5 cycles
        @(negedge clk);
        rst = 1'b0;
        en  = 1'b1;
        repeat (5) @(posedge clk);

        // Toggle en: 0 (hold) -> 1 (count) -> 0 (hold) -> 1 (count)
        @(negedge clk);
        en = 1'b0;
        repeat (2) @(posedge clk);

        @(negedge clk);
        en = 1'b1;
        repeat (3) @(posedge clk);

        @(negedge clk);
        en = 1'b0;
        repeat (2) @(posedge clk);

        @(negedge clk);
        en = 1'b1;
        repeat (6) @(posedge clk); // Covers wrap-around past 15 -> 0

        // Re-assert synchronous reset mid-run
        @(negedge clk);
        rst = 1'b1;
        @(posedge clk);

        @(negedge clk);
        rst = 1'b0;
        @(posedge clk);

        $finish;
    end
endmodule