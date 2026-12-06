module register_prescaler 
(
    input  logic        clk,
    input  logic        rstn,
    input  logic        en,
    input  logic [9:0]  in,
    output logic [9:0]  out
);

    always_ff @(posedge clk or negedge rstn) begin
        if (!rstn) begin
            out <= '0;
        end else if (en) begin
            out <= in;
        end
    end

endmodule