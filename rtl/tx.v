
module tx (
    input  wire        clk,
    input  wire        rst_n,

    // Transmitter interface
    input  wire        tx_start,
    input  wire [10:0] tx_data,

    // Physical link interface
    output reg         tx_busy,
    output reg  [14:0] tx_link_out
);

    // ==========================================
    // 1. HAMMING PARITY GENERATOR
    // ==========================================

    function [3:0] generate_parity;
        input [10:0] d;

        begin

            generate_parity[3] = d[0] ^ d[1] ^ d[2] ^
                                 d[4] ^ d[6] ^ d[7] ^ d[10];

            generate_parity[2] = d[2] ^ d[3] ^ d[4] ^
                                 d[5] ^ d[7] ^ d[9] ^ d[10];

            generate_parity[1] = d[1] ^ d[2] ^ d[3] ^
                                 d[4] ^ d[6] ^ d[8] ^ d[9];

            generate_parity[0] = d[0] ^ d[1] ^ d[2] ^
                                 d[3] ^ d[5] ^ d[7] ^ d[8];

        end
    endfunction

    // ==========================================
    // 2. CONSTANTS
    // ==========================================

    localparam [10:0] HEADER_DATA = 11'h7EB;

    localparam [14:0] HEADER_CODEWORD = {
        HEADER_DATA,
        generate_parity(HEADER_DATA)
    };

    localparam [14:0] IDLE_CODEWORD = 15'h0000;

    // ==========================================
    // 3. STATE DECLARATION
    // ==========================================

    localparam [1:0] TX_IDLE    = 2'b00;
    localparam [1:0] TX_HEADER  = 2'b01;
    localparam [1:0] TX_PAYLOAD = 2'b10;

    reg [1:0] current_state, next_state;

    // ==========================================
    // 4. INTERNAL SIGNALS
    // ==========================================

    reg  [10:0] data_reg;
    wire [3:0]  parity;
    reg         load_data;

    assign parity = generate_parity(data_reg);

    // ==========================================
    // 5. SEQUENTIAL LOGIC
    // ==========================================

    always @(posedge clk or negedge rst_n) begin

        if (!rst_n) begin
            current_state <= TX_IDLE;
            data_reg      <= 11'b0;
        end

        else begin
            current_state <= next_state;

            if (load_data)
                data_reg <= tx_data;
        end

    end

    // ==========================================
    // 6. NEXT-STATE LOGIC
    // ==========================================

    always @(*) begin

        next_state = current_state;
        load_data  = 1'b0;

        case (current_state)

            TX_IDLE: begin
                if (tx_start) begin
                    next_state = TX_HEADER;
                    load_data  = 1'b1;
                end
            end

            TX_HEADER: begin
                next_state = TX_PAYLOAD;
            end

            TX_PAYLOAD: begin
                if (tx_start) begin
                    next_state = TX_HEADER;
                    load_data  = 1'b1;
                end
                else begin
                    next_state = TX_IDLE;
                end
            end

            default: begin
                next_state = TX_IDLE;
            end

        endcase

    end

    // ==========================================
    // 7. OUTPUT LOGIC
    // ==========================================

    always @(*) begin

        tx_busy     = 1'b0;
        tx_link_out = IDLE_CODEWORD;

        case (current_state)

            TX_IDLE: begin
                tx_busy     = 1'b0;
                tx_link_out = IDLE_CODEWORD;
            end

            TX_HEADER: begin
                tx_busy     = 1'b1;
                tx_link_out = HEADER_CODEWORD;
            end

            TX_PAYLOAD: begin
                tx_busy     = 1'b1;
                tx_link_out = {data_reg, parity};
            end

            default: begin
                tx_busy     = 1'b0;
                tx_link_out = IDLE_CODEWORD;
            end

        endcase

    end

endmodule
