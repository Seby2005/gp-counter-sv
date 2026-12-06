module top(
    input  logic         clk_i,
    input  logic         rstn_i,
    input  logic         acc_en_i,
    input  logic         wr_en_i,
    input  logic  [2:0]  addr_i,
    input  logic  [15:0] wdata_i,
    input  logic         input1_i,
    input  logic         input2_i,
    input  logic         input3_i,
    input  logic         input4_i,
    input  logic         input5_i,
    input  logic         input6_i,
    input  logic         input7_i,
    input  logic         input8_i,
    input  logic         input9_i,
    input  logic         input10_i,
    input  logic         input11_i,
    input  logic         input12_i,
    input  logic         input13_i,
    input  logic         input14_i,
    input  logic         input15_i,
    output logic [15:0]  rdata_o,
    output logic         out_o
);

logic [3:0] input_selection;
logic       out_mux16;
logic       sync_out;
logic       sw_trigger_out;
logic       input_source;
logic       clear;
logic [15:0] ctrl0_wire;
logic [15:0] cnt_mode1_wire;
logic [15:0] cnt_mode0_wire;
logic [15:0] pwm_mode_wire;
logic [9:0]  capture_value_wire;
logic        timer_running_wire;
logic [9:0]  counter_value_wire; 
logic        comp_out;

assign comp_out = (input_selection == 0);

register REGISTER(
    .clk_i(clk_i),
    .rstn_i(rstn_i),
    .acc_en_i(acc_en_i),
    .wr_en_i(wr_en_i),
    .addr_i(addr_i),
    .wdata_i(wdata_i),
    .ctrl0(ctrl0_wire), 
    .pwm_mode(pwm_mode_wire),
    .cnt_mode0(cnt_mode0_wire),
    .cnt_mode1(cnt_mode1_wire),
    .input_selection(input_selection),
    .sw_trigger(sw_trigger_out),
    .clear(clear),
    .rdata_o(rdata_o),
    .capture_value(capture_value_wire),
    .counter_value(counter_value_wire),
    .timer_running(timer_running_wire)
);
synchroniser synchroniser(
    .clk(clk_i),
    .in(out_mux16),
    .out(sync_out)
);

counter_core counter_core(
    .input_source(input_source),
    .clk_i(clk_i),
    .rstn_i(rstn_i),
    .clear(clear),
    .mode(ctrl0_wire[1:0]),
    .prescale_sel(pwm_mode_wire[13:12]),
    .dutycycle_limit(pwm_mode_wire[9:0]),
    .trigger_sel(cnt_mode0_wire[5:4]),
    .target_value(cnt_mode1_wire[9:0]),
    .capture_sel(cnt_mode0_wire[13:12]),
    .out(out_o),                                            
    .timer_running(timer_running_wire),
    .capture_value(capture_value_wire),
    .out_function(cnt_mode0_wire[8]),                       //////////
    .counter_value(counter_value_wire) 
);

mux2x1 MUX2X1(
    .sel(comp_out),          
    .in0(sw_trigger_out),    
    .in1(sync_out),   
    .out(input_source)     
);

mux16x1 MUX16X1(
    .input0(1'b0),
    .input1(input1_i),
    .input2(input2_i),
    .input3(input3_i),
    .input4(input4_i),
    .input5(input5_i),
    .input6(input6_i),
    .input7(input7_i),
    .input8(input8_i),
    .input9(input9_i),
    .input10(input10_i),
    .input11(input11_i),
    .input12(input12_i),
    .input13(input13_i),
    .input14(input14_i),
    .input15(input15_i),
    .input_selection(input_selection),
    .out(out_mux16)
);




endmodule