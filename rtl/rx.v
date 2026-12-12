module rx (
    input  wire        clk,
    input  wire        rst_n,
    input  wire [14:0] rx_link_in,
    output reg  [10:0] rx_data,
    output reg         rx_valid,
    output reg         rx_error
);
    // FSM states
    localparam RX_IDLE    = 1'b0;
    localparam RX_RECEIVE = 1'b1;
    reg state;
    // Parity checker signals
    wire [3:0] syndrome;
    wire word_err;
    // Parity checker instantiation
    //problem here*
    rx_parity_checker parity_checker (
        .rx_word  (rx_link_in),
        .syndrome (syndrome),
        .word_err (word_err)
    );

    // RX FSM
    always @(posedge clk or negedge rst_n) begin
    //When reset is active, the receiver returns to its initial state.
        if (!rst_n) begin
            state    <= RX_IDLE;
            rx_data  <= 11'b0;
            rx_valid <= 1'b0;
            rx_error <= 1'b0;
        end

        else begin
            //clear these signals at every clock cycle unless a valid header, valid payload, or error is detected.This makes them one-cycle pulses.
            // Default output values
            rx_valid <= 1'b0;
            rx_error <= 1'b0;

            case (state)
                // Search for header
                RX_IDLE: begin
                    // Check for header pattern (0x7EB) in the received word
                    if (rx_link_in[14:4] == 11'h7EB) begin
                        // Check header parity
                        //If parity is correct, we accept the header and transition to RX_RECEIVE.Otherwise, we assert rx_error and stay in RX_IDLE.
                        if (word_err == 1'b0) begin
                            rx_valid <= 1'b1;
                            state <= RX_RECEIVE;
                        end
                        else begin
                            rx_error <= 1'b1;
                            state <= RX_IDLE;
                        end
                    end
                end
                // Receive payload
                //The receiver captures the payload only if its parity is correct.
                RX_RECEIVE: begin
                    // Check payload parity
                    if (word_err == 1'b0) begin
                        rx_data  <= rx_link_in[14:4];
                        rx_valid <= 1'b1;
                    end
                    else begin
                        rx_error <= 1'b1;
                    end
                    // Return to header search
                    state <= RX_IDLE;
                end
                default: begin
                    state    <= RX_IDLE;
                    rx_data  <= 11'b0;
                    rx_valid <= 1'b0;
                    rx_error <= 1'b0;
                end
            endcase
        end
    end
endmodule