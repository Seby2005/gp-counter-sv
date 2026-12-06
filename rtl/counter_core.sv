module counter_core(
    
    // GLOBAL INPUTS
    input  logic       input_source,
    input  logic       clk_i,
    input  logic       rstn_i,
    input  logic       clear,

    // PWM INPUTS
    input  logic [2:0] prescale_sel,
    input  logic [9:0] dutycycle_limit,

    // COUNTER AND TIMER INPUTS
    input  logic [1:0] mode, 
    input  logic [1:0] trigger_sel, 
    input  logic [9:0] target_value, 
    input  logic [1:0] capture_sel, 
    input  logic       out_function, // *

    output logic       out,
    output logic       timer_running,
    output logic [9:0] capture_value,
    output logic [9:0] counter_value

);
logic [9:0] counter_value_pwm;
logic pwm_out;
logic [9:0] counter_value_out;
logic timer_running_pwm;
logic timer_running_counter;

logic target_reached;                        // 
logic cnt_out;                               //


pwm PWM(
    .clk_i(clk_i),
    .rst_i(rstn_i),
    .prescale_sel(prescale_sel),
    .dutycycle_limit(dutycycle_limit),
    .pwm(pwm_out),
    .timer_running(timer_running_pwm),
    .counter_value_pwm(counter_value_pwm) 
);

counter_timer COUNTER_TIMER(

    .clk_i(clk_i),
    .rstn_i(rstn_i),
    .input_source(input_source),
    .clear(clear),
    .mode(mode),
    .trigger_sel(trigger_sel),
    .target_value(target_value),
    .capture_sel(capture_sel),
    .counter_value(counter_value_out),
    .timer_running(timer_running_counter),
    .capture_value(capture_value),
    .target_reached(target_reached) //
);

// OUTPUT SECTIUNEA 6
always_ff @(posedge clk_i or negedge rstn_i) begin
    if (!rstn_i) begin
        cnt_out <= 1'b0;
    end else if (clear) begin
        cnt_out <= 1'b0;
    end else if (target_reached) begin
        if (out_function)
            cnt_out <= ~cnt_out;     // toggle mode
        else
            cnt_out <= 1'b1;         // pulse mode - se activeaza
    end else if (!out_function) begin
        cnt_out <= 1'b0;             // pulse mode - dureaza doar 1 ciclu
    end
end


always_comb begin
    case(mode)
        2'b01: begin  // PWM
            out = pwm_out;
            timer_running = timer_running_pwm;
        end
        2'b10: begin  // Counter
            out = cnt_out;
            timer_running = timer_running_counter;
        end
        2'b11: begin  // Timer
            out = cnt_out;
            timer_running = timer_running_counter;
        end
        default: begin  // 00 = disabled
            out = 1'b0;
            timer_running = 1'b0;
        end
    endcase
end 

//MUX PENTRU COUNTERURI
always_comb begin
    case(mode)
        2'b01:   counter_value = counter_value_pwm;
        2'b10:   counter_value = counter_value_out;
        2'b11:   counter_value = counter_value_out;
        default: counter_value = 10'b0;
    endcase
end


endmodule