module fac_tb;
  reg x, y, ci;
  wire z, co;
  
  fac DUT(.x(x), .y(y), .ci(ci), .z(z), .co(co));
  
  integer k;
  	
 
  initial begin
    $dumpfile("dump.vcd");
  	$dumpvars(0, fac_tb);
    for(k=0; k<8; k=k+1) begin
      {x,y,ci}=k;
      #10;
    end
    $finish;
  end
endmodule
