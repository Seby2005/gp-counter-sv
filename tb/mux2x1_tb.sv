module tb_mux2x1;

    logic sel;
    logic in0;
    logic in1;
    logic out;

    mux2x1 dut (
        .sel(sel),
        .in0(in0),
        .in1(in1),
        .out(out)
    );

    initial begin
        $monitor("Timp = %0t | sel = %b | in0 = %b | in1 = %b -> out = %b", $time, sel, in0, in1, out);
        
        sel = 0; in0 = 0; in1 = 0; #10;
        sel = 0; in0 = 1; in1 = 0; #10;
        sel = 0; in0 = 0; in1 = 1; #10;
        sel = 0; in0 = 1; in1 = 1; #10;
        
        sel = 1; in0 = 0; in1 = 0; #10;
        sel = 1; in0 = 1; in1 = 0; #10;
        sel = 1; in0 = 0; in1 = 1; #10;
        sel = 1; in0 = 1; in1 = 1; #10;
        
        $finish;
    end

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_mux2x1);
    end

endmodule