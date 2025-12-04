module adder64 #(
    parameter w=64
)(
    input [w-1:0] a,
    input clk,
    output reg [w-1:0] q
);
    always @(posedge clk)
        q <= a + 64'd64;
        
endmodule
    