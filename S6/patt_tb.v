module patt_tb;
    reg i;
    wire o;
    reg clk, rst_b;

    localparam Tclk = 100;
    localparam Prst = 25;

    patt DUT(.i(i), .clk(clk), .rst_b(rst_b), .o(o));

    initial begin 
        clk = 1'b0;
        repeat (8*2) #(Tclk/2) clk = ~clk;
    end

    initial begin
        rst_b = 1'b0;
        #Prst;
        rst_b = 1'b1;
    end

    initial begin 
        $dumpfile("dump.vcd");
        $dumpvars;
        i=1'b1;
        #Tclk;
        i=1'b0;
        #Tclk;
        i=1'b1;
        #(2*Tclk);
        i=1'b0;
        #Tclk;
        i=1'b1;
        #(3*Tclk);
        $finish;
    end
endmodule