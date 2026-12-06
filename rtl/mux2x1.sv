module mux2x1 (
    input  logic   sel,          
    input  logic   in0,    
    input  logic   in1,   
    output logic   out     
);

    always_comb begin
        if (sel) begin
            out = in1; 
        end else begin
            out = in0; 
        end
    end
endmodule