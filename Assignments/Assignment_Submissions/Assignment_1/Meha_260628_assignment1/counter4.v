`timescale 1ns / 1ps

module counter4(
    input wire clk,
    input wire rst,
    input wire en,
    output reg [3:0] q
);

    always @(posedge clk) begin
        if (rst) begin
            q <= 4'b0000; // Reset the counter to 0
        end else if (en) begin
            q <= q + 1; // Increment the counter
        end
    end
endmodule