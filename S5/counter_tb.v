module counter_tb;
    reg rst_b, c_up, clr, clk;
    wire [7:0] q;

    counter #(.w(8)) DUT (.rst_b(rst_b), .clk(clk), .c_up(c_up), .clr(clr), .q(q));

    localparam Tclk=100;
    localparam Prst_b=5;
    localparam CYCLES=10;

    initial begin //CLK
        clk = 1'b0;
        repeat (CYCLES * 2) #(Tclk/2) clk=~clk;
    end


    initial begin //RST
        rst_b = 1'b0;
        #Prst_b;
        rst_b = 1'b1;
    end

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars;
        c_up = 1'b1;
        clr = 1'b0;
        #(Tclk*2);
        clr = 1'b1;
        #Tclk;
        clr = 1'b0;
        #Tclk;
        c_up=1'b0;
        #Tclk;
        c_up=1'b1;
        $finish;
    end

endmodule