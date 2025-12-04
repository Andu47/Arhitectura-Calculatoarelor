module sadd_tb;
    reg a,b;
    reg clk, rst_b;
    wire sum;

    localparam Tclk = 100;
    localparam Prst = 25;
    localparam repetari = 4;

    sadd DUT(.a(a), .b(b), .clk(clk), .rst_b(rst_b), .sum(sum));

    //pentru clk
    initial begin
        clk=1'b0;
        repeat (repetari*2) #(Tclk/2) clk = ~clk;
    end
    //pentru rst_b
    initial begin
        rst_b=1'b0;
        #Prst rst_b=1'b1;
    end

    //pentru verificare logica:
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars;
        a=1'b0;
        b=1'b1;
        #Tclk;

        a=1'b1;
        #Tclk;

        b=1'b0;
        #Tclk;

        a=1'b0;
        #Tclk;
        $finish;
    end
endmodule


