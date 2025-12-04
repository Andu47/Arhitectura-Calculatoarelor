module cmp4b_tb;
  reg [3:0] x, y;
  wire eq, lt, gt;
  
  cmp4b DUT(.x(x), .y(y), .eq(eq), .gt(gt), .lt(lt));
  
  integer k;
  
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars;
    for (k=0; k<256; k++) begin
      {x,y}=k;
      #10;
    end
  end
endmodule