module pktmux (
    input [63:0] msg_len, pkt,
    input pad_pkt, zero_pkt, mgln_pkt,
    output reg [63:0] o
);
    always @(*) begin
        if(pad_pkt) o = 64'h8000000000000000; //1 urmat de 63 de 0
        else if(zero_pkt) o = 64'h0;
        else if(mgln_pkt) o = msg_len;
        else o = pkt;
    end
endmodule

    