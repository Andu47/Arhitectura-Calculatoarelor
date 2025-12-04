module bcde3conv #(
    parameter k = 4
)(
    input [4*k-1:0] bcd,
    output [4*k-1:0] e3
);

    add4b cnv[k-1:0] (.x(bcd), .y(4'd3), .z(e3));
endmodule