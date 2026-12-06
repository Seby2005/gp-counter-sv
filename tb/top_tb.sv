`timescale 1ns/1ps

module top_tb();

    logic         clk_i_tb;
    logic         rstn_i_tb;
    logic         acc_en_i_tb;
    logic         wr_en_i_tb;
    logic  [2:0]  addr_i_tb;
    logic  [15:0] wdata_i_tb;
    logic         input1_i_tb;
    logic         input2_i_tb;
    logic         input3_i_tb;
    logic         input4_i_tb;
    logic         input5_i_tb;
    logic         input6_i_tb;
    logic         input7_i_tb;
    logic         input8_i_tb;
    logic         input9_i_tb;
    logic         input10_i_tb;
    logic         input11_i_tb;
    logic         input12_i_tb;
    logic         input13_i_tb;
    logic         input14_i_tb;
    logic         input15_i_tb;
    logic [15:0]  rdata_o_tb;
    logic         out_o_tb;

    top DUT (
        .clk_i(clk_i_tb),
        .rstn_i(rstn_i_tb),
        .acc_en_i(acc_en_i_tb),
        .wr_en_i(wr_en_i_tb),
        .addr_i(addr_i_tb),
        .wdata_i(wdata_i_tb),
        .input1_i(input1_i_tb),
        .input2_i(input2_i_tb),
        .input3_i(input3_i_tb),
        .input4_i(input4_i_tb),
        .input5_i(input5_i_tb),
        .input6_i(input6_i_tb),
        .input7_i(input7_i_tb),
        .input8_i(input8_i_tb),
        .input9_i(input9_i_tb),
        .input10_i(input10_i_tb),
        .input11_i(input11_i_tb),
        .input12_i(input12_i_tb),
        .input13_i(input13_i_tb),
        .input14_i(input14_i_tb),
        .input15_i(input15_i_tb),
        .rdata_o(rdata_o_tb),
        .out_o(out_o_tb)
    );
    initial begin
        clk_i_tb = 0;
        forever #5 clk_i_tb = ~clk_i_tb;
    end

    localparam ADDR_CTRL0         = 3'b000;
    localparam ADDR_PWM_MODE      = 3'b001;
    localparam ADDR_CNT_MODE0     = 3'b010;
    localparam ADDR_CNT_MODE1     = 3'b011;
    localparam ADDR_COUNTER_VALUE = 3'b100;
    localparam ADDR_COMMAND       = 3'b101;
    localparam ADDR_CAPTURE_VALUE = 3'b110;

    initial begin
        rstn_i_tb    = 0;
        acc_en_i_tb  = 0;
        wr_en_i_tb   = 0;
        addr_i_tb    = 0;
        wdata_i_tb   = 0;
        input1_i_tb  = 0;
        input2_i_tb  = 0;
        input3_i_tb  = 0;
        input4_i_tb  = 0;
        input5_i_tb  = 0;
        input6_i_tb  = 0;
        input7_i_tb  = 0;
        input8_i_tb  = 0;
        input9_i_tb  = 0;
        input10_i_tb = 0;
        input11_i_tb = 0;
        input12_i_tb = 0;
        input13_i_tb = 0;
        input14_i_tb = 0;
        input15_i_tb = 0;

        #10;
        rstn_i_tb = 1;
        #10;
        acc_en_i_tb = 1;
        wr_en_i_tb  = 1;
        addr_i_tb   = ADDR_CTRL0;
        wdata_i_tb  = 16'h1; 

        
        #10;
        addr_i_tb   = ADDR_PWM_MODE;
        wdata_i_tb  = 16'b0000_0000_1000_0000;
        #10;
        addr_i_tb   = ADDR_CNT_MODE0;
        wdata_i_tb  = 16'b0000_0000_0000_0001;
        #10;
        addr_i_tb   = ADDR_CNT_MODE1;
        wdata_i_tb  = 16'b0000_0000_0000_0011;
        #10;
        addr_i_tb   = ADDR_COMMAND;
        wdata_i_tb  = 16'b0000_0000_0000_0000;
        #10;

        addr_i_tb = ADDR_CTRL0;
        wdata_i_tb = 16'b0000_0000_0000_0011;
        #10000;

        $stop();
    end
endmodule