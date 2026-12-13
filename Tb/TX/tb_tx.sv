`timescale 1ns/1ps

module tb_tx;

    // ------------------------------------------------------------
    // DUT and clock
    // ------------------------------------------------------------
    logic        clk      = 0;
    logic        rst_n    = 0;
    logic        tx_start = 0;
    logic [10:0] tx_data  = 0;
    wire         tx_busy;
    wire  [14:0] tx_link_out;

    tx DUT (
        .clk         (clk),
        .rst_n       (rst_n),
        .tx_start    (tx_start),
        .tx_data     (tx_data),
        .tx_busy     (tx_busy),
        .tx_link_out (tx_link_out)
    );

    always #5 clk = ~clk;                 // 10 ns period

    // ------------------------------------------------------------
    // Vector files: one line = one clock cycle
    //   test_vectors.txt : rst_n tx_start tx_data
    //   expected.txt     : cycle tx_link_out tx_busy state
    // ------------------------------------------------------------
    integer input_file, expected_file;

    logic        in_rst_n, in_tx_start;
    logic [10:0] in_tx_data;

    int          exp_cycle;
    logic [14:0] exp_link;
    logic        exp_busy;
    logic [1:0]  exp_state;

    int cycle_count = 0;
    int fail_count  = 0;

    // ------------------------------------------------------------
    // Tasks
    // ------------------------------------------------------------
    task read_vectors (output bit end_of_file);
        int n_input, n_expected;

        n_input    = $fscanf(input_file,    "%b %b %b", in_rst_n, in_tx_start, in_tx_data);
        n_expected = $fscanf(expected_file, "%d %b %b %d", exp_cycle, exp_link, exp_busy, exp_state);

        end_of_file = (n_input == -1 && n_expected == -1);

        if (!end_of_file && (n_input != 3 || n_expected != 4))
            $fatal(1, "Invalid or mismatched vector files");
    endtask

    // Drive on the falling edge, then wait until just after the rising edge
    task apply_inputs ();
        @(negedge clk);
        rst_n    = in_rst_n;
        tx_start = in_tx_start;
        tx_data  = in_tx_data;
        @(posedge clk);
        #1;
    endtask

    task check_outputs ();
        bit link_ok, busy_ok, state_ok;

        link_ok  = (tx_link_out     === exp_link);
        busy_ok  = (tx_busy         === exp_busy);
        state_ok = (DUT.current_state === exp_state);

        if (!(link_ok && busy_ok && state_ok)) begin
            fail_count++;
            $display("[FAIL] cycle %0d: rst_n=%b tx_start=%b tx_data=%h",
                     cycle_count, in_rst_n, in_tx_start, in_tx_data);
            if (!link_ok)
                $display("       tx_link_out actual=%h expected=%h", tx_link_out, exp_link);
            if (!busy_ok)
                $display("       tx_busy     actual=%b expected=%b", tx_busy, exp_busy);
            if (!state_ok)
                $display("       state       actual=%0d expected=%0d", DUT.current_state, exp_state);
        end
    endtask

    task report ();
        $display("TX SUMMARY: cycles=%0d passed=%0d failed=%0d",
                 cycle_count, cycle_count - fail_count, fail_count);
        if (fail_count != 0)
            $fatal(1, "TX verification failed");
        $display("[PASS] All cycle comparisons passed");
    endtask

    // ------------------------------------------------------------
    // Main
    // ------------------------------------------------------------
    initial begin
        bit end_of_file;

        input_file    = $fopen("test_vectors.txt", "r");
        expected_file = $fopen("expected.txt",     "r");
        if (!input_file || !expected_file)
            $fatal(1, "Cannot open vector files");

        forever begin
            read_vectors(end_of_file);
            if (end_of_file) break;

            cycle_count++;
            if (exp_cycle != cycle_count)
                $fatal(1, "Cycle index mismatch");

            apply_inputs();
            check_outputs();
        end

        $fclose(input_file);
        $fclose(expected_file);

        if (cycle_count == 0)
            $fatal(1, "No vectors checked");

        report();
        $finish;
    end

endmodule