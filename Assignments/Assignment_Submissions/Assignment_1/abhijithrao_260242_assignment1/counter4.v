module counter4(
    input clk,
    input rst,
    input en,
    output reg [3:0]q
);
    always @(posedge clk) begin

        if(rst == 1)begin
            q <= 4'd0;
        end
        else if(en == 1) q <= q + 4'd1;
    end
endmodule