module regfl_4x8 (
    input clk,
    input rst_b, //async negativ
    input [7:0] wr_data,
    input [1:0] wr_addr,
    input wr_e,
    output [7:0] rd_data, //nu il vrem reg, deoarece mux ne da deja reg
    input [1:0] rd_addr
);

    wire [3:0] o; //output de la decoder, merge inspre fiecare registru
    wire [7:0] q0, q1, q2, q3; //output de la fiecare register, merge inspre mux

    decoder dec (.s(wr_addr), .e(wr_e), .o(o));

    rgst reg0 (.clk(clk), .rst_b(rst_b), .ld(o[0]), .d(wr_data), .q(q0));
    rgst reg1 (.clk(clk), .rst_b(rst_b), .ld(o[1]), .d(wr_data), .q(q1));
    rgst reg2 (.clk(clk), .rst_b(rst_b), .ld(o[2]), .d(wr_data), .q(q2));
    rgst reg3 (.clk(clk), .rst_b(rst_b), .ld(o[3]), .d(wr_data), .q(q3));

    mux_2s mux (.d0(q0), .d1(q1), .d2(q2), .d3(q3), .s(rd_addr), .o(rd_data));

endmodule