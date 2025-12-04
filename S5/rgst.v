module rgst #(
    parameter w=8
)(
    input clk, rst_b, ld, 
    input [w-1:0] d, 
    output reg [w-1:0] q
);
    always @ (posedge clk, negedge rst_b)
        if (!rst_b) 
            q <= 0;
        else 
            if (ld) q <= d;
endmodule