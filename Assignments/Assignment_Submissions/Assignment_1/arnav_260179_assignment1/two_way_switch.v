module two_way_switch (
    input wire sw1,
    input wire sw2,
    output wire light
);
    assign light = sw1 ^ sw2;
endmodule
