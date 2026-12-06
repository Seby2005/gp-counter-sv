module tb_mux4x1;

    logic [1:0] prescale_sel;
    logic [9:0] limit_f1;

    mux4x1 dut (
        .prescale_sel(prescale_sel),
        .limit_f1(limit_f1)
    );

    initial begin
        $monitor("Timp = %0t | prescale_sel = %b -> limit_f1 = %d", $time, prescale_sel, limit_f1);
        
        prescale_sel = 2'b00; #10;
        prescale_sel = 2'b01; #10;
        prescale_sel = 2'b10; #10;
        prescale_sel = 2'b11; #10;
        
        $finish;
    end

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_mux4x1);
    end

endmodule