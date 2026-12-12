
module transceiver (
    // Clock and reset
    input  wire        clk,
    input  wire        rst_n,

    // Transmitter interface
    input  wire        tx_start,
    input  wire [10:0] tx_data,
    output wire        tx_busy,

    // Receiver interface
    output wire [10:0] rx_data,
    output wire        rx_valid,
    output wire        rx_error
);

    // ==========================================
    // 1. INTERNAL PHYSICAL LINK
    // ==========================================

    wire [14:0] link_data; // Loopback for now

    // ==========================================
    // 2. TRANSMITTER INSTANTIATION
    // ==========================================

    tx tx_inst (
        .clk         (clk),
        .rst_n       (rst_n),
        .tx_start    (tx_start),
        .tx_data     (tx_data),
        .tx_busy     (tx_busy),
        .tx_link_out (link_data)
    );

    // ==========================================
    // 3. RECEIVER INSTANTIATION
    // ==========================================

    rx rx_inst (
        .clk        (clk),
        .rst_n      (rst_n),
        .rx_link_in (link_data),
        .rx_data    (rx_data),
        .rx_valid   (rx_valid),
        .rx_error   (rx_error)
    );

endmodule
