module counter #(
    parameter w=8, init=8'hff
)(
    input rst_b, clk, c_up, clr,
    output reg [w-1:0]q
);

    always @(posedge clk, negedge rst_b) begin
        if (~rst_b) q <= init;
        if (clr) begin
            q <= init;
        end
        else if (c_up) begin
            q <= q+1;
        end
    end

endmodule