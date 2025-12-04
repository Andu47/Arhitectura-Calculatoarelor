module cmp4b(
  input[3:0] x, y,
  output eq, lt,gt
);
  wire lt01, lt23, eq01, eq23, gt01, gt23;
  cmp2b cmp01(.x(x[1:0]), .y(y[1:0]), .lt(lt01), .gt(gt01), .eq(eq01));
  cmp2b cmp23(.x(x[3:2]), .y(y[3:2]), .lt(lt23), .gt(gt23), .eq(eq23));
  
  assign eq = eq01 & eq23;
  assign lt = lt23 | (eq23 & lt01);
  assign gt = gt23 | (eq23 & gt01);
endmodule