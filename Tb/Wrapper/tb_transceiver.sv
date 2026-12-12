
`timescale 1ns/1ps

module tb_transceiver;

    logic clk = 0;
    logic rst_n = 0;
    logic tx_start = 0;
    logic [10:0] tx_data = 0;

    wire tx_busy;
    wire [10:0] rx_data;
    wire rx_valid, rx_error;

    // DUT
    transceiver DUT (
        .clk       (clk),
        .rst_n     (rst_n),
        .tx_start  (tx_start),
        .tx_data   (tx_data),
        .tx_busy   (tx_busy),
        .rx_data   (rx_data),
        .rx_valid  (rx_valid),
        .rx_error  (rx_error)
    );

    always #5 clk = ~clk;

    integer fi, fe, si, se, exp_cycle;

    int cycle_count = 0;
    int pass_count = 0;
    int fail_count = 0;

    int link_errors = 0;
    int busy_errors = 0;
    int data_errors = 0;
    int valid_errors = 0;
    int rx_error_errors = 0;
    int tx_state_errors = 0;
    int rx_state_errors = 0;

    logic in_reset;
    logic in_start;
    logic [10:0] in_data;

    logic [14:0] exp_link;
    logic exp_busy;
    logic [10:0] exp_data;
    logic exp_valid, exp_error;
    logic [1:0] exp_tx_state;
    logic exp_rx_state;

    bit cycle_pass;

    initial begin

        // Open input and expected files
        fi = $fopen("test_vectors.txt","r");
        fe = $fopen("expected.txt","r");

        if (!fi || !fe)
            $fatal(1,"Cannot open vector files");

        forever begin

            // Read input vector
            si = $fscanf(fi,"%b %b %b",
                         in_reset,in_start,in_data);

            // Read expected output
            se = $fscanf(fe,"%d %b %b %b %b %b %d %d",
                         exp_cycle,
                         exp_link,
                         exp_busy,
                         exp_data,
                         exp_valid,
                         exp_error,
                         exp_tx_state,
                         exp_rx_state);

            if (si == -1 && se == -1)
                break;

            if (si != 3 || se != 8)
                $fatal(1,"Invalid or mismatched files");

            cycle_count++;

            if (exp_cycle != cycle_count)
                $fatal(1,"Cycle index mismatch");

            if (cycle_count == 1 && in_reset !== 1'b0)
                $fatal(1,"First vector must assert reset");

            cycle_pass = 1;

            // Apply inputs before rising edge
            @(negedge clk);

            rst_n   = in_reset;
            tx_start = in_start;
            tx_data  = in_data;

            // Wait for rising edge and NBA updates
            @(posedge clk);
            #1;

            // ----------------------------------
            // TX LINK CHECK
            // ----------------------------------

            if (DUT.link_data !== exp_link) begin
                link_errors++;
                cycle_pass = 0;

                $display("[FAIL] cycle %0d TX link actual=%h expected=%h",
                         cycle_count,DUT.link_data,exp_link);
            end

            // ----------------------------------
            // TX BUSY CHECK
            // ----------------------------------

            if (tx_busy !== exp_busy) begin
                busy_errors++;
                cycle_pass = 0;

                $display("[FAIL] cycle %0d tx_busy actual=%b expected=%b",
                         cycle_count,tx_busy,exp_busy);
            end

            // ----------------------------------
            // RX DATA CHECK
            // ----------------------------------

            if (rx_data !== exp_data) begin
                data_errors++;
                cycle_pass = 0;

                $display("[FAIL] cycle %0d rx_data actual=%h expected=%h",
                         cycle_count,rx_data,exp_data);
            end

            // ----------------------------------
            // RX VALID CHECK
            // ----------------------------------

            if (rx_valid !== exp_valid) begin
                valid_errors++;
                cycle_pass = 0;

                $display("[FAIL] cycle %0d rx_valid actual=%b expected=%b",
                         cycle_count,rx_valid,exp_valid);
            end

            // ----------------------------------
            // RX ERROR CHECK
            // ----------------------------------

            if (rx_error !== exp_error) begin
                rx_error_errors++;
                cycle_pass = 0;

                $display("[FAIL] cycle %0d rx_error actual=%b expected=%b",
                         cycle_count,rx_error,exp_error);
            end

            // ----------------------------------
            // TX FSM STATE CHECK
            // ----------------------------------

            if (DUT.tx_inst.current_state !== exp_tx_state) begin
                tx_state_errors++;
                cycle_pass = 0;

                $display("[FAIL] cycle %0d TX state actual=%b expected=%b",
                         cycle_count,
                         DUT.tx_inst.current_state,exp_tx_state);
            end

            // ----------------------------------
            // RX FSM STATE CHECK
            // ----------------------------------

            if (DUT.rx_inst.state !== exp_rx_state) begin
                rx_state_errors++;
                cycle_pass = 0;

                $display("[FAIL] cycle %0d RX state actual=%b expected=%b",
                         cycle_count,
                         DUT.rx_inst.state,exp_rx_state);
            end

            // ----------------------------------
            // CYCLE RESULT
            // ----------------------------------

            if (cycle_pass)
                pass_count++;
            else begin
                fail_count++;

                $display("       reset=%b start=%b data=%h time=%0t",
                         rst_n,tx_start,tx_data,$time);
            end

        end

        $fclose(fi);
        $fclose(fe);

        if (cycle_count == 0)
            $fatal(1,"No vectors checked");

        // ----------------------------------
        // VERIFICATION SUMMARY
        // ----------------------------------

        $display("");
        $display("========================================");
        $display("      TRANSCEIVER VERIFICATION");
        $display("========================================");

        $display("Cycles       = %0d",cycle_count);
        $display("Passed       = %0d",pass_count);
        $display("Failed       = %0d",fail_count);

        $display("----------------------------------------");

        $display("TX link errors  = %0d",link_errors);
        $display("TX busy errors  = %0d",busy_errors);
        $display("RX data errors  = %0d",data_errors);
        $display("RX valid errors = %0d",valid_errors);
        $display("RX error errors = %0d",rx_error_errors);

        $display("TX state errors = %0d",tx_state_errors);
        $display("RX state errors = %0d",rx_state_errors);

        $display("========================================");

        if (fail_count)
            $fatal(1,"TRANSCEIVER VERIFICATION FAILED");

        $display("[PASS] All transceiver comparisons passed");

        $stop;

    end

endmodule
