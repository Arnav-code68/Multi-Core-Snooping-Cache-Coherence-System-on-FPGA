`timescale 1ns / 1ps

module tb_counter4;
    reg        clock;
    reg        rst;
    reg        en;
    wire [3:0] q;

    // Instantiate the counter
    counter4 uut (
        .clock (clock),
        .rst   (rst),
        .en    (en),
        .q     (q)
    );

    // 100 MHz clock (10ns period)
    initial clock = 0;
    always #5 clock = ~clock;

    initial begin
        // Dump waveforms for GTKWave
        $dumpfile("counter4.vcd");
        $dumpvars(0, tb_counter4);

        // Print signal changes in terminal
        $monitor("Time=%0t | rst=%b en=%b | q=%2d (%b)", $time, rst, en, q, q);

        // 1. Start disabled
        rst = 0;
        en  = 0;
        #20;

        // 2. Enable counting (watch it count up and wrap 15 -> 0)
        en = 1;
        #180;

        // 3. Pause counting (q should hold its value)
        en = 0;
        #20;

        // 4. Assert rst while en=0 (stays at current value because rst is inside if(en))
        rst = 1;
        #20;

        // 5. Assert en=1 while rst=1 (now q resets to 0)
        en = 1;
        #20;

        // 6. Release rst and let it count a bit more
        rst = 0;
        #40;

        $finish;
    end
endmodule
