module regfl_tb;
    reg [63:0] d;
    reg [2:0] s;
    reg clk, rst_b, we;

    wire [511:0] q;

    localparam Tclk = 100;
    localparam Prst = 25;
    localparam CYCLES = 13;

    regfl DUT (.clk(clk), .rst_b(rst_b), .d(d), .s(s), .we(we), .q(q));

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
        rst_b = 1'b0;
        #Prst;
        rst_b = 1'b1;
    end
    
    initial begin
        we = 1'b1;
        #(Tclk * 6);
        we=1'b0;
        #Tclk;
        we=1'b1;
    end

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars;
        s=3'b1;
        repeat (CYCLES) begin
            urand64(d);
            s=(s+1)%8;
            #Tclk;
        end
        $finish;
    end
endmodule