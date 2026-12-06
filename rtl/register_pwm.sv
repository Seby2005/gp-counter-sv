module register_pwm(
    input  logic        in,
    input  logic        clk,
    input  logic        rstn,
    input  logic        en,
    input  logic        clear,
    output logic        out
);

always_ff @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        out <= 0;
    end else if (clear) begin
        out <= 0;
    end else if (en) begin
        out <= in;
    end
end

endmodule