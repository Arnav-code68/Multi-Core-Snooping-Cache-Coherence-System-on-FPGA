module counter4(
    input wire clock,
    input wire rst,
    input wire en,
    output reg [3:0]q = 4'b0000
);

always @(posedge clock) begin
    if(en) begin
        if(rst) begin
            q <= 4'b0000;
        end else begin
            q <= q+1'b1;
        end
    end
end
endmodule