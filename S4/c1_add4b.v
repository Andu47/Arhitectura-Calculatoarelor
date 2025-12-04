module c1_add4b(
  input [3:0] x, y,
  input ci,
  output [3:0] z
);
  wire co01, coFinal;
  
  wire carry = ci | coFinal; //se modifica pe parcus
  
  add2b add01(.x(x[1:0]), .y(y[1:0]), .ci(carry), .z(z[1:0]), .co(co01));
  add2b add23(.x(x[3:2]), .y(y[3:2]), .ci(co01), .z(z[3:2]), .co(coFinal));
  
endmodule