`timescale 1ns/1ps

module pwm_tb();

    logic        clk_i_tb;
    logic        rst_i_tb; 
    logic [2:0]  prescale_sel_tb;
    logic [9:0]  dutycycle_limit_tb;
    logic        pwm_tb;  

pwm DUT(
    .clk_i(clk_i_tb),
    .rst_i(rst_i_tb),
    .prescale_sel(prescale_sel_tb),
    .dutycycle_limit(dutycycle_limit_tb),
    .pwm(pwm_tb)
);

initial begin
    clk_i_tb = 0;
    forever #1 clk_i_tb = ~clk_i_tb;
end

initial begin
    rst_i_tb = 0;
    prescale_sel_tb = 3'b000;
    dutycycle_limit_tb = 10'd512;
    #5;
    rst_i_tb = 1;
    #2;
    prescale_sel_tb = 3'b001;
    #10;
    prescale_sel_tb = 3'b010;
    #10;
    prescale_sel_tb = 3'b011;   

end


endmodule