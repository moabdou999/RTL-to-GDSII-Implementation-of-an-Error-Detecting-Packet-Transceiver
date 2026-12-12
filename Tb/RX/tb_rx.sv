`timescale 1ns/1ps
module tb_rx;
    logic clk = 0;
    logic rst_n = 0;
    logic [14:0] rx_link_in = 0;
    wire [10:0] rx_data;
    wire rx_valid, rx_error;
    rx DUT (.clk(clk), .rst_n(rst_n), .rx_link_in(rx_link_in),
            .rx_data(rx_data), .rx_valid(rx_valid), .rx_error(rx_error));
    always #5 clk = ~clk;

    integer fi, fe, si, se, exp_cycle;
    int cycle_count=0, pass_count=0, fail_count=0;
    int syndrome_errors=0, word_err_errors=0, state_errors=0;
    int data_errors=0, valid_errors=0, rx_error_errors=0;
    logic in_reset;
    logic [14:0] in_word;
    logic [3:0] exp_syndrome;
    logic exp_word_err, exp_state, exp_valid, exp_error;
    logic [10:0] exp_data;
    bit cycle_pass;

    initial begin
        fi=$fopen("test_vectors.txt","r");
        fe=$fopen("expected.txt","r");
        if (!fi || !fe) $fatal(1,"Cannot open vector files");
        forever begin
            si=$fscanf(fi,"%b %b",in_reset,in_word);
            se=$fscanf(fe,"%d %b %b %b %b %b %b",exp_cycle,
                       exp_syndrome,exp_word_err,exp_state,exp_data,exp_valid,exp_error);
            if (si==-1 && se==-1) break;
            if (si!=2 || se!=7) $fatal(1,"Invalid or mismatched files");
            cycle_count++;
            if (exp_cycle!=cycle_count) $fatal(1,"Cycle index mismatch");
            if (cycle_count==1 && in_reset!==1'b0) $fatal(1,"First vector must reset DUT");
            cycle_pass=1;
            @(negedge clk);
            rst_n=in_reset;
            rx_link_in=in_word;
            #1;
            // Combinational checks before the sampling edge.
            if (DUT.syndrome !== exp_syndrome) begin
                syndrome_errors++; cycle_pass=0;
                $display("[FAIL] cycle %0d syndrome actual=%b expected=%b",cycle_count,DUT.syndrome,exp_syndrome);
            end
            if (DUT.word_err !== exp_word_err) begin
                word_err_errors++; cycle_pass=0;
                $display("[FAIL] cycle %0d word_err actual=%b expected=%b",cycle_count,DUT.word_err,exp_word_err);
            end
            @(posedge clk); #1;
            // Registered checks after NBA updates.
            if (DUT.state !== exp_state) begin
                state_errors++; cycle_pass=0;
                $display("[FAIL] cycle %0d state actual=%b expected=%b",cycle_count,DUT.state,exp_state);
            end
            if (rx_data !== exp_data) begin
                data_errors++; cycle_pass=0;
                $display("[FAIL] cycle %0d rx_data actual=%h expected=%h",cycle_count,rx_data,exp_data);
            end
            if (rx_valid !== exp_valid) begin
                valid_errors++; cycle_pass=0;
                $display("[FAIL] cycle %0d rx_valid actual=%b expected=%b",cycle_count,rx_valid,exp_valid);
            end
            if (rx_error !== exp_error) begin
                rx_error_errors++; cycle_pass=0;
                $display("[FAIL] cycle %0d rx_error actual=%b expected=%b",cycle_count,rx_error,exp_error);
            end
            if (cycle_pass) pass_count++;
            else begin
                fail_count++;
                $display("       input=%h reset_n=%b time=%0t",rx_link_in,rst_n,$time);
            end
        end
        $fclose(fi); $fclose(fe);
        if (cycle_count==0) $fatal(1,"No vectors checked");
        $display("RX SUMMARY: cycles=%0d passed=%0d failed=%0d",cycle_count,pass_count,fail_count);
        $display("syndrome=%0d word_err=%0d state=%0d data=%0d valid=%0d rx_error=%0d mismatches",
                 syndrome_errors,word_err_errors,state_errors,data_errors,valid_errors,rx_error_errors);
        if (fail_count) $fatal(1,"RX verification failed");
        $display("[PASS] All cycle comparisons passed");
        $finish;
    end
endmodule
