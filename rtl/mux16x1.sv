module mux16x1 (
    input logic [3:0] input_selection,
    input logic       input0,
    input logic       input1,
    input logic       input2,
    input logic       input3,
    input logic       input4,
    input logic       input5,
    input logic       input6,
    input logic       input7,
    input logic       input8,
    input logic       input9,
    input logic       input10,
    input logic       input11,
    input logic       input12,
    input logic       input13,
    input logic       input14,
    input logic       input15,
    output logic      out
);

always_comb begin
    case(input_selection)
        4'b0000: out = input0;
        4'b0001: out = input1;
        4'b0010: out = input2;
        4'b0011: out = input3;
        4'b0100: out = input4;
        4'b0101: out = input5;
        4'b0110: out = input6;
        4'b0111: out = input7;
        4'b1000: out = input8;
        4'b1001: out = input9;
        4'b1010: out = input10;
        4'b1011: out = input11;
        4'b1100: out = input12;
        4'b1101: out = input13;
        4'b1110: out = input14;
        4'b1111: out = input15;
        default: out = 1'b0;
    endcase
end
endmodule