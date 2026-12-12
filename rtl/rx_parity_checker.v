module rx_parity_checker (
    input  wire [14:0] rx_word,//received word from tx with parity bits
    output wire [3:0]  syndrome,//syndrome bits to indicate error location at which bit
    output wire        word_err//indicates if there is an error in the received word
);
    // Extract received data and parity
    wire [10:0] data;
    wire [3:0] received_parity;

   //divide the received word into data and parity bits
    assign data = rx_word[14:4];
    assign received_parity = rx_word[3:0];

    // Recalculate expected parity
    wire [3:0] expected_parity;

    // The expected parity bits are calculated based on the received data bits using the Hamming code parity equations in pdf
    assign expected_parity[3] =
        data[0] ^ data[1] ^ data[2] ^
        data[4] ^ data[6] ^ data[7] ^
        data[10];

    assign expected_parity[2] =
        data[2] ^ data[3] ^ data[4] ^
        data[5] ^ data[7] ^ data[9] ^
        data[10];

    assign expected_parity[1] =
        data[1] ^ data[2] ^ data[3] ^
        data[4] ^ data[6] ^ data[8] ^
        data[9];

    assign expected_parity[0] =
        data[0] ^ data[1] ^ data[2] ^
        data[3] ^ data[5] ^ data[7] ^
        data[8];

    // Syndrome calculation
    //if the syndrome is non-zero, it indicates an error in the received word
    // The syndrome is calculated by XORing the expected parity with the received parity
    // If the syndrome is zero, it indicates that there is no error in the received word
    assign syndrome = expected_parity ^ received_parity;

    // Error detection
    // The word_err signal is asserted if the syndrome is non-zero, indicating an error in the received word
    assign word_err = |syndrome;

endmodule
//checker only checks whether the received parity matches the parity recalculated from the received data.
//For example, your header is:11'h7EB
//If one data bit in the header changes, the received data will no longer equal 11'h7EB. Your current RX FSM checks the header using:
//if (rx_link_in[14:4] == 11'h7EB)
//Therefore, a corrupted header with a data-bit error might be ignored instead of asserting rx_error.
//This is not a problem with your parity checker. It is a header-recognition issue in the RX controller.