module tb_dff;

    logic clk;
    logic D;
    logic Q;

    dff dut (
        .clk(clk),
        .D(D),
        .Q(Q)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $monitor("Timp = %0t | clk = %b | D = %b -> Q = %b", $time, clk, D, Q);
        D = 0;
        #12 D = 1;
        #10 D = 0;
        #10 D = 1;
        #3  D = 0;
        #15 D = 1;
        #20 $finish;
    end

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_dff);
    end

endmodule