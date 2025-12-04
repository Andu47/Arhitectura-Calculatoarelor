module sha2indpath_tb;

reg clk, rst_b, clr, st_pkt;
reg [63:0] pkt;
reg pad_pkt, zero_pkt, mgln_pkt;
wire [2:0] idx;
wire [511:0] blk;

localparam Tclk = 100;
localparam Prst = 25;
localparam CYCLES = 14;

sha2indpath DUT(.clk(clk), .rst_b(rst_b), .clr(clr), .st_pkt(st_pkt), .pkt(pkt), .pad_pkt(pad_pkt), .zero_pkt(zero_pkt), .mgln_pkt(mgln_pkt), .idx(idx), .blk(blk));
task urand64(output reg [63:0] r);
    begin 
        r[63:32] = $urandom;
        r[31:0] = $urandom;
    end
endtask

initial begin
    clk = 1'b0;
    repeat (CYCLES * 2) #(Tclk/2) clk=~clk;
end

initial begin
    rst_b = 1'b0;
    #Prst;
    rst_b = 1'b1;
end

initial begin
    clr = 1'b0;
    st_pkt = 1'b1;
    #(Tclk * 2);
    clr = 1'b1;
    #Tclk;
    clr=1'b0;
    #(Tclk * 5);
    st_pkt = 1'b0;
    #Tclk;
    st_pkt = 1'b1;
end

initial begin
    pad_pkt = 1'b0;
    zero_pkt = 1'b0;
    mgln_pkt =1'b0;
    #(Tclk * 10);
    pad_pkt = 1'b1;
    #Tclk;
    pad_pkt = 1'b0;
    zero_pkt = 1'b1;
    #Tclk;
    zero_pkt = 1'b0;
    mgln_pkt = 1'b1;
    #Tclk;
    mgln_pkt = 1'b0;
    
end

initial begin
    $dumpfile("dump.vcd");
    $dumpvars;
    repeat (CYCLES) begin
       urand64(pkt);
       #Tclk; 
    end
    $finish;
end
endmodule