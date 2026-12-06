module pwm (
    input  logic        clk_i,
    input  logic        rst_i, 
    input  logic [2:0]  prescale_sel,
    input  logic [9:0]  dutycycle_limit,
    output logic        pwm,
    output logic        timer_running,
    output logic [9:0]  counter_value_pwm      
);

logic [9:0] limit_f1_prescaler;
localparam limit_f2 = 1024;
logic w1;
logic [9:0] w2;
logic [9:0] reg_out;
logic [9:0] reg_in;
logic mux_sel;

prescaler u_prescaler(
    .clk_i(clk_i),
    .rstn_i(rst_i),
    .limit_f1(w2),
    .prescaler(w1)
);

register_prescaler u_reg(
    .in(reg_in),
    .clk(clk_i),
    .rstn(rst_i),
    .en(w1),
    .out(reg_out)
);

mux2x1 u_mux2x1(
    .sel(mux_sel),
    .in0(reg_out + 1),
    .in1(0),
    .out(reg_in)
);

mux4x1 u_mux4x1(
    .prescale_sel(prescale_sel),
    .limit_f1(w2)
);
    
always_comb begin
    if(reg_out < dutycycle_limit) begin
        pwm = 1'b1;
    end else begin
        pwm = 1'b0;
    end
end

always_comb begin
    if(reg_out == limit_f2) begin
        mux_sel = 1'b1;
    end else begin
        mux_sel = 1'b0;
    end
end

assign counter_value_pwm = reg_out;
assign timer_running = reg_out != 0;

endmodule