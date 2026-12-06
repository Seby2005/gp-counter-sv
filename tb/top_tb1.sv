`timescale 1ns/1ps

module top_tb1();

    // =====================================================================
    // Semnale de conectare la DUT
    // =====================================================================
    logic         clk_i_tb;
    logic         rstn_i_tb;
    logic         acc_en_i_tb;
    logic         wr_en_i_tb;
    logic  [2:0]  addr_i_tb;
    logic  [15:0] wdata_i_tb;

    logic         input1_i_tb;
    logic         input2_i_tb;
    logic         input3_i_tb;
    logic         input4_i_tb;
    logic         input5_i_tb;
    logic         input6_i_tb;
    logic         input7_i_tb;
    logic         input8_i_tb;
    logic         input9_i_tb;
    logic         input10_i_tb;
    logic         input11_i_tb;
    logic         input12_i_tb;
    logic         input13_i_tb;
    logic         input14_i_tb;
    logic         input15_i_tb;

    logic [15:0]  rdata_o_tb;
    logic         out_o_tb;

    // Variabila locala pentru citiri de registre
    logic [15:0]  rdata;

    // =====================================================================
    // Instantiere DUT
    // =====================================================================
    top DUT (
        .clk_i(clk_i_tb),
        .rstn_i(rstn_i_tb),
        .acc_en_i(acc_en_i_tb),
        .wr_en_i(wr_en_i_tb),
        .addr_i(addr_i_tb),
        .wdata_i(wdata_i_tb),
        .input1_i(input1_i_tb),
        .input2_i(input2_i_tb),
        .input3_i(input3_i_tb),
        .input4_i(input4_i_tb),
        .input5_i(input5_i_tb),
        .input6_i(input6_i_tb),
        .input7_i(input7_i_tb),
        .input8_i(input8_i_tb),
        .input9_i(input9_i_tb),
        .input10_i(input10_i_tb),
        .input11_i(input11_i_tb),
        .input12_i(input12_i_tb),
        .input13_i(input13_i_tb),
        .input14_i(input14_i_tb),
        .input15_i(input15_i_tb),
        .rdata_o(rdata_o_tb),
        .out_o(out_o_tb)
    );

    // =====================================================================
    // Generare clock
    // =====================================================================
    localparam CLK_PERIOD = 10;
    initial begin
        clk_i_tb = 0;
        forever #(CLK_PERIOD/2) clk_i_tb = ~clk_i_tb;
    end

    // =====================================================================
    // Adresele registrelor
    // =====================================================================
    localparam ADDR_CTRL0         = 3'b000;
    localparam ADDR_PWM_MODE      = 3'b001;
    localparam ADDR_CNT_MODE0     = 3'b010;
    localparam ADDR_CNT_MODE1     = 3'b011;
    localparam ADDR_COUNTER_VALUE = 3'b100;
    localparam ADDR_COMMAND       = 3'b101;
    localparam ADDR_CAPTURE_VALUE = 3'b110;

    // Moduri (CTRL0[1:0])
    localparam MODE_DISABLED = 2'b00;
    localparam MODE_PWM      = 2'b01;
    localparam MODE_COUNTER  = 2'b10;
    localparam MODE_TIMER    = 2'b11;

    // =====================================================================
    // TASK: scriere registru (Figura 2 din documentatie)
    // =====================================================================
    task write_reg(input [2:0] addr, input [15:0] data);
        begin
            @(negedge clk_i_tb);
            addr_i_tb   = addr;
            wdata_i_tb  = data;
            wr_en_i_tb  = 1'b1;
            acc_en_i_tb = 1'b1;
            @(negedge clk_i_tb);
            wr_en_i_tb  = 1'b0;
            acc_en_i_tb = 1'b0;
            $display("[%0t] WRITE  addr=%0d  data=0x%0h", $time, addr, data);
        end
    endtask

    // =====================================================================
    // TASK: citire registru (Figura 3 din documentatie)
    // =====================================================================
    task read_reg(input [2:0] addr, output [15:0] data);
        begin
            @(negedge clk_i_tb);
            addr_i_tb   = addr;
            wr_en_i_tb  = 1'b0;
            acc_en_i_tb = 1'b1;
            #1; // asteptam sa se stabilizeze rdata_o (citire combinationala)
            data = rdata_o_tb;
            @(negedge clk_i_tb);
            acc_en_i_tb = 1'b0;
            $display("[%0t] READ   addr=%0d  data=0x%0h", $time, addr, data);
        end
    endtask

    // =====================================================================
    // TASK: verificare valoare citita vs valoare asteptata
    // =====================================================================
    task check(input [127:0] test_name, input [15:0] actual, input [15:0] expected);
        begin
            if (actual !== expected)
                $display("  >>> FAIL: %0s  actual=0x%0h expected=0x%0h", test_name, actual, expected);
            else
                $display("  >>> PASS: %0s  value=0x%0h", test_name, actual);
        end
    endtask

    // =====================================================================
    // TASK: reset
    // =====================================================================
    task apply_reset;
        begin
            rstn_i_tb    = 1'b0;
            acc_en_i_tb  = 1'b0;
            wr_en_i_tb   = 1'b0;
            addr_i_tb    = 3'b0;
            wdata_i_tb   = 16'h0;
            input1_i_tb  = 1'b0;
            input2_i_tb  = 1'b0;
            input3_i_tb  = 1'b0;
            input4_i_tb  = 1'b0;
            input5_i_tb  = 1'b0;
            input6_i_tb  = 1'b0;
            input7_i_tb  = 1'b0;
            input8_i_tb  = 1'b0;
            input9_i_tb  = 1'b0;
            input10_i_tb = 1'b0;
            input11_i_tb = 1'b0;
            input12_i_tb = 1'b0;
            input13_i_tb = 1'b0;
            input14_i_tb = 1'b0;
            input15_i_tb = 1'b0;
            repeat (3) @(negedge clk_i_tb);
            rstn_i_tb = 1'b1;
            @(negedge clk_i_tb);
            $display("\n[%0t] ===== RESET ELIBERAT =====", $time);
        end
    endtask

    // =====================================================================
    // TASK: genereaza N tranzitii (front crescator + descrescator) pe input1
    // =====================================================================
    task toggle_input1(input int num_toggles, input int cycles_between);
        integer i;
        begin
            for (i = 0; i < num_toggles; i = i + 1) begin
                repeat (cycles_between) @(negedge clk_i_tb);
                input1_i_tb = ~input1_i_tb;
            end
        end
    endtask

    // =====================================================================
    // SCENARII DE TEST
    // =====================================================================
    initial begin

        apply_reset();

        // -----------------------------------------------------------
        // TEST 1: Scriere/citire registre de configurare (sanity check)
        // -----------------------------------------------------------
        $display("\n===================== TEST 1: REGISTER READ/WRITE =====================");
        write_reg(ADDR_CTRL0, 16'h0002);
        read_reg(ADDR_CTRL0, rdata);
        check("CTRL0 readback", rdata, 16'h0002);

        write_reg(ADDR_PWM_MODE, 16'h1234);
        read_reg(ADDR_PWM_MODE, rdata);
        check("PWM_MODE readback", rdata, 16'h1234);

        write_reg(ADDR_CNT_MODE0, 16'h0155);
        read_reg(ADDR_CNT_MODE0, rdata);
        check("CNT_MODE0 readback", rdata, 16'h0155);

        write_reg(ADDR_CNT_MODE1, 16'h0003);
        read_reg(ADDR_CNT_MODE1, rdata);
        check("CNT_MODE1 readback", rdata, 16'h0003);

        // curatam configuratia dupa test
        write_reg(ADDR_CTRL0, 16'h0000);
        write_reg(ADDR_PWM_MODE, 16'h0000);
        write_reg(ADDR_CNT_MODE0, 16'h0000);
        write_reg(ADDR_CNT_MODE1, 16'h0000);

        // -----------------------------------------------------------
        // TEST 2: PWM mode - configurare si observare out_o
        // -----------------------------------------------------------
        $display("\n===================== TEST 2: PWM MODE =====================");
        // duty cycle 50%% (10'd512), frecventa selectie 00
        write_reg(ADDR_PWM_MODE, {2'b00, 2'b00, 10'd512});
        write_reg(ADDR_CTRL0, {14'b0, MODE_PWM});
        $display("[%0t] PWM configurat: duty=512/1023, freq_sel=00. Urmarim out_o...", $time);
        repeat (200) begin
            @(negedge clk_i_tb);
        end
        $display("[%0t] out_o curent = %b (verificati waveform pentru forma PWM completa)", $time, out_o_tb);

        write_reg(ADDR_CTRL0, {14'b0, MODE_DISABLED});

        // -----------------------------------------------------------
        // TEST 3: Counter mode - pulse output (out_function = 0)
        // -----------------------------------------------------------
        $display("\n===================== TEST 3: COUNTER MODE (PULSE) =====================");
        // input_selection = 1 (input1), trigger_sel = 00 (rising edge), out_function = 0
        write_reg(ADDR_CNT_MODE0, {2'b00, 2'b00, 3'b000, 1'b0, 2'b00, 2'b00, 4'b0001});
        // target_value = 3
        write_reg(ADDR_CNT_MODE1, {6'b0, 10'd3});
        write_reg(ADDR_CTRL0, {14'b0, MODE_COUNTER});

        input1_i_tb = 1'b0;
        toggle_input1(2, 3); // 1 front crescator (dupa 2 tranzitii: 0->1->0, deci 1 rising event)
        read_reg(ADDR_COUNTER_VALUE, rdata);
        $display("[%0t] Counter value dupa 1 rising edge = %0d (asteptat 1)", $time, rdata);

        toggle_input1(2, 3); // inca un rising edge -> counter = 2
        read_reg(ADDR_COUNTER_VALUE, rdata);
        $display("[%0t] Counter value dupa 2 rising edge = %0d (asteptat 2)", $time, rdata);

        toggle_input1(2, 3); // al treilea rising edge -> counter atinge target = 3, out_o trebuie sa dea puls
        repeat (2) @(negedge clk_i_tb);
        $display("[%0t] out_o dupa atingerea target_value (pulse mode) = %b (asteptat puls scurt)", $time, out_o_tb);
        read_reg(ADDR_COUNTER_VALUE, rdata);
        $display("[%0t] Counter value dupa reload = %0d (asteptat 0)", $time, rdata);

        write_reg(ADDR_CTRL0, {14'b0, MODE_DISABLED});

        // -----------------------------------------------------------
        // TEST 4: Counter mode - toggle output (out_function = 1)
        // -----------------------------------------------------------
        $display("\n===================== TEST 4: COUNTER MODE (TOGGLE) =====================");
        write_reg(ADDR_CNT_MODE0, {2'b00, 2'b00, 3'b000, 1'b1, 2'b00, 2'b00, 4'b0001}); // out_function = 1
        write_reg(ADDR_CNT_MODE1, {6'b0, 10'd2}); // target_value = 2
        write_reg(ADDR_CTRL0, {14'b0, MODE_COUNTER});

        input1_i_tb = 1'b0;
        toggle_input1(2, 3);
        toggle_input1(2, 3); // 2 rising edges -> target atins
        repeat (2) @(negedge clk_i_tb);
        $display("[%0t] out_o dupa primul target reached (toggle mode) = %b (asteptat 1)", $time, out_o_tb);

        toggle_input1(2, 3);
        toggle_input1(2, 3); // inca 2 rising edges -> target atins din nou
        repeat (2) @(negedge clk_i_tb);
        $display("[%0t] out_o dupa al doilea target reached (toggle mode) = %b (asteptat 0)", $time, out_o_tb);

        write_reg(ADDR_CTRL0, {14'b0, MODE_DISABLED});

        // -----------------------------------------------------------
        // TEST 5: Timer mode
        // -----------------------------------------------------------
        $display("\n===================== TEST 5: TIMER MODE =====================");
        write_reg(ADDR_CNT_MODE0, {2'b00, 2'b00, 3'b000, 1'b0, 2'b00, 2'b00, 4'b0001}); // out_function=0
        write_reg(ADDR_CNT_MODE1, {6'b0, 10'd5}); // target_value = 5
        write_reg(ADDR_CTRL0, {14'b0, MODE_TIMER});

        input1_i_tb = 1'b0;
        @(negedge clk_i_tb);
        input1_i_tb = 1'b1; // start event (rising edge)
        $display("[%0t] Timer pornit prin front crescator", $time);

        repeat (5) @(negedge clk_i_tb);
        read_reg(ADDR_COUNTER_VALUE, rdata);
        $display("[%0t] Counter value dupa 5 cicluri de clk (numara automat) = %0d", $time, rdata);

        repeat (5) @(negedge clk_i_tb);
        $display("[%0t] out_o dupa target reached in timer mode = %b", $time, out_o_tb);
        read_reg(ADDR_COUNTER_VALUE, rdata);
        $display("[%0t] Counter value dupa reload = %0d (asteptat 0)", $time, rdata);

        // test restart: un nou eveniment inainte de a atinge target-ul
        input1_i_tb = 1'b0;
        @(negedge clk_i_tb);
        input1_i_tb = 1'b1;
        repeat (2) @(negedge clk_i_tb);
        read_reg(ADDR_COUNTER_VALUE, rdata);
        $display("[%0t] Counter value inainte de restart = %0d", $time, rdata);
        input1_i_tb = 1'b0;
        @(negedge clk_i_tb);
        input1_i_tb = 1'b1; // eveniment nou -> restart
        repeat (2) @(negedge clk_i_tb);
        read_reg(ADDR_COUNTER_VALUE, rdata);
        $display("[%0t] Counter value dupa restart = %0d (asteptat mic, numarat din nou)", $time, rdata);

        write_reg(ADDR_CTRL0, {14'b0, MODE_DISABLED});
        input1_i_tb = 1'b0;

        // -----------------------------------------------------------
        // TEST 6: Capture feature
        // -----------------------------------------------------------
        $display("\n===================== TEST 6: CAPTURE FEATURE =====================");
        // input_selection=1, trigger_sel=00 (rising), capture_sel=01 (falling edge)
        write_reg(ADDR_CNT_MODE0, {2'b00, 2'b01, 3'b000, 1'b0, 2'b00, 2'b00, 4'b0001});
        write_reg(ADDR_CNT_MODE1, {6'b0, 10'd8}); // target_value = 8
        write_reg(ADDR_CTRL0, {14'b0, MODE_COUNTER});

        input1_i_tb = 1'b0;
        toggle_input1(2, 3); // 1 rising + 1 falling -> counter=1, apoi capture pe falling
        read_reg(ADDR_CAPTURE_VALUE, rdata);
        $display("[%0t] CAPTURE_VALUE dupa 1 eveniment = 0x%0h (verificati bitii [9:0] si [12])", $time, rdata);

        toggle_input1(2, 3);
        toggle_input1(2, 3);
        read_reg(ADDR_CAPTURE_VALUE, rdata);
        $display("[%0t] CAPTURE_VALUE dupa mai multe evenimente = 0x%0h", $time, rdata);

        write_reg(ADDR_CTRL0, {14'b0, MODE_DISABLED});
        input1_i_tb = 1'b0;

        // -----------------------------------------------------------
        // TEST 7: Comanda CLEAR
        // -----------------------------------------------------------
        $display("\n===================== TEST 7: CLEAR COMMAND =====================");
        write_reg(ADDR_CNT_MODE0, {2'b00, 2'b00, 3'b000, 1'b0, 2'b00, 2'b00, 4'b0001});
        write_reg(ADDR_CNT_MODE1, {6'b0, 10'd9});
        write_reg(ADDR_CTRL0, {14'b0, MODE_COUNTER});

        input1_i_tb = 1'b0;
        toggle_input1(2, 3);
        toggle_input1(2, 3);
        read_reg(ADDR_COUNTER_VALUE, rdata);
        $display("[%0t] Counter value inainte de clear = %0d (asteptat 2)", $time, rdata);

        write_reg(ADDR_COMMAND, 16'h0001); // bit0 = clear
        read_reg(ADDR_COUNTER_VALUE, rdata);
        $display("[%0t] Counter value dupa clear = %0d (asteptat 0)", $time, rdata);

        write_reg(ADDR_CTRL0, {14'b0, MODE_DISABLED});
        input1_i_tb = 1'b0;

        // -----------------------------------------------------------
        // TEST 8: SW trigger (input_selection = 0)
        // -----------------------------------------------------------
        $display("\n===================== TEST 8: SW TRIGGER =====================");
        // input_selection = 0 (software input)
        write_reg(ADDR_CNT_MODE0, {2'b00, 2'b00, 3'b000, 1'b0, 2'b00, 2'b00, 4'b0000});
        write_reg(ADDR_CNT_MODE1, {6'b0, 10'd2});
        write_reg(ADDR_CTRL0, {14'b0, MODE_COUNTER});

        write_reg(ADDR_COMMAND, 16'h0010); // bit4 = sw_trigger
        repeat (3) @(negedge clk_i_tb);
        read_reg(ADDR_COUNTER_VALUE, rdata);
        $display("[%0t] Counter value dupa 1 sw_trigger = %0d (asteptat 1)", $time, rdata);

        write_reg(ADDR_COMMAND, 16'h0010);
        repeat (3) @(negedge clk_i_tb);
        read_reg(ADDR_COUNTER_VALUE, rdata);
        $display("[%0t] Counter value dupa 2 sw_trigger = %0d (asteptat 0, target atins la 2)", $time, rdata);

        write_reg(ADDR_CTRL0, {14'b0, MODE_DISABLED});

        $display("\n===================== TESTE TERMINATE =====================");
        #50;
        $finish;
    end

endmodule