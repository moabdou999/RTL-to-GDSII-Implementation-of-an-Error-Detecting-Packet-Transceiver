module tx (
    input  logic        clk,
    input  logic        rst_n,

    // Transmitter interface
    input  logic        tx_start,
    input  logic [10:0] tx_data,

    // Physical link interface
    output logic        tx_busy,
    output logic [14:0] tx_link_out
);

    // ==========================================
    // 1. HAMMING PARITY GENERATOR
    // ==========================================

    function automatic logic [3:0] generate_parity(
        input logic [10:0] d
    );

        generate_parity[3] = d[0] ^ d[1] ^ d[2] ^
                             d[4] ^ d[6] ^ d[7] ^ d[10];

        generate_parity[2] = d[2] ^ d[3] ^ d[4] ^
                             d[5] ^ d[7] ^ d[9] ^ d[10];

        generate_parity[1] = d[1] ^ d[2] ^ d[3] ^
                             d[4] ^ d[6] ^ d[8] ^ d[9];

        generate_parity[0] = d[0] ^ d[1] ^ d[2] ^
                             d[3] ^ d[5] ^ d[7] ^ d[8];

    endfunction

    // ==========================================
    // 2. CONSTANTS
    // ==========================================

    localparam logic [10:0] HEADER_DATA = 11'h7EB;

    localparam logic [14:0] HEADER_CODEWORD = {
        HEADER_DATA,
        generate_parity(HEADER_DATA)
    };

    localparam logic [14:0] IDLE_CODEWORD = 15'h0000;

    // ==========================================
    // 3. STATE DECLARATION
    // ==========================================

    typedef enum logic [1:0] {
        TX_IDLE,
        TX_HEADER,
        TX_PAYLOAD
    } tx_state_t;

    tx_state_t current_state, next_state;

    // ==========================================
    // 4. INTERNAL SIGNALS
    // ==========================================

    logic [10:0] data_reg;
    logic [3:0]  parity;
    logic        load_data;

    assign parity = generate_parity(data_reg);

    // ==========================================
    // 5. SEQUENTIAL LOGIC
    // ==========================================

    always_ff @(posedge clk or negedge rst_n) begin

        if (!rst_n) begin
            current_state <= TX_IDLE;
            data_reg      <= '0;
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

    always_comb begin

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

    always_comb begin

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