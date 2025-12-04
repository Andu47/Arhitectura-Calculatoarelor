module regfl (
    input clk, rst_b,
    input [63:0] d, 
    input [2:0] s,
    input we,
    output [511:0] q
);
    wire [7:0] o; //ld pt fiecare rgst
    dec #(.w(3)) dec3 (.s(s), .e(we), .o(o));

    rgst #(.w(64)) regs [7:0] (.clk(clk), .rst_b(rst_b), .ld(o), .clr(1'b0), .d(d), .q(q));

endmodule