module regfl_tb;
    reg clk, rst_b, wr_e;
    reg [1:0] rd_addr, wr_addr;
    reg [7:0] wr_data;
    wire [7:0] rd_data;

    localparam Tclk = 100;
    localparam Prst_b = 5;

    regfl_4x8 DUT (.clk(clk), .rst_b(rst_b), .wr_data(wr_data), .wr_addr(wr_addr), .wr_e(wr_e), .rd_data(rd_data), .rd_addr(rd_addr));

    initial begin
        clk = 1'b0;
        repeat (9*2) #(Tclk/2) clk = ~clk;
    end


    initial begin
        rst_b = 1'b0;
        #(Prst_b) rst_b = 1'b1;
    end

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, regfl_tb);
            wr_addr = 2'h0;
            wr_data = 8'ha2;
            wr_e = 1'h1;
            rd_addr = 2'h3;
            
            #Tclk;

            wr_addr = 2'h2;
            wr_data = 8'h2e;
            rd_addr = 2'h0;

            #Tclk;

            wr_addr = 2'h1;
            wr_data = 8'h98;
            wr_e = 1'h0;
            rd_addr = 2'h1;

            #Tclk;

            wr_addr = 2'h3;
            wr_data = 8'h55;
            wr_e = 1'h1;
            rd_addr = 2'h2;

            #Tclk;

            wr_addr = 2'h0;
            wr_data = 8'h20;
            rd_addr = 2'h0;

            #Tclk;

            wr_addr = 2'h1;
            wr_data = 8'hff;
            rd_addr = 2'h3;

            #Tclk;

            wr_addr = 2'h3;
            wr_data = 8'hc7;
            rd_addr = 2'h1;

            #Tclk;

            wr_addr = 2'h2;
            wr_data = 8'hb5;
            wr_e = 1'h0;
            rd_addr = 2'h2;

            #Tclk;

            wr_addr = 2'h3;
            wr_data = 8'h91;
            wr_e = 1'h1;
            rd_addr = 2'h3;

            #Tclk;
        $finish;
    end
endmodule
