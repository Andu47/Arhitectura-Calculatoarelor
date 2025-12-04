module sha2indpath (
    input clk, rst_b, clr, st_pkt,
    input [63:0] pkt,
    input pad_pkt, zero_pkt, mgln_pkt,
    output [2:0] idx,
    output [511:0] blk
);  
    wire [63:0] qRgst, qPktmux, qAdder;
    wire qNOR, qAND;
    cntr #(.w(3)) counter (.clk(clk), .rst_b(rst_b), .c_up(st_pkt), .clr(clr), .q(idx));

    pktmux pktmux (.msg_len(qRgst), .pkt(pkt), .pad_pkt(pad_pkt), .zero_pkt(zero_pkt), .mgln_pkt(mgln_pkt), .o(qPktmux));

    assign qNOR = ~(pad_pkt | zero_pkt | mgln_pkt);
    assign qAND = st_pkt & qNOR;

    regfl regfl (.clk(clk), .rst_b(rst_b), .d(qPktmux), .s(idx), .we(st_pkt), .q(blk));

    rgst #(.w(64)) rgst (.clk(clk), .ld(qAND), .clr(clr), .rst_b(rst_b), .d(qAdder), .q(qRgst));

    adder64 #(.w(64)) adder64 (.a(qRgst), .clk(clk), .q(qAdder));
endmodule