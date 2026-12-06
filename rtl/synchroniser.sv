module synchroniser(
    input logic clk,
    input logic in,
    output logic out
);

logic w1;

dff DFF1(
      .clk(clk),
      .D(in),
      .Q(w1)
);

dff DFF2(
      .clk(clk),
      .D(w1),
      .Q(out)
);

endmodule