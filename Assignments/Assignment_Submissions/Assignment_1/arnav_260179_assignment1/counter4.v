`timescale 1ns/1ps
module counter4 (
    input  wire       clk,
    input  wire       rst,  // synchronous, active high
    input  wire       en,
    output reg  [3:0] q
);
    always @(posedge clk) begin
        if (rst)
            q <= 4'd0;
        else if (en)
            q <= q + 4'd1;
        // With en low, q retains its previous value.
    end
endmodule
