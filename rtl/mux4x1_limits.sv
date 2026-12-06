module mux4x1 (
    input  logic [1:0] prescale_sel,
    output logic [9:0] limit_f1
);

    localparam logic [9:0] limit0 = 392;
    localparam logic [9:0] limit1 = 196;
    localparam logic [9:0] limit2 = 122;
    localparam logic [9:0] limit3 = 98;

    always_comb begin
        case (prescale_sel)
            2'b00:   limit_f1 = limit0;
            2'b01:   limit_f1 = limit1;
            2'b10:   limit_f1 = limit2;
            2'b11:   limit_f1 = limit3;
            default: limit_f1 = limit0;
        endcase
    end

endmodule