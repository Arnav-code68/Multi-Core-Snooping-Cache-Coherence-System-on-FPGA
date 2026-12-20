module counter(
    input clk,rst,en,
    output reg [3:0]q=4'b0;
);

    always @(posedge clk) begin
        if(rst) begin
            q <= 4'b0;
        end
        else if(en && rst ==0) begin
            q <= q+1;
        end
        else begin
            q <= q;
        end
    end
endmodule