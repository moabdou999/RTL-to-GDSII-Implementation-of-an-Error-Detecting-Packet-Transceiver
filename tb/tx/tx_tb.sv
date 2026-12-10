`timescale 1ns/1ns

module tx_tb;

    localparam CLK_PERIOD = 10;
    localparam logic [14:0] HDR_WORD = 15'h7EBE;

    logic clk, rst_n;
    logic Tx_start;
    logic [10:0] Tx_data;

    logic [14:0] Tx_link_out, Tx_link_out_ref;
    logic Tx_busy, Tx_busy_ref;

    logic state;
    logic [10:0] data_ref;
    logic [3:0] P;

    int total = 0, correct = 0, error = 0;

    logic [10:0] Patterns [] = '{11'h000, 11'h7FF, 11'h2AA, 11'h555, 11'h7EB};

    tx dut (
        .clk         (clk),
        .rst_n       (rst_n),
        .tx_start    (Tx_start),
        .tx_data     (Tx_data),
        .tx_busy     (Tx_busy),
        .tx_link_out (Tx_link_out)
    );

    initial begin
        clk = 0;
        forever #(CLK_PERIOD/2) clk = ~clk;
    end

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, dut);
    end


    function void tx_ref ();
        if (!rst_n) begin
            state           = 0;
            data_ref        = '0;
            Tx_busy_ref     = 1'b0;
            Tx_link_out_ref = '0;
        end
        else if (state) begin
            P[0] = data_ref[0] ^ data_ref[1] ^ data_ref[2] ^ data_ref[3] ^ data_ref[5] ^ data_ref[7] ^ data_ref[8];
            P[1] = data_ref[1] ^ data_ref[2] ^ data_ref[3] ^ data_ref[4] ^ data_ref[6] ^ data_ref[8] ^ data_ref[9];
            P[2] = data_ref[2] ^ data_ref[3] ^ data_ref[4] ^ data_ref[5] ^ data_ref[7] ^ data_ref[9] ^ data_ref[10];
            P[3] = data_ref[0] ^ data_ref[1] ^ data_ref[2] ^ data_ref[4] ^ data_ref[6] ^ data_ref[7] ^ data_ref[10];
            Tx_busy_ref     = 1'b1;
            Tx_link_out_ref = {data_ref, P};
            state           = 0;
        end
        else if (Tx_start) begin
            data_ref        = Tx_data;
            Tx_busy_ref     = 1'b1;
            Tx_link_out_ref = HDR_WORD;
            state           = 1;
        end
        else begin
            Tx_busy_ref     = 1'b0;
            Tx_link_out_ref = '0;
        end
    endfunction

    function void check_outs ();
        total++;
        if (Tx_busy === Tx_busy_ref && Tx_link_out === Tx_link_out_ref) begin
            correct++;
        end
        else begin
            error++;
            $display("[%0t] ERROR: Tx_busy = %b (expected %b), Tx_link_out = %h (expected %h)",
                     $time, Tx_busy, Tx_busy_ref, Tx_link_out, Tx_link_out_ref);
        end
    endfunction

    task drive_stim (input logic reset = 1, start = 0, input logic [10:0] data = 0);
        rst_n    = reset;
        Tx_start = start;
        Tx_data  = data;
        @(posedge clk);
        tx_ref();
        @(negedge clk);
        check_outs();
    endtask

    task report ();
        $display("==================================");
        $display("          TEST REPORT");
        $display("==================================");
        $display("Total checks   : %0d", total);
        $display("Correct checks : %0d", correct);
        $display("Failed checks  : %0d", error);
        if (total == 0)
            $display("RESULT: NO CHECKS WERE RUN");
        else if (error == 0)
            $display("RESULT: ALL TESTS PASSED");
        else
            $display("RESULT: TEST FAILED");
        $display("==================================");
    endtask

    initial begin
        // TC1: Reset
        repeat (2)  drive_stim(0, 0, 0);
        repeat (10) drive_stim(0, $urandom_range(0, 1), $urandom);
        drive_stim(1, 0, 0);

        // TC2: No reset, no start, random data
        repeat (10) drive_stim(1, 0, $urandom);

        // TC3: Normal sequence
        repeat (2) drive_stim(0, 0, 0);
        foreach (Patterns[i]) begin
            drive_stim(1, 0, Patterns[i]);
            drive_stim(1, 1, Patterns[i]);
            drive_stim(1, 1, ~Patterns[i]);
        end

        // TC4: Start falls in the middle, then back-to-back
        repeat (2) drive_stim(0, 0, 0);
        foreach (Patterns[i]) begin
            drive_stim(1, 0, Patterns[i]);
            drive_stim(1, 1, Patterns[i]);
            drive_stim(1, 0, Patterns[i]);
            drive_stim(1, 1, Patterns[i]);
        end

        // TC5: Data changes in header
        repeat (2) drive_stim(0, 0, 0);
        foreach (Patterns[i]) begin
            drive_stim(1, 0, Patterns[i]);
            drive_stim(1, 1, $urandom); // should be unaffected
            drive_stim(1, 0, $urandom);
        end

        // TC6: Random, reset active about 10% of the time
        repeat (200)
            drive_stim($urandom_range(0, 9), $urandom_range(0, 1), $urandom);

        report();
        $stop;
    end

endmodule