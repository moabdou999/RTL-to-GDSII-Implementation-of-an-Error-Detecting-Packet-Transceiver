function [rx_data, rx_valid, rx_error, state] = rx_fsm(rst_n,data,word_err)
    % One call represents one sampled rising edge.
    persistent state_reg data_reg
    RX_IDLE = 0;
    RX_RECEIVE = 1;
    HEADER = dec2bin(hex2dec('7EB'),11)-'0';
    if isempty(state_reg)
        state_reg = RX_IDLE;
        data_reg = zeros(1,11);
    end
    rx_valid = 0;
    rx_error = 0;
    if ~rst_n
        state_reg = RX_IDLE;
        data_reg = zeros(1,11);
    elseif state_reg == RX_IDLE
        if isequal(data,HEADER)
            if word_err
                rx_error = 1;
            else
                rx_valid = 1;
                state_reg = RX_RECEIVE;
            end
        end
    else
        if word_err
            rx_error = 1;
        else
            data_reg = data;
            rx_valid = 1;
        end
        state_reg = RX_IDLE;
    end
    rx_data = data_reg;
    state = state_reg;
end
