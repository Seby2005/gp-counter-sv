module prescaler(
    input  logic        clk_i,
    input  logic        rstn_i,
    input  logic [9:0]  limit_f1,
    output logic        prescaler
);

logic [9:0] w1;
logic [9:0] prescaler_cnt;

register_prescaler REG(
    .in(w1),
    .clk(clk_i),
    .rstn(rstn_i),
    .en(1'b1),
    .out(prescaler_cnt)
);

mux2x1 MUX2X1(
    .sel(prescaler),
    .in0(prescaler_cnt + 1),
    .in1(0),
    .out(w1)
);

always_comb begin
    if(prescaler_cnt == limit_f1) begin
        prescaler = 1'b1;
    end else begin
        prescaler = 1'b0;
    end
end

endmodule