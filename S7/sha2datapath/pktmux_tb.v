module pktmux_tb;
    reg [63:0]  msg_len, pkt;
    reg pad_pkt, zero_pkt, mgln_pkt;
    reg clk;
    wire [63:0] o;

    localparam Tclk = 100;
    localparam CYCLES = 10;

    pktmux DUT (.msg_len(msg_len), .pkt(pkt), .pad_pkt(pad_pkt), .zero_pkt(zero_pkt), .mgln_pkt(mgln_pkt), .o(o));

    task urand64(output reg [63:0] r);
        begin 
            r[63:32] = $urandom;
            r[31:0] = $urandom;
        end
    endtask

    initial begin
        clk = 1'b0;
        repeat (CYCLES * 2) #(Tclk/2) clk = ~clk;
    end

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars;
        pad_pkt = 1'b0;
        zero_pkt = 1'b0;
        mgln_pkt=1'b0;

        repeat (3) begin
            #Tclk;
            pad_pkt = 1'b1;
            #Tclk;
            pad_pkt = 1'b0;
            zero_pkt =1'b1;
            #Tclk;
            zero_pkt = 1'b0;
            mgln_pkt =1'b1;
            #Tclk;
            mgln_pkt =1'b0;
        end
        #Tclk;
        $finish;
    end

    initial begin
        repeat (CYCLES) begin
            urand64(msg_len);
            urand64(pkt);
            #Tclk;
        end
    end

endmodule∫