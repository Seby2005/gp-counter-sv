module counter_timer(

input  logic       clk_i,
input  logic       rstn_i,
input  logic       input_source,
input  logic       clear,
input  logic [1:0] mode,
input  logic [1:0] trigger_sel,
input  logic [9:0] target_value,
input  logic [1:0] capture_sel,
output logic [9:0] counter_value,
output logic       timer_running,
output logic [9:0] capture_value,
output logic       target_reached //

);

logic event_sig;
logic Q;
logic rise_event;
logic fall_event;

always_ff @(posedge clk_i or negedge rstn_i) begin
    
    if(rstn_i == 1'b0) begin
        Q <= 1'b0;
    end
    else begin
        Q <= input_source;
    end

end

assign target_reached = (mode == 2'b10 || mode == 2'b11) && (counter_value == target_value); //
                         

assign rise_event = !Q & input_source;
assign fall_event = Q & !input_source;

always_comb begin
    case(trigger_sel)
            2'b00: begin
                event_sig = rise_event;
            end
            2'b01: begin
                event_sig = fall_event;
            end
            2'b10: begin
                event_sig = rise_event | fall_event;
            end
            default: begin
                event_sig = rise_event;  
            end
        endcase
end

always_ff @(posedge clk_i or negedge rstn_i) begin
    if(!rstn_i) begin
        counter_value <= 10'b0;
        
    end
    else if (clear) begin
        counter_value <= 10'b0;
        
    end
    else if(mode != 2'b10 && mode != 2'b11) begin
        counter_value <= 10'b0;
        
    end

    // COUNTER MODE

    else if(mode == 2'b10) begin
        if(counter_value == target_value) begin
            counter_value <= 10'b0;
        end
        else if(event_sig) begin
            counter_value <= counter_value + 1;
        end
    end

    // TIMER MODE

    else if(mode == 2'b11) begin
        if(event_sig) begin
            counter_value <= 10'd1;
        end
        else if(counter_value != 0) begin
            if(counter_value == target_value) begin
                counter_value <= 10'b0;
            end
            else begin
                counter_value <= counter_value + 1;
            end
        end
    end 
end

assign timer_running = counter_value != 0;

// CAPTURE FEATURE

logic event_capture;

always_comb begin
    case(capture_sel)
            2'b00: begin
                event_capture = rise_event;
            end
            2'b01: begin
                event_capture = fall_event;
            end
            2'b10: begin
                event_capture = rise_event | fall_event;
            end
            default: begin
                event_capture = rise_event;  
            end
        endcase
end

always_ff @(posedge clk_i or negedge rstn_i) begin
    
    if(!rstn_i) begin
        capture_value <= 10'b0;
    end

    if(event_capture) begin
        capture_value <= counter_value;
    end

end

endmodule