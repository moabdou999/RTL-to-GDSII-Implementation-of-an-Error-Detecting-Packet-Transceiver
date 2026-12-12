
function [tx_link_out,tx_busy,rx_data,rx_valid,rx_error,tx_state,rx_state] = transceiver_fsm(rst_n,tx_start,tx_data)

    % One call represents one sampled rising edge.

    persistent tx_state_reg rx_state_reg
    persistent tx_data_reg rx_data_reg

    % TX states.
    TX_IDLE    = 0;
    TX_HEADER  = 1;
    TX_PAYLOAD = 2;

    % RX states.
    RX_IDLE    = 0;
    RX_RECEIVE = 1;

    HEADER = hex2dec('7EB');

    % Initialize registers.
    if isempty(tx_state_reg)
        tx_state_reg = TX_IDLE;
        rx_state_reg = RX_IDLE;
        tx_data_reg = 0;
        rx_data_reg = 0;
    end

    % Default outputs.
    rx_valid = 0;
    rx_error = 0;

    % =========================================
    % TX output BEFORE rising edge
    % =========================================

    switch tx_state_reg

        case TX_IDLE
            link_data = zeros(1,15);

        case TX_HEADER
            link_data = make_word(HEADER);

        case TX_PAYLOAD
            link_data = make_word(tx_data_reg);

    end

    % =========================================
    % RX samples previous TX output
    % =========================================

    [data,syndrome,word_err] = parity_check(link_data);

    % Convert 11-bit data vector to decimal.
    data_value = bin2dec(char(data+'0'));

    % =========================================
    % Reset
    % =========================================

    if ~rst_n

        tx_state_reg = TX_IDLE;
        rx_state_reg = RX_IDLE;

        tx_data_reg = 0;
        rx_data_reg = 0;

    else

        % =====================================
        % RX FSM
        % =====================================

        switch rx_state_reg

            case RX_IDLE

                if data_value == HEADER

                    if word_err
                        rx_error = 1;
                    else
                        rx_valid = 1;
                        rx_state_reg = RX_RECEIVE;
                    end

                end

            case RX_RECEIVE

                if word_err
                    rx_error = 1;
                else
                    rx_data_reg = data_value;
                    rx_valid = 1;
                end

                rx_state_reg = RX_IDLE;

        end

        % =====================================
        % TX FSM
        % =====================================

        switch tx_state_reg

            case TX_IDLE

                if tx_start
                    tx_state_reg = TX_HEADER;
                    tx_data_reg = tx_data;
                end

            case TX_HEADER

                tx_state_reg = TX_PAYLOAD;

            case TX_PAYLOAD

                if tx_start
                    tx_state_reg = TX_HEADER;
                    tx_data_reg = tx_data;
                else
                    tx_state_reg = TX_IDLE;
                end

        end

    end

    % =========================================
    % TX output AFTER rising edge
    % =========================================

    switch tx_state_reg

        case TX_IDLE
            tx_link_out = zeros(1,15);
            tx_busy = 0;

        case TX_HEADER
            tx_link_out = make_word(HEADER);
            tx_busy = 1;

        case TX_PAYLOAD
            tx_link_out = make_word(tx_data_reg);
            tx_busy = 1;

    end

    % =========================================
    % Final outputs
    % =========================================

    rx_data = rx_data_reg;

    tx_state = tx_state_reg;
    rx_state = rx_state_reg;

end


% =============================================
% Hamming (15,11) TX Encoder
% =============================================

function word = make_word(data)

    % Convert decimal data to 11-bit binary.
    msg = dec2bin(data,11)-'0';

    % MATLAB Hamming encoder.
    encoded = encode(msg,15,11,'hamming/binary');
    encoded = encoded(:).';

    % Arrange according to transceiver format:
    % [DATA(10:0), P(3:0)]
    word = [encoded(5:15),encoded(1:4)];

end
