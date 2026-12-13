function [state, data_reg_out] = tx_fsm(rst_n,tx_start,tx_data)
    % One call represents one sampled rising edge. Returns values after the edge.
    persistent state_reg data_reg
    TX_IDLE = 0;
    TX_HEADER = 1;
    TX_PAYLOAD = 2;
    if isempty(state_reg)
        state_reg = TX_IDLE;
        data_reg = zeros(1,11);
    end
    if ~rst_n
        state_reg = TX_IDLE;
        data_reg = zeros(1,11);
    else
        switch state_reg
            case TX_IDLE
                if tx_start
                    state_reg = TX_HEADER;
                    data_reg = tx_data;
                end
            case TX_HEADER
                state_reg = TX_PAYLOAD;
            case TX_PAYLOAD
                if tx_start
                    state_reg = TX_HEADER;
                    data_reg = tx_data;
                else
                    state_reg = TX_IDLE;
                end
        end
    end
    state = state_reg;
    data_reg_out = data_reg;
end
