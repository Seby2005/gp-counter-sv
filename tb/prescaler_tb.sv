`timescale 1ns/1ps

module prescaler_tb();

    logic        clk_i_tb;
    logic        rstn_i_tb;
    logic [1:0]  prescale_sel_i_tb;
    logic [9:0]  limit_f1_o_tb;

Prescaler DUT (
        .clk_i(clk_i_tb),
        .rstn_i(rstn_i_tb),
        .prescale_sel(prescale_sel_i_tb),
        .limit_f1(limit_f1_o_tb)
    );

    initial begin
        clk_i_tb = 0;
        forever #1 clk_i_tb = ~clk_i_tb;
    end

    initial begin
        rstn_i_tb = 0;
        prescale_sel_i_tb = 2'b00;

        #5;
        rstn_i_tb = 1; 
        #2;

        prescale_sel_i_tb = 2'b00; #10;
        prescale_sel_i_tb = 2'b01; #10;
        prescale_sel_i_tb = 2'b10; #10;
        prescale_sel_i_tb = 2'b11; #10;

        $finish;
    end

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, prescaler_tb);
    end
endmodule