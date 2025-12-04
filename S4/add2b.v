module add2b(
  input [1:0] x, y,
  input ci,
  output [1:0] z,
  output co
);
  
  wire aux; //pentru transmiterea primului ci
  fac fac0(.x(x[0]), .y(y[0]), .ci(ci), .z(z[0]), .co(aux));
  fac fac1(.x(x[1]), .y(y[1]), .ci(aux), .z(z[1]), .co(co));
  
endmodule