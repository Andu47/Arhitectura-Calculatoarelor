module add2b_tb;
  reg [1:0] x,y;
  reg ci;
  wire [1:0]z;
  wire co;
  
  integer k;
  
  add2b DUT(.x(x), .y(y), .ci(ci), .z(z), .co(co));
  
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars;
    for(k=0; k<32; k=k+1) begin
    	{x[0],x[1],y[0],y[1],ci}=k;
    	#10;
    end
  end
endmodule