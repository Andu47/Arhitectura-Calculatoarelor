module patt (
    input i,
    input clk, rst_b,
    output reg o
);

localparam S0 = 2'b00;
localparam S1 = 2'b01;
localparam S2 = 2'b10;
localparam S3 = 2'b11;

reg [1:0] state = S0;
reg [1:0] state_next;

always @(*) begin
    case (state)
        S0: begin
            if(i) state_next = S1;
            else state_next = S0;
            o = 1'b0;
        end
        S1: begin
            if(i) state_next = S1;
            else state_next = S2;
            o = 1'b0;
        end
        S2: begin
            if(i) state_next = S3;
            else state_next = S0;
            o = 1'b0;
        end
        S3: begin
            if(i) begin
                state_next = S1;
                o = 1'b1;
            end
            else begin
                state_next = S2;
                o = 1'b0;
            end
        end
    endcase
end

always @(posedge clk, negedge rst_b) begin
    if(~rst_b) state <= S0;
    else state <= state_next;
end

endmodule