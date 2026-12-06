module register(
    input  logic         clk_i,
    input  logic         rstn_i,
    input  logic         acc_en_i,
    input  logic         wr_en_i,
    input  logic  [2:0]  addr_i,
    input  logic  [15:0] wdata_i,

    input  logic  [9:0]  capture_value,
    input  logic  [9:0]  counter_value,
    input  logic         timer_running,

    output logic  [3:0]  input_selection,
    output logic         sw_trigger,
    output logic  [15:0] rdata_o,
    output logic         clear,

    //mode pentru counter/timer - bitii [1:0]
    output logic [15:0]  ctrl0,

    //target value pentru counter/timer - bitii [9:0]
    output logic [15:0] cnt_mode1,

    //trigger select pentru counter/timer - bitii [5:4] + capture select pentru counter/timer - bitii [13:12]
    output logic [15:0] cnt_mode0,
    
    //prescale selection pentru pwm - bitii [13:12] + dutycycle limit pentru pwm - bitii [9:0]
    output logic [15:0] pwm_mode
);


localparam ctrl0addr=3'b000; 
localparam pwm_modeaddr=3'b001;
localparam cnt_mode0addr=3'b010;
localparam cnt_mode1addr=3'b011;
localparam counter_valueaddr=3'b100;
localparam commandaddr=3'b101;
localparam capture_valueaddr=3'b110;

always_ff @(posedge clk_i or negedge rstn_i)begin
        if (!rstn_i) begin
        ctrl0     <= 16'h0;
        pwm_mode  <= 16'h0;
        cnt_mode0 <= 16'h0;
        cnt_mode1 <= 16'h0;
        sw_trigger <= 1'b0;
        clear      <= 1'b0;
        end 
        else begin
        sw_trigger <= 1'b0;
        clear      <= 1'b0;
        if (acc_en_i && wr_en_i) begin
            case(addr_i)
                ctrl0addr:     ctrl0     <= wdata_i;
                pwm_modeaddr:  pwm_mode  <= wdata_i;
                cnt_mode0addr: cnt_mode0 <= wdata_i;
                cnt_mode1addr: cnt_mode1 <= wdata_i;
                commandaddr:   begin
                    if (wdata_i[4]) sw_trigger <= 1'b1;
                    if (wdata_i[0]) clear      <= 1'b1;
                end
            endcase
        end
    end
end
always_comb begin
    if (acc_en_i && !wr_en_i) begin
        case(addr_i)
            ctrl0addr:         rdata_o = ctrl0;
            pwm_modeaddr:      rdata_o = pwm_mode;
            cnt_mode0addr:     rdata_o = cnt_mode0;
            cnt_mode1addr:     rdata_o = cnt_mode1;
            counter_valueaddr: rdata_o = {6'b0, counter_value};
            capture_valueaddr: rdata_o = {capture_value,2'b00,timer_running,2'b00};
            default:           rdata_o = 16'h0;
        endcase
    end
end

assign input_selection = cnt_mode0[3:0];

endmodule